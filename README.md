# Blockchain-Based Public Pest Control and Vector Management System

## Overview

This system provides a decentralized platform for coordinating public pest control and vector management programs. Built on the Stacks blockchain using Clarity smart contracts, it ensures transparency, accountability, and efficient resource allocation for pest control initiatives.

## System Architecture

The system consists of five interconnected smart contracts:

### 1. Mosquito Control Program Coordination (`mosquito-control.clar`)
- Manages spraying schedules and breeding site elimination programs
- Tracks treatment locations and effectiveness
- Coordinates with public health authorities
- Monitors chemical usage and environmental impact

### 2. Rodent Control Services (`rodent-control.clar`)
- Coordinates pest control in public buildings and facilities
- Manages service provider assignments
- Tracks infestation reports and treatment outcomes
- Maintains facility inspection schedules

### 3. Invasive Species Monitoring (`invasive-species.clar`)
- Tracks and manages non-native plants and animals
- Records species identification and location data
- Coordinates removal and containment efforts
- Maintains biodiversity impact assessments

### 4. Public Health Pest Surveillance (`health-surveillance.clar`)
- Monitors disease-carrying insects and vectors
- Implements targeted control measures
- Tracks disease outbreak correlations
- Coordinates with health departments

### 5. Integrated Pest Management (`integrated-management.clar`)
- Coordinates environmentally responsible pest control strategies
- Manages cross-program resource allocation
- Implements sustainable pest management practices
- Provides system-wide reporting and analytics

## Key Features

- **Transparency**: All pest control activities are recorded on-chain
- **Accountability**: Service providers and officials are tracked
- **Efficiency**: Automated scheduling and resource allocation
- **Environmental Responsibility**: Monitors chemical usage and environmental impact
- **Public Health Focus**: Prioritizes disease vector control
- **Data Integrity**: Immutable records of all activities

## Contract Functions

### Common Functions Across Contracts
- `register-program`: Initialize new pest control programs
- `submit-report`: Record treatment activities and outcomes
- `update-status`: Modify program or treatment status
- `get-program-info`: Retrieve program details
- `get-activity-log`: Access historical activity records

### Specialized Functions
- **Mosquito Control**: Breeding site management, spray scheduling
- **Rodent Control**: Facility inspections, service assignments
- **Invasive Species**: Species identification, removal coordination
- **Health Surveillance**: Disease monitoring, outbreak response
- **Integrated Management**: Resource optimization, cross-program coordination

## Data Types

### Program Status
- `active`: Currently operational
- `suspended`: Temporarily halted
- `completed`: Successfully finished
- `cancelled`: Terminated before completion

### Treatment Types
- `chemical`: Pesticide/herbicide application
- `biological`: Natural predator introduction
- `mechanical`: Physical removal/barriers
- `integrated`: Combined approach methods

### Priority Levels
- `critical`: Immediate health threat
- `high`: Significant concern
- `medium`: Standard monitoring
- `low`: Routine maintenance

## Getting Started

### Prerequisites
- Clarinet CLI installed
- Node.js and npm for testing
- Stacks wallet for deployment

### Installation
1. Clone the repository
2. Install dependencies: `npm install`
3. Run tests: `npm test`
4. Deploy contracts: `clarinet deploy`

### Testing
The system includes comprehensive tests using Vitest:
- Unit tests for individual contract functions
- Integration tests for cross-contract interactions
- Edge case and error handling tests

## Usage Examples

### Registering a Mosquito Control Program
\`\`\`clarity
(contract-call? .mosquito-control register-program
"Downtown Breeding Site Elimination"
"Remove standing water sources in downtown area"
u30 ;; 30-day duration
u1000000) ;; 1 STX budget
\`\`\`

### Submitting a Treatment Report
\`\`\`clarity
(contract-call? .rodent-control submit-report
u1 ;; program-id
"City Hall basement treated for rodent infestation"
"chemical"
u95) ;; 95% effectiveness rating
\`\`\`

## Environmental Considerations

The system prioritizes environmentally responsible pest management:
- Tracks chemical usage and environmental impact
- Promotes integrated pest management approaches
- Monitors biodiversity effects
- Encourages sustainable practices

## Public Health Integration

- Disease vector monitoring and control
- Outbreak response coordination
- Health department integration
- Community health protection

## Governance

- Multi-signature contract administration
- Community input mechanisms
- Transparent decision-making processes
- Regular system audits and updates

## Security Features

- Input validation and sanitization
- Access control mechanisms
- Audit trails for all activities
- Error handling and recovery procedures

## Future Enhancements

- IoT sensor integration for real-time monitoring
- Machine learning for predictive pest management
- Mobile app for field worker reporting
- Advanced analytics and reporting dashboards

## Contributing

Please read our contributing guidelines and submit pull requests for any improvements.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
