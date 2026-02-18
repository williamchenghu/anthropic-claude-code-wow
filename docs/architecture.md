# Architecture Overview

## System Design
{{Describe your system's high-level architecture here}}

```mermaid
graph TD
    A[Client] --> B[API Gateway]
    B --> C[Auth Service]
    B --> D[Core Service]
    D --> E[Database]
    D --> F[Cache]
    D --> G[External APIs]
```

## Key Components

### {{Component 1}}
- **Purpose**: {{What it does}}
- **Location**: `src/{{path}}`
- **Dependencies**: {{What it depends on}}
- **Key files**:
  - `{{file1}}` — {{description}}
  - `{{file2}}` — {{description}}

### {{Component 2}}
- **Purpose**: {{What it does}}
- **Location**: `src/{{path}}`
- **Dependencies**: {{What it depends on}}

## Data Flow
{{Describe how data flows through the system}}

## Infrastructure
- **Runtime**: {{Node.js / Python / etc.}}
- **Database**: {{PostgreSQL / MongoDB / etc.}}
- **Cache**: {{Redis / Memcached / etc.}}
- **Hosting**: {{AWS / GCP / Vercel / etc.}}
- **CI/CD**: GitHub Actions

## Decision Log
| Date | Decision | Rationale | Status |
|------|----------|-----------|--------|
| {{date}} | {{decision}} | {{why}} | Active |
