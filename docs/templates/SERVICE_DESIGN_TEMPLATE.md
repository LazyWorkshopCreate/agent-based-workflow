# Service Design Template

## Scope

Describe the service boundary, the owned domain, and the current repository status.

## Responsibilities

- 
- 
- 

## Product Surfaces

- 
- 
- 

## Data And State

Primary tables, stores, or aggregates:

- 
- 
- 

## API Surface

The approved API boundary covers:

- 
- 
- 

Contract note:

- keep API contracts inline in this service design by default
- create a standalone API contract only when one endpoint needs independent review, ownership, or lifecycle beyond the service document

## Dependencies

- shared runtime packages
- authorization, audit, and response conventions

## Design Inputs

- scope baseline
- common runtime baseline
- reference and data evidence

## Technical Realization

- 
- 
- 

## Architecture

<!-- [PROJECT CUSTOMIZATION] Replace with your service architecture diagram -->

```mermaid
flowchart TD
    API[Service API] --> Query[Query Module]
    API --> Command[Command Module]
    Query --> Db[(Database)]
    Command --> Db
```

## Module Boundaries

- 
- 
- 

## Capability-to-Module Mapping

| Capability family | Internal module | Primary source |
| --- | --- | --- |
|  |  |  |

## Runtime Pattern

- 
- 
- 

## Constraints

- 
- 
- 

## Open Items

- record only service-specific unresolved evidence or contract gaps here

## Implementation Closure

- 
- 
- 

## Optional Contract Skeletons

<!-- [PROJECT CUSTOMIZATION] Replace with your language/framework contract examples -->

```
// Example request/response contract
Request {
    id: string
    queryText: string
}

Response {
    id: string
    name: string
}
```

## Evidence Traceability

- Data evidence:
- Behavior evidence:
- Pending gaps:
