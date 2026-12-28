# TASK-004 — Initial domain model and data flows

## Domain model

### Document

A document tracks the original upload, its storage location, the contributor who uploaded it, and its current status.

```json
{
    "documentId": "doc-001",
    "contributorId": "user-01",
    "fileName": "identity-provider.md",
    "description": "How to register an application with the internal identity provider",
    "status": "Uploaded",
    "storageKey": "documents/doc-001/identity-provider.md"
}
```

- **Uploaded** — Atlas has stored the original file and its document record.
- **Searchable** — Atlas can retrieve the document's indexed chunks from the vector database.

### DocumentChunk

A chunk represents one searchable passage and links back to its original document through `documentId`.

```json
{
  "chunkId": "chunk-001",
  "documentId": "doc-001",
  "text": "Register the application in the internal identity provider and copy the assigned client ID.",
  "source": {
    "section": "Register an application"
  },
  "embedding": [0.12, -0.08, 0.31]
}
```


## Data flows

### Document ingestion

The Upload API stores the original file, saves the `Document` record in PostgreSQL, and publishes a `DocumentCreated` event to Kafka. The ingestion worker uses `storageKey` to fetch the file and `documentId` to associate each chunk with the document.

**`DocumentCreated` event**

```json
{
    "documentId": "doc-001",
    "fileName": "identity-provider.md",
    "description": "How to register an application with the internal identity provider",
    "storageKey": "documents/doc-001/identity-provider.md"
}
```

Once the chunks can be retrieved from the vector database, the ingestion worker updates the document status to `Searchable` and publishes `DocumentReady`. The notification component uses `documentId` to look up the document's `contributorId` and sends that contributor an in-app notification.

**`DocumentReady` event**

```json
{
    "documentId": "doc-001",
    "status": "Searchable"
}
```

### Question answering

The Question API receives the engineer's question from Chat and requests relevant passages from the retrieval component. The retrieval component returns the passage text, document ID, filename, and section heading. The Question API sends the question and passage text to the language model and uses the source details to cite the answer. If the retrieved passages provide insufficient evidence, Atlas tells the engineer it could not find enough information.

The Question API saves the question, answer, and citations in a history entry owned by the engineer who asked the question. Only that engineer can reopen the entry. The API returns the answer and citations to Chat.
