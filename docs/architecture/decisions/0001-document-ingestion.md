# ADR-0001 — Document ingestion

## Context

After receiving a document, Atlas must extract its text, split it into chunks, and index those chunks before the document can be searched. Contributors need confirmation that Atlas received the file and a clear signal when they can start asking questions about it.

## Options considered

- Process during the upload request. Atlas returns a response once the document is indexed and searchable. The contributor waits for the upload and indexing to finish.
- Process in the background. Atlas confirms receipt after saving the file and queues it for indexing. The contributor can leave the upload page and receives an in-app notification when the document is searchable.

## Decision

Atlas will index documents in the background so contributors can get upload confirmation and continue working while the file is processed. Atlas will send an in-app notification when the document becomes searchable.

## Consequences

Background indexing lets contributors continue working while Atlas processes the file. If indexing fails after upload confirmation, Atlas needs to record the failure and show the contributor that the document isn’t searchable.
