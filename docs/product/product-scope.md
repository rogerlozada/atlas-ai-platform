# TASK-001 -  Define product scope, users and initial use cases

### Problem 

When a software engineer needs to make a design decision, they consult their company’s architecture decision records (ADRs) and technical documentation to find the constraints that apply.

For example, when engineers connect a microservice to the company’s internal identity provider, they spend time finding the integration guide and identifying which setup steps apply to their service.

### Target users

Primary users are software engineers designing or changing a service. They use Atlas to quickly find the architecture guidance that applies to their work and verify it against the source.

Document contributors are engineering managers, principal engineers, solution architects, and IT directors who upload ADRs and architecture guides so software engineers can find guidance in Atlas.

### Initial use cases

A software engineer needs to integrate with an internal identity provider to require authentication in this microservice.

#### Find the setup steps for an internal identity provider

- User question — How do I register my microservice with the internal identity provider and configure it with the assigned client ID?
- Expected result — Atlas explains how to register the application, where to find its client ID, and how to use it in the microservice configuration. It cites the relevant sections of the internal guide and includes a code sample if the guide provides one.


### MVP scope

**First version** — Allow engineering managers, principal engineers, solution architects  and IT directors upload Adrs and architecture guides to help developer find the answer about the internal project's contraints quickly.

**Future scope** — Explore whether Atlas can help legal and accounting teams find relevant information in their own document collections and verify it against the source.





