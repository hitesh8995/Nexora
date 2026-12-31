# Nexora

Credit Card Origination and Lifecycle Management System.

## Project Overview

Nexora is a Java Full Stack banking application developed to automate credit card applications, credit rating, card approval, card issuance and first-time PIN activation.

## Team Members

| Member | Responsibility |
|---|---|
| Hitesh | Backend Architecture and Security |
| Raghu | Frontend and Full-Stack Integration |
| Ajay | Backend Services and Database |

## Technology Stack

- Java 21
- Spring Boot
- Spring Security
- Spring Cloud Gateway
- Eureka
- Apache Kafka
- PostgreSQL (Neon)
- React and TypeScript
- Maven
- Docker
- Jenkins
- JUnit and Mockito
- Git and GitHub

## Core Business Flows

1. Customer credit card application.
2. Customer credit rating calculation.
3. Credit card approval and issuance.
4. First-time PIN verification and change.
5. Card activation and audit logging.

## Credit Rating Rules

| Condition | Score |
|---|---:|
| Existing score available | Return existing score |
| Holds two or more credit cards | 300 |
| Annual salary above $200,000 | 500 |
| Annual salary between $50,000 and $200,000 | 150 |
| Annual salary below $50,000 | 50 |

Existing card count takes precedence over salary in the absence of an existing score.

## Card Approval Rules

| Score | Card Type | Credit Limit |
|---|---|---:|
| 500 | Platinum | $40,000 |
| 300 | Gold | $20,000 |
| 150 | Visa | $10,000 |
| 50 | Additional Documents Required | N/A |

## Security

The application uses synthetic customer data and sandbox card credentials. Sensitive credentials must not be committed to the repository.

## Development Workflow

- Create feature branches.
- Implement and test individual features.
- Submit pull requests.
- Review code before merging.
- Keep the main branch stable.

## Project Status

Under active development.