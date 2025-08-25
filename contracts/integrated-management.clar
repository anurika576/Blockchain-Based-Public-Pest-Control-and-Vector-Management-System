;; Integrated Pest Management Contract
;; Coordinates environmentally responsible pest control strategies

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u500))
(define-constant ERR-STRATEGY-NOT-FOUND (err u501))
(define-constant ERR-INVALID-INPUT (err u502))
(define-constant ERR-RESOURCE-NOT-FOUND (err u503))
(define-constant ERR-ALLOCATION-FAILED (err u504))

;; Data Variables
(define-data-var strategy-counter uint u0)
(define-data-var resource-counter uint u0)
(define-data-var assessment-counter uint u0)
(define-data-var total-system-budget uint u0)

;; Data Maps
(define-map ipm-strategies
  { strategy-id: uint }
  {
    name: (string-ascii 100),
    description: (string-ascii 500),
    target-pests: (string-ascii 200),
    methods-used: (string-ascii 300),
    coordinator: principal,
    status: (string-ascii 20),
    start-date: uint,
    duration: uint,
    budget-allocated: uint,
    environmental-score: uint,
    effectiveness-rating: uint
  }
)

(define-map resource-allocations
  { allocation-id: uint }
  {
    resource-type: (string-ascii 50),
    description: (string-ascii 200),
    total-available: uint,
    allocated-amount: uint,
    remaining-amount: uint,
    cost-per-unit: uint,
    supplier: principal,
    sustainability-rating: uint
  }
)

(define-map cross-program-activities
  { activity-id: uint }
  {
    activity-name: (string-ascii 100),
    participating-programs: (string-ascii 200),
    resource-sharing: (string-ascii 300),
    coordination-level: uint,
    efficiency-gain: uint,
    cost-savings: uint,
    coordinator: principal,
    status: (string-ascii 20)
  }
)

(define-map environmental-assessments
  { assessment-id: uint }
  {
    assessment-area: (string-ascii 200),
    assessor: principal,
    assessment-date: uint,
    chemical-usage: uint,
    biodiversity-impact: uint,
    soil-health: uint,
    water-quality: uint,
    air-quality: uint,
    overall-sustainability: uint,
    recommendations: (string-ascii 500)
  }
)

(define-map system-metrics
  { metric-id: uint }
  {
    metric-name: (string-ascii 100),
    measurement-date: uint,
    value: uint,
    target-value: uint,
    trend: (string-ascii 20),
    category: (string-ascii 50),
    reporter: principal
  }
)

(define-map sustainability-goals
  { goal-id: uint }
  {
    goal-description: (string-ascii 200),
    target-date: uint,
    current-progress: uint,
    target-progress: uint,
    priority-level: uint,
    responsible-party: principal,
    status: (string-ascii 20)
  }
)

(define-data-var activity-counter uint u0)
(define-data-var metric-counter uint u0)
(define-data-var goal-counter uint u0)

;; Public Functions

;; Create integrated pest management strategy
(define-public (create-ipm-strategy (name (string-ascii 100)) (description (string-ascii 500)) (target-pests (string-ascii 200)) (methods-used (string-ascii 300)) (duration uint) (budget-allocated uint))
  (let
    (
      (strategy-id (+ (var-get strategy-counter) u1))
    )
    (asserts! (> (len name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len description) u0) ERR-INVALID-INPUT)
    (asserts! (> duration u0) ERR-INVALID-INPUT)
    (asserts! (> budget-allocated u0) ERR-INVALID-INPUT)

    (map-set ipm-strategies
      { strategy-id: strategy-id }
      {
        name: name,
        description: description,
        target-pests: target-pests,
        methods-used: methods-used,
        coordinator: tx-sender,
        status: "planning",
        start-date: block-height,
        duration: duration,
        budget-allocated: budget-allocated,
        environmental-score: u0,
        effectiveness-rating: u0
      }
    )

    (var-set strategy-counter strategy-id)
    (var-set total-system-budget (+ (var-get total-system-budget) budget-allocated))
    (ok strategy-id)
  )
)

;; Allocate resources
(define-public (allocate-resource (resource-type (string-ascii 50)) (description (string-ascii 200)) (total-available uint) (cost-per-unit uint) (supplier principal) (sustainability-rating uint))
  (let
    (
      (allocation-id (+ (var-get resource-counter) u1))
    )
    (asserts! (> (len resource-type) u0) ERR-INVALID-INPUT)
    (asserts! (> total-available u0) ERR-INVALID-INPUT)
    (asserts! (<= sustainability-rating u100) ERR-INVALID-INPUT)

    (map-set resource-allocations
      { allocation-id: allocation-id }
      {
        resource-type: resource-type,
        description: description,
        total-available: total-available,
        allocated-amount: u0,
        remaining-amount: total-available,
        cost-per-unit: cost-per-unit,
        supplier: supplier,
        sustainability-rating: sustainability-rating
      }
    )

    (var-set resource-counter allocation-id)
    (ok allocation-id)
  )
)

;; Coordinate cross-program activity
(define-public (coordinate-activity (activity-name (string-ascii 100)) (participating-programs (string-ascii 200)) (resource-sharing (string-ascii 300)) (coordination-level uint))
  (let
    (
      (activity-id (+ (var-get activity-counter) u1))
    )
    (asserts! (> (len activity-name) u0) ERR-INVALID-INPUT)
    (asserts! (<= coordination-level u10) ERR-INVALID-INPUT)

    (map-set cross-program-activities
      { activity-id: activity-id }
      {
        activity-name: activity-name,
        participating-programs: participating-programs,
        resource-sharing: resource-sharing,
        coordination-level: coordination-level,
        efficiency-gain: u0,
        cost-savings: u0,
        coordinator: tx-sender,
        status: "active"
      }
    )

    (var-set activity-counter activity-id)
    (ok activity-id)
  )
)

;; Conduct environmental assessment
(define-public (conduct-environmental-assessment (assessment-area (string-ascii 200)) (chemical-usage uint) (biodiversity-impact uint) (soil-health uint) (water-quality uint) (air-quality uint) (recommendations (string-ascii 500)))
  (let
    (
      (assessment-id (+ (var-get assessment-counter) u1))
      (overall-sustainability (/ (+ soil-health water-quality air-quality (- u100 biodiversity-impact)) u4))
    )
    (asserts! (> (len assessment-area) u0) ERR-INVALID-INPUT)
    (asserts! (<= chemical-usage u100) ERR-INVALID-INPUT)
    (asserts! (<= biodiversity-impact u100) ERR-INVALID-INPUT)
    (asserts! (<= soil-health u100) ERR-INVALID-INPUT)
    (asserts! (<= water-quality u100) ERR-INVALID-INPUT)
    (asserts! (<= air-quality u100) ERR-INVALID-INPUT)

    (map-set environmental-assessments
      { assessment-id: assessment-id }
      {
        assessment-area: assessment-area,
        assessor: tx-sender,
        assessment-date: block-height,
        chemical-usage: chemical-usage,
        biodiversity-impact: biodiversity-impact,
        soil-health: soil-health,
        water-quality: water-quality,
        air-quality: air-quality,
        overall-sustainability: overall-sustainability,
        recommendations: recommendations
      }
    )

    (var-set assessment-counter assessment-id)
    (ok assessment-id)
  )
)

;; Record system metric
(define-public (record-metric (metric-name (string-ascii 100)) (value uint) (target-value uint) (trend (string-ascii 20)) (category (string-ascii 50)))
  (let
    (
      (metric-id (+ (var-get metric-counter) u1))
    )
    (asserts! (> (len metric-name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len category) u0) ERR-INVALID-INPUT)

    (map-set system-metrics
      { metric-id: metric-id }
      {
        metric-name: metric-name,
        measurement-date: block-height,
        value: value,
        target-value: target-value,
        trend: trend,
        category: category,
        reporter: tx-sender
      }
    )

    (var-set metric-counter metric-id)
    (ok metric-id)
  )
)

;; Set sustainability goal
(define-public (set-sustainability-goal (goal-description (string-ascii 200)) (target-date uint) (target-progress uint) (priority-level uint) (responsible-party principal))
  (let
    (
      (goal-id (+ (var-get goal-counter) u1))
    )
    (asserts! (> (len goal-description) u0) ERR-INVALID-INPUT)
    (asserts! (> target-date block-height) ERR-INVALID-INPUT)
    (asserts! (<= target-progress u100) ERR-INVALID-INPUT)
    (asserts! (<= priority-level u10) ERR-INVALID-INPUT)

    (map-set sustainability-goals
      { goal-id: goal-id }
      {
        goal-description: goal-description,
        target-date: target-date,
        current-progress: u0,
        target-progress: target-progress,
        priority-level: priority-level,
        responsible-party: responsible-party,
        status: "active"
      }
    )

    (var-set goal-counter goal-id)
    (ok goal-id)
  )
)

;; Update strategy effectiveness
(define-public (update-strategy-effectiveness (strategy-id uint) (effectiveness-rating uint) (environmental-score uint))
  (let
    (
      (strategy (unwrap! (map-get? ipm-strategies { strategy-id: strategy-id }) ERR-STRATEGY-NOT-FOUND))
    )
    (asserts! (is-eq (get coordinator strategy) tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (<= effectiveness-rating u100) ERR-INVALID-INPUT)
    (asserts! (<= environmental-score u100) ERR-INVALID-INPUT)

    (map-set ipm-strategies
      { strategy-id: strategy-id }
      (merge strategy {
        effectiveness-rating: effectiveness-rating,
        environmental-score: environmental-score
      })
    )

    (ok true)
  )
)

;; Update resource allocation
(define-public (update-resource-allocation (allocation-id uint) (allocated-amount uint))
  (let
    (
      (resource (unwrap! (map-get? resource-allocations { allocation-id: allocation-id }) ERR-RESOURCE-NOT-FOUND))
    )
    (asserts! (<= allocated-amount (get total-available resource)) ERR-ALLOCATION-FAILED)

    (map-set resource-allocations
      { allocation-id: allocation-id }
      (merge resource {
        allocated-amount: allocated-amount,
        remaining-amount: (- (get total-available resource) allocated-amount)
      })
    )

    (ok true)
  )
)

;; Update goal progress
(define-public (update-goal-progress (goal-id uint) (current-progress uint))
  (let
    (
      (goal (unwrap! (map-get? sustainability-goals { goal-id: goal-id }) ERR-STRATEGY-NOT-FOUND))
    )
    (asserts! (is-eq (get responsible-party goal) tx-sender) ERR-NOT-AUTHORIZED)
    (asserts! (<= current-progress u100) ERR-INVALID-INPUT)

    (map-set sustainability-goals
      { goal-id: goal-id }
      (merge goal {
        current-progress: current-progress,
        status: (if (>= current-progress (get target-progress goal)) "completed" "active")
      })
    )

    (ok true)
  )
)

;; Read-only functions

(define-read-only (get-ipm-strategy (strategy-id uint))
  (map-get? ipm-strategies { strategy-id: strategy-id })
)

(define-read-only (get-resource-allocation (allocation-id uint))
  (map-get? resource-allocations { allocation-id: allocation-id })
)

(define-read-only (get-cross-program-activity (activity-id uint))
  (map-get? cross-program-activities { activity-id: activity-id })
)

(define-read-only (get-environmental-assessment (assessment-id uint))
  (map-get? environmental-assessments { assessment-id: assessment-id })
)

(define-read-only (get-system-metric (metric-id uint))
  (map-get? system-metrics { metric-id: metric-id })
)

(define-read-only (get-sustainability-goal (goal-id uint))
  (map-get? sustainability-goals { goal-id: goal-id })
)

(define-read-only (get-strategy-counter)
  (var-get strategy-counter)
)

(define-read-only (get-resource-counter)
  (var-get resource-counter)
)

(define-read-only (get-activity-counter)
  (var-get activity-counter)
)

(define-read-only (get-assessment-counter)
  (var-get assessment-counter)
)

(define-read-only (get-metric-counter)
  (var-get metric-counter)
)

(define-read-only (get-goal-counter)
  (var-get goal-counter)
)

(define-read-only (get-total-system-budget)
  (var-get total-system-budget)
)

;; Calculate system-wide sustainability score
(define-read-only (calculate-sustainability-score)
  (let
    (
      (total-strategies (var-get strategy-counter))
      (total-assessments (var-get assessment-counter))
    )
    (if (and (> total-strategies u0) (> total-assessments u0))
      (ok u75) ;; Placeholder calculation - would be more complex in production
      (ok u0)
    )
  )
)
