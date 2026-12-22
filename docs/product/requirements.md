# TASK-002 — Functional and non-functional requirements

## Functional requirements

1. A contribuitor should be able to upload a file;

   Post a document - The response need to inform the contributor if the doc was uploaded with success and return 201 Status Code.

2. A software engineering asks how to register a microservice and obtain a client ID.
3. Atlas answers based on the updaload documents and cites the section and give the link to access the document if exists. If there is nothing about the questions in uploaded documents, Atlas says it couldn't find enough information.
4. An engineer can reopen their own previous questions and see the original answers and citations. Atlas must restrict each history entry to the engineer who asked the question.

### Notify the contributor when a guide is ready

- Requirement — Once an uploaded guide is searchable, Atlas sends an in-app notification to the contributor who uploaded it.
- Verification — Upload a guide and check that the contributor receives an in-app notification naming the guide after it becomes searchable.

### Verify an uploaded guide

- Requirement — After Atlas processes an uploaded guide, the contributor can ask a question about its content.
- Verification — Upload the identity provider guide and ask how to register a microservice and obtain a client ID. Check that the answer matches the guide and that the cited section supports it.

### Verify reopen history access

Bob asks a question and click in a link to see his history, after that, Alice try to open the same link to see Bob's history but receives access denied.

## Non-Functional requirements

Measurement — Measure response time from when the engineer submits a question to when Atlas displays the complete answer and its citations.

### Response-time verification

With the identity provider guide already searchable and one engineer using Atlas, ask how to register a microservice and obtain a client ID. Measure from submitting the question until the complete answer and citations appear. Set the target after measuring the first working pipeline.

## Future work

Harness - If the document is a very important document we need to create a harness to validate the RAG answer. 
