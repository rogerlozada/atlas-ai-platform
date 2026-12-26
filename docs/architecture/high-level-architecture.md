# TASK-003 — High-level architecture and component boundaries

## Architecture overview

```mermaid
flowchart LR
    Frontend[Frontend] -->|Upload file| UploadAPI[Upload API]
    UploadAPI -->|Store original file| Files[File storage]
    UploadAPI -->|Send file location| Messages[Kafka]
    Messages -->|Deliver upload message| Ingestion[Ingestion consumer]
    Ingestion -->|Read original file| Files
    Ingestion -->|Embed document chunks| Embeddings[Embedding model]
    Ingestion -->|Index chunks and source references| Index[Vector database]
    Ingestion -->|Publish document-ready event| Messages
    Messages -->|Deliver document-ready event| Notifications[Notification component]
    Notifications -->|Show in-app notification| Frontend

    Frontend -->|Submit question| QuestionAPI[Question API]
    QuestionAPI -->|Request relevant passages| Retrieval[Retrieval component]
    Retrieval -->|Embed question| Embeddings
    Retrieval -->|Search indexed chunks| Index
    Retrieval -->|Return passages and source details| QuestionAPI
    QuestionAPI -->|Send question and passages| Model[Language model]
    QuestionAPI -->|Return answer and citations| Frontend
```

## Document ingestion

1. The contributor selects a document on the upload page. The frontend sends the file to the upload API.
2. The upload API stores the file and returns 201 to confirm the upload. The document still needs to be processed before Atlas can search it.
3. The ingestion downstream service receives a message with the stored file's location. It downloads the file, extract the text, splits it into chunks, and create an embedding for each chunk. It stores each embedding with its chunks and source reference in the vector database.
4. Once the document's chunks are searchable, the ingestion consumer publishes a document-ready event. The notification component sends an in-app notification to the contributor who uploaded the file.

## Question answering

1. An engineer asks, “How do I register my microservice with the internal identity provider?” The frontend sends the question to the question API.
2. The question API passes the question to the retrieval component. The retrieval component creates an embedding using the same model used during ingestion and searches the vector database for relevant chunks.
3. The retrieval component returns the matching passages to the question API, along with each passage’s document name and section. The question API gives the original question and those passages to the language model, then returns the answer with citations to the frontend.
4. The engineer reads the answer and its citations in the frontend chat.

## Components

### Upload API

Upload API - Store the original file and sends its location to the ingestion downstream service for processing.

### Ingestion consumer

Receive a kafka message with the document's locations, get that file and process by storing the chunk data in a vector database

### UI/Frontend

Home Page: Shows a dashboard with a graphics showing how many documents were stored in the database and what is the most used documents.

Upload Page: Show a table with the stored documents paged and a upload button to allow users select a document and send them to the upload api.

### Chat

We are going to use OpenWebUI or LibraryChat to allow user find answers in our Vector database.
Contributor need to ask question after upload a file to check if their files were processed properly.

### Question API

The Question API receives questions from Chat and asks the retrieval component for relevant passages and their source details. It sends the question and passages to the language model, then returns the answer with citations to Chat.

### Retrieval component

The retrieval component receives a question from the Question API, embeds it with the same model used during ingestion, searches the vector database, and returns matching passages with their document names and sections.
