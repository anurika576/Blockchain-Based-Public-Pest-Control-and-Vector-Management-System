;; Public Health Pest Surveillance Contract
;; Monitors disease-carrying insects and implements control measures

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u400))
(define-constant ERR-SURVEILLANCE-NOT-FOUND (err u401))
(define-constant ERR-INVALID-INPUT (err u402))
(define-constant ERR-PROGRAM-INACTIVE (err u403))
(define-constant ERR-OUTBREAK-NOT-FOUND (err u404))

;; Data Variables
(define-data-var surveillance-counter uint u0)
(define-data-var vector-counter uint u0)
(define-data-var outbreak-counter uint u0)
(define-data-var trap-counter uint u0)

;; Data Maps
(define-map surveillance-programs
  { program-id: uint }
  {
    name: (string-ascii 100),
    target-vector: (string-ascii 50),
    coverage-area: (string-ascii 200),
    coordinator: principal,
    status: (string-ascii 20),
    start-date: uint,
    monitoring-frequency: uint,
    alert-threshold: uint,
    current-risk-level: uint
  }
)

(define-map disease-vectors
  { vector-id: uint }
  {
    species-name: (string-ascii 100),
    vector-type: (string-ascii 50),
    diseases-carried: (string-ascii 300),
    seasonal-activity: (string-ascii 100),
    breeding-requirements: (string-ascii 200),
    control-methods: (string-ascii 300),
    resistance-level: uint
  }
)

(define-map monitoring-traps
  { trap-id: uint }
  {
    location: (string-ascii 200),
    trap-type: (string-ascii 50),
    target-species: (string-ascii 100),
    installation-date: uint,
    last-checked: uint,
    status: (string-ascii 20),
    program-id: uint,
    operator: principal
  }
)

(define-map trap-collections
  { collection-id: uint }
  {
    trap-id: uint,
    collection-date: uint,
    collector: principal,
    specimens-collected: uint,
    species-identified: (string-ascii 200),
    disease-testing-required: bool,
    pathogen-detected: bool,
    notes: (string-ascii 500)
  }
)

(define-map disease-outbreaks
  { outbreak-id: uint }
  {
    disease-name: (string-ascii 100),
    vector-species: (string-ascii 100),
    affected-area: (string-ascii 200),
    first-case-date: uint,
    case-count: uint,
    severity-level: uint,
    control-measures: (string-ascii 300),
    status: (string-ascii 20),
    coordinator: principal
  }
)

(define-map vector-population-data
  { data-id: uint }
  {
    vector-id: uint,
    location: (string-ascii 200),
    survey-date: uint,
    population-density: uint,
    infection-rate: uint,
    environmental-factors: (string-ascii 200),
    surveyor: principal,
    risk-assessment: uint
  }
)

(define-data-var collection-counter uint u0)
(define-data-var population-data-counter uint u0)

;; Public Functions

;; Register a new surveillance program
(define-public (register-surveillance-program (name (string-ascii 100)) (target-vector (string-ascii 50)) (coverage-area (string-ascii 200)) (monitoring-frequency uint) (alert-threshold uint))
  (let
    (
      (program-id (+ (var-get surveillance-counter) u1))
    )
    (asserts! (> (len name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len target-vector) u0) ERR-INVALID-INPUT)
    (asserts! (> monitoring-frequency u0) ERR-INVALID-INPUT)
    (asserts! (<= alert-threshold u100) ERR-INVALID-INPUT)

    (map-set surveillance-programs
      { program-id: program-id }
      {
        name: name,
        target-vector: target-vector,
        coverage-area: coverage-area,
        coordinator: tx-sender,
        status: "active",
        start-date: block-height,
        monitoring-frequency: monitoring-frequency,
        alert-threshold: alert-threshold,
        current-risk-level: u0
      }
    )

    (var-set surveillance-counter program-id)
    (ok program-id)
  )
)

;; Register a disease vector
(define-public (register-vector (species-name (string-ascii 100)) (vector-type (string-ascii 50)) (diseases-carried (string-ascii 300)) (seasonal-activity (string-ascii 100)) (breeding-requirements (string-ascii 200)) (control-methods (string-ascii 300)))
  (let
    (
      (vector-id (+ (var-get vector-counter) u1))
    )
    (asserts! (> (len species-name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len diseases-carried) u0) ERR-INVALID-INPUT)

    (map-set disease-vectors
      { vector-id: vector-id }
      {
        species-name: species-name,
        vector-type: vector-type,
        diseases-carried: diseases-carried,
        seasonal-activity: seasonal-activity,
        breeding-requirements: breeding-requirements,
        control-methods: control-methods,
        resistance-level: u0
      }
    )

    (var-set vector-counter vector-id)
    (ok vector-id)
  )
)

;; Install monitoring trap
(define-public (install-trap (location (string-ascii 200)) (trap-type (string-ascii 50)) (target-species (string-ascii 100)) (program-id uint))
  (let
    (
      (trap-id (+ (var-get trap-counter) u1))
      (program (unwrap! (map-get? surveillance-programs { program-id: program-id }) ERR-SURVEILLANCE-NOT-FOUND))
    )
    (asserts! (> (len location) u0) ERR-INVALID-INPUT)
    (asserts! (> (len trap-type) u0) ERR-INVALID-INPUT)
    (asserts! (is-eq (get coordinator program) tx-sender) ERR-NOT-AUTHORIZED)

    (map-set monitoring-traps
      { trap-id: trap-id }
      {
        location: location,
        trap-type: trap-type,
        target-species: target-species,
        installation-date: block-height,
        last-checked: u0,
        status: "active",
        program-id: program-id,
        operator: tx-sender
      }
    )

    (var-set trap-counter trap-id)
    (ok trap-id)
  )
)

;; Record trap collection
(define-public (record-collection (trap-id uint) (specimens-collected uint) (species-identified (string-ascii 200)) (disease-testing-required bool) (pathogen-detected bool) (notes (string-ascii 500)))
  (let
    (
      (collection-id (+ (var-get collection-counter) u1))
      (trap (unwrap! (map-get? monitoring-traps { trap-id: trap-id }) ERR-SURVEILLANCE-NOT-FOUND))
    )
    (asserts! (is-eq (get operator trap) tx-sender) ERR-NOT-AUTHORIZED)

    (map-set trap-collections
      { collection-id: collection-id }
      {
        trap-id: trap-id,
        collection-date: block-height,
        collector: tx-sender,
        specimens-collected: specimens-collected,
        species-identified: species-identified,
        disease-testing-required: disease-testing-required,
        pathogen-detected: pathogen-detected,
        notes: notes
      }
    )

    (map-set monitoring-traps
      { trap-id: trap-id }
      (merge trap { last-checked: block-height })
    )

    (var-set collection-counter collection-id)
    (ok collection-id)
  )
)

;; Report disease outbreak
(define-public (report-outbreak (disease-name (string-ascii 100)) (vector-species (string-ascii 100)) (affected-area (string-ascii 200)) (case-count uint) (severity-level uint) (control-measures (string-ascii 300)))
  (let
    (
      (outbreak-id (+ (var-get outbreak-counter) u1))
    )
    (asserts! (> (len disease-name) u0) ERR-INVALID-INPUT)
    (asserts! (> case-count u0) ERR-INVALID-INPUT)
    (asserts! (<= severity-level u10) ERR-INVALID-INPUT)

    (map-set disease-outbreaks
      { outbreak-id: outbreak-id }
      {
        disease-name: disease-name,
        vector-species: vector-species,
        affected-area: affected-area,
        first-case-date: block-height,
        case-count: case-count,
        severity-level: severity-level,
        control-measures: control-measures,
        status: "active",
        coordinator: tx-sender
      }
    )

    (var-set outbreak-counter outbreak-id)
    (ok outbreak-id)
  )
)

;; Record vector population data
(define-public (record-population-data (vector-id uint) (location (string-ascii 200)) (population-density uint) (infection-rate uint) (environmental-factors (string-ascii 200)) (risk-assessment uint))
  (let
    (
      (data-id (+ (var-get population-data-counter) u1))
      (vector (unwrap! (map-get? disease-vectors { vector-id: vector-id }) ERR-SURVEILLANCE-NOT-FOUND))
    )
    (asserts! (> (len location) u0) ERR-INVALID-INPUT)
    (asserts! (<= infection-rate u100) ERR-INVALID-INPUT)
    (asserts! (<= risk-assessment u10) ERR-INVALID-INPUT)

    (map-set vector-population-data
      { data-id: data-id }
      {
        vector-id: vector-id,
        location: location,
        survey-date: block-height,
        population-density: population-density,
        infection-rate: infection-rate,
        environmental-factors: environmental-factors,
        surveyor: tx-sender,
        risk-assessment: risk-assessment
      }
    )

    (var-set population-data-counter data-id)
    (ok data-id)
  )
)

;; Update program risk level
(define-public (update-risk-level (program-id uint) (new-risk-level uint))
  (let
    (
      (program (unwrap! (map-get? surveillance-programs { program-id: program-id }) ERR-SURVEILLANCE-NOT-FOUND))
    )
    (asserts! (is-eq (get coordinator program) tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (<= new-risk-level u10) ERR-INVALID-INPUT)

    (map-set surveillance-programs
      { program-id: program-id }
      (merge program { current-risk-level: new-risk-level })
    )

    (ok true)
  )
)

;; Update outbreak status
(define-public (update-outbreak-status (outbreak-id uint) (new-status (string-ascii 20)) (updated-case-count uint))
  (let
    (
      (outbreak (unwrap! (map-get? disease-outbreaks { outbreak-id: outbreak-id }) ERR-OUTBREAK-NOT-FOUND))
    )
    (asserts! (is-eq (get coordinator outbreak) tx-sender) ERR-NOT-AUTHORIZED)

    (map-set disease-outbreaks
      { outbreak-id: outbreak-id }
      (merge outbreak {
        status: new-status,
        case-count: updated-case-count
      })
    )

    (ok true)
  )
)

;; Read-only functions

(define-read-only (get-surveillance-program (program-id uint))
  (map-get? surveillance-programs { program-id: program-id })
)

(define-read-only (get-vector-info (vector-id uint))
  (map-get? disease-vectors { vector-id: vector-id })
)

(define-read-only (get-trap-info (trap-id uint))
  (map-get? monitoring-traps { trap-id: trap-id })
)

(define-read-only (get-collection-info (collection-id uint))
  (map-get? trap-collections { collection-id: collection-id })
)

(define-read-only (get-outbreak-info (outbreak-id uint))
  (map-get? disease-outbreaks { outbreak-id: outbreak-id })
)

(define-read-only (get-population-data (data-id uint))
  (map-get? vector-population-data { data-id: data-id })
)

(define-read-only (get-surveillance-counter)
  (var-get surveillance-counter)
)

(define-read-only (get-vector-counter)
  (var-get vector-counter)
)

(define-read-only (get-trap-counter)
  (var-get trap-counter)
)

(define-read-only (get-outbreak-counter)
  (var-get outbreak-counter)
)

(define-read-only (get-collection-counter)
  (var-get collection-counter)
)

(define-read-only (get-population-data-counter)
  (var-get population-data-counter)
)
