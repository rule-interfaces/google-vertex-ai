# google-vertex-ai

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole API of Google's Vertex AI (aiplatform.v1), generated as typed Swift.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-vertex-ai", branch: "main")`
- `.product(name: "Google VertexAI", package: "google-vertex-ai")`
- `.product(name: "Google VertexAI HTTP Client", package: "google-vertex-ai")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google VertexAI Test Support", package: "google-vertex-ai")`

## Products

- `Google VertexAI` (library)
- `Google VertexAI HTTP Client` (library)
- `Google VertexAI Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes`
- `get(projectId:locationId:agentAnomalyDetectionScopeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes/{agentAnomalyDetectionScopeId}`
- `delete(projectId:locationId:agentAnomalyDetectionScopeId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes/{agentAnomalyDetectionScopeId}`

### `GoogleVertexAIContracts1.Projects.Locations.Agents`

- `getIamPolicy(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents`
- `get(projectId:locationId:agentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `update(projectId:locationId:agentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `delete(projectId:locationId:agentId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `search(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents:search`

### `GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions`

- `delete(projectId:locationId:agentId:interactionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}/interactions/{interactionId}`

### `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs`

- `cancel(projectId:locationId:batchPredictionJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs`
- `get(projectId:locationId:batchPredictionJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}`
- `delete(projectId:locationId:batchPredictionJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.CachedContents`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/cachedContents`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/cachedContents`
- `get(projectId:locationId:cachedContentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`
- `update(projectId:locationId:cachedContentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`
- `delete(projectId:locationId:cachedContentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`

### `GoogleVertexAIContracts1.Projects.Locations.CustomJobs`

- `cancel(projectId:locationId:customJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs`
- `get(projectId:locationId:customJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}`
- `delete(projectId:locationId:customJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations`

- `cancel(projectId:locationId:customJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:customJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:customJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}`
- `delete(projectId:locationId:customJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}`
- `list(projectId:locationId:customJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs`

- `cancel(projectId:locationId:dataLabelingJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs`
- `get(projectId:locationId:dataLabelingJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}`
- `delete(projectId:locationId:dataLabelingJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations`

- `cancel(projectId:locationId:dataLabelingJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:dataLabelingJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:dataLabelingJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `delete(projectId:locationId:dataLabelingJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `list(projectId:locationId:dataLabelingJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets`

- `export(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:export`
- `getIamPolicy(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:getIamPolicy`
- `import(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:import`
- `searchDataItems(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:searchDataItems`
- `setIamPolicy(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets`
- `get(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`
- `update(projectId:locationId:datasetId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`
- `delete(projectId:locationId:datasetId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs`

- `get(projectId:locationId:datasetId:annotationSpecId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/annotationSpecs/{annotationSpecId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations`

- `cancel(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:annotationSpecId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}`
- `delete(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}`
- `list(projectId:locationId:datasetId:annotationSpecId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems`

- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations`

- `list(projectId:locationId:datasetId:dataItemId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems/{dataItemId}/annotations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations`

- `cancel(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:dataItemId:annotationId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}`
- `delete(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}`
- `list(projectId:locationId:datasetId:dataItemId:annotationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations`

- `cancel(projectId:locationId:datasetId:dataItemId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:dataItemId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:dataItemId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}`
- `delete(projectId:locationId:datasetId:dataItemId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}`
- `list(projectId:locationId:datasetId:dataItemId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems/{dataItemId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions`

- `restore(projectId:locationId:datasetId:datasetVersionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}:restore`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions`
- `create(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions`
- `get(projectId:locationId:datasetId:datasetVersionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `update(projectId:locationId:datasetId:datasetVersionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `delete(projectId:locationId:datasetId:datasetVersionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations`

- `cancel(projectId:locationId:datasetId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}:wait`
- `get(projectId:locationId:datasetId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}`
- `delete(projectId:locationId:datasetId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries`

- `delete(projectId:locationId:datasetId:savedQueryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries/{savedQueryId}`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations`

- `cancel(projectId:locationId:datasetId:savedQueryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:savedQueryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:savedQueryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}`
- `delete(projectId:locationId:datasetId:savedQueryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}`
- `list(projectId:locationId:datasetId:savedQueryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries/{savedQueryId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files`

- `list(projectId:locationId:publisherId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files`
- `create(projectId:locationId:publisherId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files`
- `get(projectId:locationId:publisherId:fileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}`
- `delete(projectId:locationId:publisherId:fileId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content`

- `get(projectId:locationId:publisherId:fileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}/content`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download`

- `media(projectId:locationId:publisherId:fileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}/content?alt=media`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models`

- `batchEmbedContents(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:batchEmbedContents`
- `computeTokens(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:computeTokens`
- `countTokens(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:countTokens`
- `detectContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:detectContent`
- `embedContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:embedContent`
- `fetchPredictOperation(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:fetchPredictOperation`
- `generateContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:generateContent`
- `predict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:predict`
- `predictLongRunning(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:predictLongRunning`
- `rawPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:rawPredict`
- `serverStreamingPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:serverStreamingPredict`
- `streamGenerateContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:streamGenerateContent?alt=sse`
- `streamRawPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:streamRawPredict`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke`

- `create(projectId:locationId:publisherId:modelId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{publisherId}/{modelId}/invoke/{invokeId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/decisions`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses`
- `get(projectId:locationId:publisherId:responseId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/{responseId}`
- `delete(projectId:locationId:publisherId:responseId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/{responseId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/compact`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora`
- `get(projectId:locationId:ragCorporaId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`
- `update(projectId:locationId:ragCorporaId:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`
- `delete(projectId:locationId:ragCorporaId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations`

- `cancel(projectId:locationId:ragCorporaId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:ragCorporaId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}:wait`
- `get(projectId:locationId:ragCorporaId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `delete(projectId:locationId:ragCorporaId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `list(projectId:locationId:ragCorporaId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles`

- `get(projectId:locationId:ragCorporaId:ragFileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}`
- `delete(projectId:locationId:ragCorporaId:ragFileId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}`
- `import(projectId:locationId:ragCorporaId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:import`
- `list(projectId:locationId:ragCorporaId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations`

- `cancel(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}:cancel`
- `wait(projectId:locationId:ragCorporaId:ragFileId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}:wait`
- `get(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}`
- `delete(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}`
- `list(projectId:locationId:ragCorporaId:ragFileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload`

- `callAsFunction(projectId:locationId:ragCorporaId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:upload`
- `upload(projectId:locationId:ragCorporaId:_:)`: `POST /upload/v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:upload?uploadType=media`

### `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig`
- `update(projectId:locationId:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig`

### `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations`

- `cancel(projectId:locationId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}:cancel`
- `wait(projectId:locationId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}:wait`
- `get(projectId:locationId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}`
- `delete(projectId:locationId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations`

### `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine`
- `update(projectId:locationId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine`
- `deprovision(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine:deprovision`

### `GoogleVertexAIContracts2.Projects.Locations.Decisions`

- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/decisions:create`

### `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools`

- `queryDeployedModels(projectId:locationId:deploymentResourcePoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}:queryDeployedModels`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools`
- `get(projectId:locationId:deploymentResourcePoolId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`
- `update(projectId:locationId:deploymentResourcePoolId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`
- `delete(projectId:locationId:deploymentResourcePoolId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`

### `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations`

- `cancel(projectId:locationId:deploymentResourcePoolId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:deploymentResourcePoolId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:wait`
- `get(projectId:locationId:deploymentResourcePoolId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `delete(projectId:locationId:deploymentResourcePoolId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `list(projectId:locationId:deploymentResourcePoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations`

### `GoogleVertexAIContracts2.Projects.Locations.Detectors`

- `disable(projectId:locationId:detectorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:disable`
- `enable(projectId:locationId:detectorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:enable`
- `listRevisions(projectId:locationId:detectorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:listRevisions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors`
- `get(projectId:locationId:detectorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`
- `update(projectId:locationId:detectorId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`
- `delete(projectId:locationId:detectorId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints`

- `computeTokens(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:computeTokens`
- `countTokens(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:countTokens`
- `deployModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:deployModel`
- `directPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:directPredict`
- `directRawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:directRawPredict`
- `explain(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:explain`
- `fetchPredictOperation(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:fetchPredictOperation`
- `generateContent(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:generateContent`
- `mutateDeployedModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:mutateDeployedModel`
- `predict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:predict`
- `predictLongRunning(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:predictLongRunning`
- `rawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:rawPredict`
- `serverStreamingPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:serverStreamingPredict`
- `streamGenerateContent(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:streamGenerateContent?alt=sse`
- `streamRawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:streamRawPredict`
- `undeployModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:undeployModel`
- `update(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:update`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints`
- `get(projectId:locationId:endpointId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`
- `update(projectId:locationId:endpointId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`
- `delete(projectId:locationId:endpointId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions`

- `create(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/chat/completions`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke`

- `create(projectId:locationId:endpointId:deployedModelId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{endpointId}/{deployedModelId}/invoke/{invokeId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/google/science/inference`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke`

- `create(projectId:locationId:endpointId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/invoke/{invokeId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/completions`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/embeddings`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/responses`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations`

- `cancel(projectId:locationId:endpointId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:endpointId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}:wait`
- `get(projectId:locationId:endpointId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}`
- `delete(projectId:locationId:endpointId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}`
- `list(projectId:locationId:endpointId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses`

- `get(projectId:locationId:endpointId:responseId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/responses/{responseId}`
- `delete(projectId:locationId:endpointId:responseId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/responses/{responseId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationItems`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationItems`
- `get(projectId:locationId:evaluationItemId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationItems/{evaluationItemId}`
- `delete(projectId:locationId:evaluationItemId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationItems/{evaluationItemId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics`
- `get(projectId:locationId:evaluationMetricId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics/{evaluationMetricId}`
- `delete(projectId:locationId:evaluationMetricId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics/{evaluationMetricId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns`

- `cancel(projectId:locationId:evaluationRunId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationRuns`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationRuns`
- `get(projectId:locationId:evaluationRunId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}`
- `delete(projectId:locationId:evaluationRunId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationSets`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationSets`
- `get(projectId:locationId:evaluationSetId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `update(projectId:locationId:evaluationSetId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `delete(projectId:locationId:evaluationSetId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `import(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationSets:import`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups`

- `getIamPolicy(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups`
- `get(projectId:locationId:featureGroupId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`
- `update(projectId:locationId:featureGroupId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`
- `delete(projectId:locationId:featureGroupId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features`

- `batchCreate(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features:batchCreate`
- `list(projectId:locationId:featureGroupId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features`
- `create(projectId:locationId:featureGroupId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features`
- `get(projectId:locationId:featureGroupId:featureId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`
- `update(projectId:locationId:featureGroupId:featureId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`
- `delete(projectId:locationId:featureGroupId:featureId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations`

- `wait(projectId:locationId:featureGroupId:featureId:operationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureGroupId:featureId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}:wait`
- `get(projectId:locationId:featureGroupId:featureId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}`
- `delete(projectId:locationId:featureGroupId:featureId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations`

- `wait(projectId:locationId:featureGroupId:operationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureGroupId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `get(projectId:locationId:featureGroupId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}`
- `delete(projectId:locationId:featureGroupId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores`

- `getIamPolicy(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores`
- `get(projectId:locationId:featureOnlineStoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`
- `update(projectId:locationId:featureOnlineStoreId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`
- `delete(projectId:locationId:featureOnlineStoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews`

- `directWrite(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:directWrite`
- `fetchFeatureValues(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:fetchFeatureValues`
- `generateFetchAccessToken(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:generateFetchAccessToken`
- `getIamPolicy(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:getIamPolicy`
- `searchNearestEntities(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:searchNearestEntities`
- `setIamPolicy(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:setIamPolicy`
- `sync(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:sync`
- `testIamPermissions(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:testIamPermissions`
- `list(projectId:locationId:featureOnlineStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews`
- `create(projectId:locationId:featureOnlineStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews`
- `get(projectId:locationId:featureOnlineStoreId:featureViewId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`
- `update(projectId:locationId:featureOnlineStoreId:featureViewId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`
- `delete(projectId:locationId:featureOnlineStoreId:featureViewId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs`

- `get(projectId:locationId:featureOnlineStoreId:featureViewId:featureViewSyncId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{featureViewSyncId}`
- `list(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/featureViewSyncs`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations`

- `wait(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}:wait`
- `get(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}`
- `delete(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations`

- `wait(projectId:locationId:featureOnlineStoreId:operationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureOnlineStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:featureOnlineStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`
- `delete(projectId:locationId:featureOnlineStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores`

- `batchReadFeatureValues(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:batchReadFeatureValues`
- `getIamPolicy(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores`
- `get(projectId:locationId:featurestoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `update(projectId:locationId:featurestoreId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `delete(projectId:locationId:featurestoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `searchFeatures(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores:searchFeatures`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes`

- `deleteFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:deleteFeatureValues`
- `exportFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:exportFeatureValues`
- `getIamPolicy(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:getIamPolicy`
- `importFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:importFeatureValues`
- `readFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:readFeatureValues`
- `setIamPolicy(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:setIamPolicy`
- `streamingReadFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:streamingReadFeatureValues`
- `testIamPermissions(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:testIamPermissions`
- `writeFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:writeFeatureValues`
- `list(projectId:locationId:featurestoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes`
- `create(projectId:locationId:featurestoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes`
- `get(projectId:locationId:featurestoreId:entityTypeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`
- `update(projectId:locationId:featurestoreId:entityTypeId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features`

- `batchCreate(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features:batchCreate`
- `list(projectId:locationId:featurestoreId:entityTypeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features`
- `create(projectId:locationId:featurestoreId:entityTypeId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features`
- `get(projectId:locationId:featurestoreId:entityTypeId:featureId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`
- `update(projectId:locationId:featurestoreId:entityTypeId:featureId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:featureId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations`

- `cancel(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}`
- `list(projectId:locationId:featurestoreId:entityTypeId:featureId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations`

- `cancel(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:entityTypeId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}`
- `list(projectId:locationId:featurestoreId:entityTypeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations`

- `cancel(projectId:locationId:featurestoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}`
- `delete(projectId:locationId:featurestoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}`
- `list(projectId:locationId:featurestoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs`

- `cancel(projectId:locationId:hyperparameterTuningJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs`
- `get(projectId:locationId:hyperparameterTuningJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}`
- `delete(projectId:locationId:hyperparameterTuningJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}`

### `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations`

- `cancel(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:hyperparameterTuningJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `delete(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `list(projectId:locationId:hyperparameterTuningJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints`

- `deployIndex(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:deployIndex`
- `findNeighbors(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:findNeighbors`
- `mutateDeployedIndex(projectId:locationId:indexEndpointId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:mutateDeployedIndex`
- `readIndexDatapoints(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:readIndexDatapoints`
- `undeployIndex(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:undeployIndex`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints`
- `get(projectId:locationId:indexEndpointId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`
- `update(projectId:locationId:indexEndpointId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`
- `delete(projectId:locationId:indexEndpointId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`

### `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations`

- `cancel(projectId:locationId:indexEndpointId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:indexEndpointId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}:wait`
- `get(projectId:locationId:indexEndpointId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `delete(projectId:locationId:indexEndpointId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `list(projectId:locationId:indexEndpointId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Indexes`

- `removeDatapoints(projectId:locationId:indexId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}:removeDatapoints`
- `upsertDatapoints(projectId:locationId:indexId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}:upsertDatapoints`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes`
- `get(projectId:locationId:indexId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`
- `update(projectId:locationId:indexId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`
- `delete(projectId:locationId:indexId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`

### `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations`

- `cancel(projectId:locationId:indexId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:indexId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}:wait`
- `get(projectId:locationId:indexId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}`
- `delete(projectId:locationId:indexId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}`
- `list(projectId:locationId:indexId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Interactions`

- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactions:create`
- `createStream(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactions:createStream`
- `delete(projectId:locationId:interactionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/interactions/{interactionId}`

### `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp`

- `cancel(projectId:locationId:interactionsHttpId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactionsHttp/{interactionsHttpId}/cancel`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactionsHttp`
- `get(projectId:locationId:interactionsHttpId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/interactionsHttp/{interactionsHttpId}`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks`

- `ingestEvents(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}:ingestEvents`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories`

- `rollback(projectId:locationId:memoryBankId:memoryId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}:rollback`
- `list(projectId:locationId:memoryBankId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories`
- `create(projectId:locationId:memoryBankId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories`
- `get(projectId:locationId:memoryBankId:memoryId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `update(projectId:locationId:memoryBankId:memoryId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `delete(projectId:locationId:memoryBankId:memoryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `generate(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:generate`
- `purge(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:purge`
- `retrieve(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:retrieve`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations`

- `cancel(projectId:locationId:memoryBankId:memoryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}:cancel`
- `wait(projectId:locationId:memoryBankId:memoryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}:wait`
- `get(projectId:locationId:memoryBankId:memoryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}`
- `delete(projectId:locationId:memoryBankId:memoryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}`
- `list(projectId:locationId:memoryBankId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions`

- `get(projectId:locationId:memoryBankId:memoryId:revisionId:)`: `GET /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{revisionId}`
- `list(projectId:locationId:memoryBankId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}/revisions`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations`

- `cancel(projectId:locationId:memoryBankId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:memoryBankId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}:wait`
- `get(projectId:locationId:memoryBankId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}`
- `delete(projectId:locationId:memoryBankId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}`
- `list(projectId:locationId:memoryBankId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores`
- `get(projectId:locationId:metadataStoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}`
- `delete(projectId:locationId:metadataStoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts`

- `queryArtifactLineageSubgraph(projectId:locationId:metadataStoreId:artifactId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}:queryArtifactLineageSubgraph`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts`
- `get(projectId:locationId:metadataStoreId:artifactId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `update(projectId:locationId:metadataStoreId:artifactId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `delete(projectId:locationId:metadataStoreId:artifactId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations`

- `cancel(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:artifactId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:artifactId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts`

- `addContextArtifactsAndExecutions(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:addContextArtifactsAndExecutions`
- `addContextChildren(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:addContextChildren`
- `queryContextLineageSubgraph(projectId:locationId:metadataStoreId:contextId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:queryContextLineageSubgraph`
- `removeContextChildren(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:removeContextChildren`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts`
- `get(projectId:locationId:metadataStoreId:contextId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `update(projectId:locationId:metadataStoreId:contextId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `delete(projectId:locationId:metadataStoreId:contextId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations`

- `cancel(projectId:locationId:metadataStoreId:contextId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:contextId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:contextId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:contextId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:contextId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions`

- `addExecutionEvents(projectId:locationId:metadataStoreId:executionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}:addExecutionEvents`
- `queryExecutionInputsAndOutputs(projectId:locationId:metadataStoreId:executionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}:queryExecutionInputsAndOutputs`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions`
- `get(projectId:locationId:metadataStoreId:executionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `update(projectId:locationId:metadataStoreId:executionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `delete(projectId:locationId:metadataStoreId:executionId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations`

- `cancel(projectId:locationId:metadataStoreId:executionId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:executionId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:executionId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:executionId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:executionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas`

- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas`
- `get(projectId:locationId:metadataStoreId:metadataSchemaId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas/{metadataSchemaId}`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations`

- `cancel(projectId:locationId:metadataStoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}`
- `delete(projectId:locationId:metadataStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.MigratableResources`

- `batchMigrate(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources:batchMigrate`
- `search(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources:search`

### `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations`

- `cancel(projectId:locationId:migratableResourceId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:migratableResourceId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}:wait`
- `get(projectId:locationId:migratableResourceId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}`
- `delete(projectId:locationId:migratableResourceId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}`
- `list(projectId:locationId:migratableResourceId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs`

- `pause(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:pause`
- `resume(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:resume`
- `searchModelDeploymentMonitoringStatsAnomalies(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:searchModelDeploymentMonitoringStatsAnomalies`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs`
- `get(projectId:locationId:modelDeploymentMonitoringJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`
- `update(projectId:locationId:modelDeploymentMonitoringJobId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`
- `delete(projectId:locationId:modelDeploymentMonitoringJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations`

- `cancel(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:modelDeploymentMonitoringJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `delete(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `list(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Models`

- `deleteVersion(projectId:locationId:modelId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:deleteVersion`
- `export(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:export`
- `getIamPolicy(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:getIamPolicy`
- `listCheckpoints(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:listCheckpoints`
- `listVersions(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:listVersions`
- `mergeVersionAliases(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:mergeVersionAliases`
- `setIamPolicy(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:testIamPermissions`
- `updateExplanationDataset(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:updateExplanationDataset`
- `copy(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models:copy`
- `get(projectId:locationId:modelId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `update(projectId:locationId:modelId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `delete(projectId:locationId:modelId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models`
- `upload(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models:upload`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations`

- `get(projectId:locationId:modelId:evaluationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}`
- `import(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations:import`
- `list(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations`

- `cancel(projectId:locationId:modelId:evaluationId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}:cancel`
- `wait(projectId:locationId:modelId:evaluationId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}:wait`
- `get(projectId:locationId:modelId:evaluationId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}`
- `delete(projectId:locationId:modelId:evaluationId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}`
- `list(projectId:locationId:modelId:evaluationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices`

- `batchImport(projectId:locationId:modelId:evaluationId:sliceId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{sliceId}:batchImport`
- `get(projectId:locationId:modelId:evaluationId:sliceId:)`: `GET /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{sliceId}`
- `list(projectId:locationId:modelId:evaluationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}/slices`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Operations`

- `cancel(projectId:locationId:modelId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:modelId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}:wait`
- `get(projectId:locationId:modelId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}`
- `delete(projectId:locationId:modelId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}`
- `list(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents`

- `clearTrainingData(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:clearTrainingData`
- `disable(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:disable`
- `enable(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:enable`
- `get(projectId:locationId:monitoredAgentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions`

- `aggregate(projectId:locationId:monitoredAgentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions:aggregate`
- `get(projectId:locationId:monitoredAgentId:analyzedSessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions/{analyzedSessionId}`
- `list(projectId:locationId:monitoredAgentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations`

- `get(projectId:locationId:monitoredAgentId:analyzedSessionId:analyzedInvocationId:)`: `GET /v1/projects/{projectId}/{locationId}/{monitoredAgentId}/{analyzedSessionId}/{analyzedInvocationId}`
- `list(projectId:locationId:monitoredAgentId:analyzedSessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions/{analyzedSessionId}/analyzedInvocations`

### `GoogleVertexAIContracts4.Projects.Locations.NasJobs`

- `cancel(projectId:locationId:nasJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/nasJobs`
- `get(projectId:locationId:nasJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}`
- `delete(projectId:locationId:nasJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails`

- `get(projectId:locationId:nasJobId:nasTrialDetailId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}/nasTrialDetails/{nasTrialDetailId}`
- `list(projectId:locationId:nasJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}/nasTrialDetails`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs`
- `get(projectId:locationId:notebookExecutionJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}`
- `delete(projectId:locationId:notebookExecutionJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations`

- `cancel(projectId:locationId:notebookExecutionJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookExecutionJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookExecutionJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `delete(projectId:locationId:notebookExecutionJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `list(projectId:locationId:notebookExecutionJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates`

- `getIamPolicy(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates`
- `get(projectId:locationId:notebookRuntimeTemplateId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `update(projectId:locationId:notebookRuntimeTemplateId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `delete(projectId:locationId:notebookRuntimeTemplateId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `setDefault(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates:setDefault`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations`

- `cancel(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookRuntimeTemplateId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `delete(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `list(projectId:locationId:notebookRuntimeTemplateId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes`

- `start(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:start`
- `stop(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:stop`
- `upgrade(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:upgrade`
- `assign(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes:assign`
- `get(projectId:locationId:notebookRuntimeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}`
- `delete(projectId:locationId:notebookRuntimeId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations`

- `cancel(projectId:locationId:notebookRuntimeId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookRuntimeId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookRuntimeId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `delete(projectId:locationId:notebookRuntimeId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `list(projectId:locationId:notebookRuntimeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators`

- `activate(projectId:locationId:onlineEvaluatorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}:activate`
- `suspend(projectId:locationId:onlineEvaluatorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}:suspend`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators`
- `get(projectId:locationId:onlineEvaluatorId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`
- `update(projectId:locationId:onlineEvaluatorId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`
- `delete(projectId:locationId:onlineEvaluatorId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`

### `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations`

- `cancel(projectId:locationId:onlineEvaluatorId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:onlineEvaluatorId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:wait`
- `get(projectId:locationId:onlineEvaluatorId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `delete(projectId:locationId:onlineEvaluatorId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `list(projectId:locationId:onlineEvaluatorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Operations`

- `cancel(projectId:locationId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}:wait`
- `get(projectId:locationId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `delete(projectId:locationId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.PersistentResources`

- `reboot(projectId:locationId:persistentResourceId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}:reboot`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources`
- `get(projectId:locationId:persistentResourceId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`
- `update(projectId:locationId:persistentResourceId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`
- `delete(projectId:locationId:persistentResourceId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`

### `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations`

- `cancel(projectId:locationId:persistentResourceId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:persistentResourceId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}:wait`
- `get(projectId:locationId:persistentResourceId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}`
- `delete(projectId:locationId:persistentResourceId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}`
- `list(projectId:locationId:persistentResourceId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs`

- `cancel(projectId:locationId:pipelineJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}:cancel`
- `batchCancel(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs:batchCancel`
- `batchDelete(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs:batchDelete`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs`
- `get(projectId:locationId:pipelineJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}`
- `delete(projectId:locationId:pipelineJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations`

- `cancel(projectId:locationId:pipelineJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:pipelineJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:pipelineJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `delete(projectId:locationId:pipelineJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `list(projectId:locationId:pipelineJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines`

- `asyncQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:asyncQuery`
- `cancelAsyncQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:cancelAsyncQuery`
- `executeCode(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:executeCode`
- `getIamPolicy(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:getIamPolicy`
- `query(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:query`
- `setIamPolicy(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:setIamPolicy`
- `streamQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:streamQuery`
- `testIamPermissions(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines`
- `get(projectId:locationId:reasoningEngineId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`
- `update(projectId:locationId:reasoningEngineId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`
- `delete(projectId:locationId:reasoningEngineId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories`

- `rollback(projectId:locationId:reasoningEngineId:memoryId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}:rollback`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories`
- `create(projectId:locationId:reasoningEngineId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories`
- `get(projectId:locationId:reasoningEngineId:memoryId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `update(projectId:locationId:reasoningEngineId:memoryId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `delete(projectId:locationId:reasoningEngineId:memoryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `generate(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:generate`
- `ingestEvents(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:ingestEvents`
- `purge(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:purge`
- `retrieve(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:retrieve`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations`

- `cancel(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:memoryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}`
- `list(projectId:locationId:reasoningEngineId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions`

- `get(projectId:locationId:reasoningEngineId:memoryId:revisionId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{revisionId}`
- `list(projectId:locationId:reasoningEngineId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/revisions`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations`

- `cancel(projectId:locationId:reasoningEngineId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions`

- `query(projectId:locationId:reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:query`
- `streamQuery(projectId:locationId:reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:streamQuery`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots`

- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates`

- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `create(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments`

- `authorizeAccess(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:authorizeAccess`
- `execute(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:execute`
- `pause(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:pause`
- `resume(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:resume`
- `snapshot(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:snapshot`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `create(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions`

- `appendEvent(projectId:locationId:reasoningEngineId:sessionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}:appendEvent`
- `compact(projectId:locationId:reasoningEngineId:sessionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}:compact`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions`
- `create(projectId:locationId:reasoningEngineId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions`
- `get(projectId:locationId:reasoningEngineId:sessionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`
- `update(projectId:locationId:reasoningEngineId:sessionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`
- `delete(projectId:locationId:reasoningEngineId:sessionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events`

- `list(projectId:locationId:reasoningEngineId:sessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/events`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sessionId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}`
- `list(projectId:locationId:reasoningEngineId:sessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Schedules`

- `pause(projectId:locationId:scheduleId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}:pause`
- `resume(projectId:locationId:scheduleId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}:resume`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules`
- `get(projectId:locationId:scheduleId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`
- `update(projectId:locationId:scheduleId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`
- `delete(projectId:locationId:scheduleId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`

### `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations`

- `cancel(projectId:locationId:scheduleId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:scheduleId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}:wait`
- `get(projectId:locationId:scheduleId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}`
- `delete(projectId:locationId:scheduleId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}`
- `list(projectId:locationId:scheduleId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies`
- `get(projectId:locationId:semanticGovernancePolicyId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`
- `update(projectId:locationId:semanticGovernancePolicyId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`
- `delete(projectId:locationId:semanticGovernancePolicyId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`

### `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations`

- `cancel(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:semanticGovernancePolicyId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:wait`
- `get(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `delete(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `list(projectId:locationId:semanticGovernancePolicyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles`
- `get(projectId:locationId:servingProfileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`
- `update(projectId:locationId:servingProfileId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`
- `delete(projectId:locationId:servingProfileId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`

### `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations`

- `cancel(projectId:locationId:servingProfileId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:servingProfileId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}:wait`
- `get(projectId:locationId:servingProfileId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}`
- `delete(projectId:locationId:servingProfileId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}`
- `list(projectId:locationId:servingProfileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations`

- `cancel(projectId:locationId:skillId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:skillId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}:wait`
- `get(projectId:locationId:skillId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}`
- `delete(projectId:locationId:skillId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}`
- `list(projectId:locationId:skillId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools`
- `get(projectId:locationId:specialistPoolId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`
- `update(projectId:locationId:specialistPoolId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`
- `delete(projectId:locationId:specialistPoolId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`

### `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations`

- `cancel(projectId:locationId:specialistPoolId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:specialistPoolId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}:wait`
- `get(projectId:locationId:specialistPoolId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}`
- `delete(projectId:locationId:specialistPoolId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}`
- `list(projectId:locationId:specialistPoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Studies`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies`
- `get(projectId:locationId:studyId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}`
- `delete(projectId:locationId:studyId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}`
- `lookup(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies:lookup`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations`

- `cancel(projectId:locationId:studyId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:studyId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}:wait`
- `get(projectId:locationId:studyId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}`
- `delete(projectId:locationId:studyId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}`
- `list(projectId:locationId:studyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials`

- `addTrialMeasurement(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:addTrialMeasurement`
- `checkTrialEarlyStoppingState(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:checkTrialEarlyStoppingState`
- `complete(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:complete`
- `stop(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:stop`
- `list(projectId:locationId:studyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials`
- `create(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials`
- `get(projectId:locationId:studyId:trialId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}`
- `delete(projectId:locationId:studyId:trialId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}`
- `listOptimalTrials(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials:listOptimalTrials`
- `suggest(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials:suggest`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations`

- `cancel(projectId:locationId:studyId:trialId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}:cancel`
- `wait(projectId:locationId:studyId:trialId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}:wait`
- `get(projectId:locationId:studyId:trialId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}`
- `delete(projectId:locationId:studyId:trialId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}`
- `list(projectId:locationId:studyId:trialId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}/operations`

### `GoogleVertexAIContracts6.BatchPredictionJobs`

- `list(_:)`: `GET /v1/batchPredictionJobs`
- `create(_:_:)`: `POST /v1/batchPredictionJobs`
- `get(batchPredictionJobId:)`: `GET /v1/batchPredictionJobs/{batchPredictionJobId}`

### `GoogleVertexAIContracts6.CustomJobs.Operations`

- `cancel(customJobId:operationId:)`: `POST /v1/customJobs/{customJobId}/operations/{operationId}:cancel`
- `wait(customJobId:operationId:_:)`: `POST /v1/customJobs/{customJobId}/operations/{operationId}:wait`
- `get(customJobId:operationId:)`: `GET /v1/customJobs/{customJobId}/operations/{operationId}`
- `delete(customJobId:operationId:)`: `DELETE /v1/customJobs/{customJobId}/operations/{operationId}`
- `list(customJobId:_:)`: `GET /v1/customJobs/{customJobId}/operations`

### `GoogleVertexAIContracts6.DataLabelingJobs.Operations`

- `cancel(dataLabelingJobId:operationId:)`: `POST /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:cancel`
- `wait(dataLabelingJobId:operationId:_:)`: `POST /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:wait`
- `get(dataLabelingJobId:operationId:)`: `GET /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `delete(dataLabelingJobId:operationId:)`: `DELETE /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `list(dataLabelingJobId:_:)`: `GET /v1/dataLabelingJobs/{dataLabelingJobId}/operations`

### `GoogleVertexAIContracts6.Datasets`

- `list(_:)`: `GET /v1/datasets`
- `create(_:_:)`: `POST /v1/datasets`
- `get(datasetId:_:)`: `GET /v1/datasets/{datasetId}`
- `update(datasetId:_:_:)`: `PATCH /v1/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /v1/datasets/{datasetId}`

### `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations`

- `cancel(datasetId:annotationSpecId:operationId:)`: `POST /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}:cancel`
- `wait(datasetId:annotationSpecId:operationId:_:)`: `POST /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}:wait`
- `get(datasetId:annotationSpecId:operationId:)`: `GET /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}`
- `delete(datasetId:annotationSpecId:operationId:)`: `DELETE /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}`
- `list(datasetId:annotationSpecId:_:)`: `GET /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations`

### `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations`

- `cancel(datasetId:dataItemId:annotationId:operationId:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}:cancel`
- `wait(datasetId:dataItemId:annotationId:operationId:_:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}:wait`
- `get(datasetId:dataItemId:annotationId:operationId:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}`
- `delete(datasetId:dataItemId:annotationId:operationId:)`: `DELETE /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}`
- `list(datasetId:dataItemId:annotationId:_:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations`

### `GoogleVertexAIContracts6.Datasets.DataItems.Operations`

- `cancel(datasetId:dataItemId:operationId:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}:cancel`
- `wait(datasetId:dataItemId:operationId:_:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}:wait`
- `get(datasetId:dataItemId:operationId:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}`
- `delete(datasetId:dataItemId:operationId:)`: `DELETE /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}`
- `list(datasetId:dataItemId:_:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations`

### `GoogleVertexAIContracts6.Datasets.DatasetVersions`

- `restore(datasetId:datasetVersionId:)`: `GET /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}:restore`
- `list(datasetId:_:)`: `GET /v1/datasets/{datasetId}/datasetVersions`
- `create(datasetId:_:)`: `POST /v1/datasets/{datasetId}/datasetVersions`
- `get(datasetId:datasetVersionId:_:)`: `GET /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `update(datasetId:datasetVersionId:_:_:)`: `PATCH /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `delete(datasetId:datasetVersionId:)`: `DELETE /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`

### `GoogleVertexAIContracts6.Datasets.Operations`

- `cancel(datasetId:operationId:)`: `POST /v1/datasets/{datasetId}/operations/{operationId}:cancel`
- `wait(datasetId:operationId:_:)`: `POST /v1/datasets/{datasetId}/operations/{operationId}:wait`
- `get(datasetId:operationId:)`: `GET /v1/datasets/{datasetId}/operations/{operationId}`
- `delete(datasetId:operationId:)`: `DELETE /v1/datasets/{datasetId}/operations/{operationId}`
- `list(datasetId:_:)`: `GET /v1/datasets/{datasetId}/operations`

### `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations`

- `cancel(datasetId:savedQueryId:operationId:)`: `POST /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}:cancel`
- `wait(datasetId:savedQueryId:operationId:_:)`: `POST /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}:wait`
- `get(datasetId:savedQueryId:operationId:)`: `GET /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}`
- `delete(datasetId:savedQueryId:operationId:)`: `DELETE /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}`
- `list(datasetId:savedQueryId:_:)`: `GET /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations`

### `GoogleVertexAIContracts6.DeploymentResourcePools.Operations`

- `cancel(deploymentResourcePoolId:operationId:)`: `POST /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:cancel`
- `wait(deploymentResourcePoolId:operationId:_:)`: `POST /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:wait`
- `get(deploymentResourcePoolId:operationId:)`: `GET /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `delete(deploymentResourcePoolId:operationId:)`: `DELETE /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `list(deploymentResourcePoolId:_:)`: `GET /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations`

### `GoogleVertexAIContracts6.Endpoints`

- `computeTokens(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:computeTokens`
- `countTokens(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:countTokens`
- `fetchPredictOperation(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:fetchPredictOperation`
- `generateContent(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:generateContent`
- `predict(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:predict`
- `predictLongRunning(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:predictLongRunning`
- `streamGenerateContent(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:streamGenerateContent?alt=sse`

### `GoogleVertexAIContracts6.Endpoints.Chat.Completions`

- `create(endpointId:_:)`: `POST /v1/endpoints/{endpointId}/chat/completions`

### `GoogleVertexAIContracts6.Endpoints.Operations`

- `cancel(endpointId:operationId:)`: `POST /v1/endpoints/{endpointId}/operations/{operationId}:cancel`
- `wait(endpointId:operationId:_:)`: `POST /v1/endpoints/{endpointId}/operations/{operationId}:wait`
- `get(endpointId:operationId:)`: `GET /v1/endpoints/{endpointId}/operations/{operationId}`
- `delete(endpointId:operationId:)`: `DELETE /v1/endpoints/{endpointId}/operations/{operationId}`
- `list(endpointId:_:)`: `GET /v1/endpoints/{endpointId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations`

- `cancel(projectId:locationId:taskStoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:taskStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:taskStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}`
- `delete(projectId:locationId:taskStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}`
- `list(projectId:locationId:taskStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards`

- `batchRead(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:batchRead`
- `readSize(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:readSize`
- `readUsage(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:readUsage`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards`
- `get(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`
- `update(projectId:locationId:tensorboardId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`
- `delete(projectId:locationId:tensorboardId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments`

- `batchCreate(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}:batchCreate`
- `write(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}:write`
- `list(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments`
- `create(projectId:locationId:tensorboardId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments`
- `get(projectId:locationId:tensorboardId:experimentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`
- `update(projectId:locationId:tensorboardId:experimentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`
- `delete(projectId:locationId:tensorboardId:experimentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs`

- `write(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}:write`
- `batchCreate(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs:batchCreate`
- `list(projectId:locationId:tensorboardId:experimentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs`
- `create(projectId:locationId:tensorboardId:experimentId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs`
- `get(projectId:locationId:tensorboardId:experimentId:runId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`
- `update(projectId:locationId:tensorboardId:experimentId:runId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:runId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries`

- `exportTensorboardTimeSeries(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:exportTensorboardTimeSeries`
- `read(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:read`
- `readBlobData(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:readBlobData`
- `list(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/timeSeries`
- `create(projectId:locationId:tensorboardId:experimentId:runId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/timeSeries`
- `get(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`
- `update(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations`

- `cancel(projectId:locationId:tensorboardId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}`
- `delete(projectId:locationId:tensorboardId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}`
- `list(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines`

- `cancel(projectId:locationId:trainingPipelineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines`
- `get(projectId:locationId:trainingPipelineId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}`
- `delete(projectId:locationId:trainingPipelineId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}`

### `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations`

- `cancel(projectId:locationId:trainingPipelineId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:trainingPipelineId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}:wait`
- `get(projectId:locationId:trainingPipelineId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `delete(projectId:locationId:trainingPipelineId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `list(projectId:locationId:trainingPipelineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TuningJobs`

- `cancel(projectId:locationId:tuningJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs`
- `get(projectId:locationId:tuningJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}`
- `rebaseTunedModel(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs:rebaseTunedModel`

### `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations`

- `cancel(projectId:locationId:tuningJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:tuningJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:tuningJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}`
- `delete(projectId:locationId:tuningJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}`
- `list(projectId:locationId:tuningJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Voices`

- `delete(projectId:locationId:voiceId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/voices/{voiceId}:delete`
- `get(projectId:locationId:voiceId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/voices/{voiceId}:get`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/voices:create`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/voices:list`

### `GoogleVertexAIContracts7.FeatureGroups.Features.Operations`

- `wait(featureGroupId:featureId:operationId:_:)`: `GET /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}:wait`
- `waitOperationId(featureGroupId:featureId:operationId:_:)`: `POST /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}:wait`
- `get(featureGroupId:featureId:operationId:)`: `GET /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}`
- `delete(featureGroupId:featureId:operationId:)`: `DELETE /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureGroups.Operations`

- `wait(featureGroupId:operationId:_:)`: `GET /v1/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `waitOperationId(featureGroupId:operationId:_:)`: `POST /v1/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `get(featureGroupId:operationId:)`: `GET /v1/featureGroups/{featureGroupId}/operations/{operationId}`
- `delete(featureGroupId:operationId:)`: `DELETE /v1/featureGroups/{featureGroupId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations`

- `wait(featureOnlineStoreId:featureViewId:operationId:_:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}:wait`
- `waitOperationId(featureOnlineStoreId:featureViewId:operationId:_:)`: `POST /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}:wait`
- `get(featureOnlineStoreId:featureViewId:operationId:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}`
- `delete(featureOnlineStoreId:featureViewId:operationId:)`: `DELETE /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureOnlineStores.Operations`

- `wait(featureOnlineStoreId:operationId:_:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `waitOperationId(featureOnlineStoreId:operationId:_:)`: `POST /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `get(featureOnlineStoreId:operationId:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`
- `delete(featureOnlineStoreId:operationId:)`: `DELETE /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`

### `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations`

- `cancel(featurestoreId:entityTypeId:featureId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}:cancel`
- `wait(featurestoreId:entityTypeId:featureId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}:wait`
- `get(featurestoreId:entityTypeId:featureId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}`
- `delete(featurestoreId:entityTypeId:featureId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}`
- `list(featurestoreId:entityTypeId:featureId:_:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations`

### `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations`

- `cancel(featurestoreId:entityTypeId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}:cancel`
- `wait(featurestoreId:entityTypeId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}:wait`
- `get(featurestoreId:entityTypeId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}`
- `delete(featurestoreId:entityTypeId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}`
- `list(featurestoreId:entityTypeId:_:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations`

### `GoogleVertexAIContracts7.Featurestores.Operations`

- `cancel(featurestoreId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/operations/{operationId}:cancel`
- `wait(featurestoreId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/operations/{operationId}:wait`
- `get(featurestoreId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/operations/{operationId}`
- `delete(featurestoreId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/operations/{operationId}`
- `list(featurestoreId:_:)`: `GET /v1/featurestores/{featurestoreId}/operations`

### `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations`

- `cancel(hyperparameterTuningJobId:operationId:)`: `POST /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:cancel`
- `wait(hyperparameterTuningJobId:operationId:_:)`: `POST /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:wait`
- `get(hyperparameterTuningJobId:operationId:)`: `GET /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `delete(hyperparameterTuningJobId:operationId:)`: `DELETE /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `list(hyperparameterTuningJobId:_:)`: `GET /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations`

### `GoogleVertexAIContracts7.IndexEndpoints.Operations`

- `cancel(indexEndpointId:operationId:)`: `POST /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}:cancel`
- `wait(indexEndpointId:operationId:_:)`: `POST /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}:wait`
- `get(indexEndpointId:operationId:)`: `GET /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `delete(indexEndpointId:operationId:)`: `DELETE /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `list(indexEndpointId:_:)`: `GET /v1/indexEndpoints/{indexEndpointId}/operations`

### `GoogleVertexAIContracts7.Indexes.Operations`

- `cancel(indexId:operationId:)`: `POST /v1/indexes/{indexId}/operations/{operationId}:cancel`
- `wait(indexId:operationId:_:)`: `POST /v1/indexes/{indexId}/operations/{operationId}:wait`
- `get(indexId:operationId:)`: `GET /v1/indexes/{indexId}/operations/{operationId}`
- `delete(indexId:operationId:)`: `DELETE /v1/indexes/{indexId}/operations/{operationId}`
- `list(indexId:_:)`: `GET /v1/indexes/{indexId}/operations`

### `GoogleVertexAIContracts7.Interactions`

- `cancel(interactionId:)`: `POST /v1/interactions/{interactionId}:cancel`
- `poll(interactionId:_:)`: `GET /v1/interactions/{interactionId}:poll`
- `stream(interactionId:_:)`: `GET /v1/interactions/{interactionId}:stream`

### `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations`

- `cancel(memoryBankId:memoryId:operationId:)`: `POST /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}:cancel`
- `wait(memoryBankId:memoryId:operationId:_:)`: `POST /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}:wait`
- `get(memoryBankId:memoryId:operationId:)`: `GET /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}`
- `delete(memoryBankId:memoryId:operationId:)`: `DELETE /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}`
- `list(memoryBankId:memoryId:_:)`: `GET /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts7.MemoryBanks.Operations`

- `cancel(memoryBankId:operationId:)`: `POST /v1/memoryBanks/{memoryBankId}/operations/{operationId}:cancel`
- `wait(memoryBankId:operationId:_:)`: `POST /v1/memoryBanks/{memoryBankId}/operations/{operationId}:wait`
- `get(memoryBankId:operationId:)`: `GET /v1/memoryBanks/{memoryBankId}/operations/{operationId}`
- `delete(memoryBankId:operationId:)`: `DELETE /v1/memoryBanks/{memoryBankId}/operations/{operationId}`
- `list(memoryBankId:_:)`: `GET /v1/memoryBanks/{memoryBankId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations`

- `cancel(metadataStoreId:artifactId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:artifactId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}:wait`
- `get(metadataStoreId:artifactId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}`
- `delete(metadataStoreId:artifactId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}`
- `list(metadataStoreId:artifactId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations`

- `cancel(metadataStoreId:contextId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:contextId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}:wait`
- `get(metadataStoreId:contextId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}`
- `delete(metadataStoreId:contextId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}`
- `list(metadataStoreId:contextId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Executions.Operations`

- `cancel(metadataStoreId:executionId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:executionId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}:wait`
- `get(metadataStoreId:executionId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}`
- `delete(metadataStoreId:executionId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}`
- `list(metadataStoreId:executionId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Operations`

- `cancel(metadataStoreId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/operations/{operationId}:wait`
- `get(metadataStoreId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/operations/{operationId}`
- `delete(metadataStoreId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/operations/{operationId}`
- `list(metadataStoreId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/operations`

### `GoogleVertexAIContracts7.MigratableResources.Operations`

- `cancel(migratableResourceId:operationId:)`: `POST /v1/migratableResources/{migratableResourceId}/operations/{operationId}:cancel`
- `wait(migratableResourceId:operationId:_:)`: `POST /v1/migratableResources/{migratableResourceId}/operations/{operationId}:wait`
- `get(migratableResourceId:operationId:)`: `GET /v1/migratableResources/{migratableResourceId}/operations/{operationId}`
- `delete(migratableResourceId:operationId:)`: `DELETE /v1/migratableResources/{migratableResourceId}/operations/{operationId}`
- `list(migratableResourceId:_:)`: `GET /v1/migratableResources/{migratableResourceId}/operations`

### `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations`

- `cancel(modelDeploymentMonitoringJobId:operationId:)`: `POST /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:cancel`
- `wait(modelDeploymentMonitoringJobId:operationId:_:)`: `POST /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:wait`
- `get(modelDeploymentMonitoringJobId:operationId:)`: `GET /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `delete(modelDeploymentMonitoringJobId:operationId:)`: `DELETE /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `list(modelDeploymentMonitoringJobId:_:)`: `GET /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations`

### `GoogleVertexAIContracts7.Models.Evaluations.Operations`

- `cancel(modelId:evaluationId:operationId:)`: `POST /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}:cancel`
- `wait(modelId:evaluationId:operationId:_:)`: `POST /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}:wait`
- `get(modelId:evaluationId:operationId:)`: `GET /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}`
- `delete(modelId:evaluationId:operationId:)`: `DELETE /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}`
- `list(modelId:evaluationId:_:)`: `GET /v1/models/{modelId}/evaluations/{evaluationId}/operations`

### `GoogleVertexAIContracts7.Models.Operations`

- `cancel(modelId:operationId:)`: `POST /v1/models/{modelId}/operations/{operationId}:cancel`
- `wait(modelId:operationId:_:)`: `POST /v1/models/{modelId}/operations/{operationId}:wait`
- `get(modelId:operationId:)`: `GET /v1/models/{modelId}/operations/{operationId}`
- `delete(modelId:operationId:)`: `DELETE /v1/models/{modelId}/operations/{operationId}`
- `list(modelId:_:)`: `GET /v1/models/{modelId}/operations`

### `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations`

- `cancel(notebookExecutionJobId:operationId:)`: `POST /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:cancel`
- `wait(notebookExecutionJobId:operationId:_:)`: `POST /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:wait`
- `get(notebookExecutionJobId:operationId:)`: `GET /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `delete(notebookExecutionJobId:operationId:)`: `DELETE /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `list(notebookExecutionJobId:_:)`: `GET /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations`

### `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations`

- `cancel(notebookRuntimeTemplateId:operationId:)`: `POST /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:cancel`
- `wait(notebookRuntimeTemplateId:operationId:_:)`: `POST /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:wait`
- `get(notebookRuntimeTemplateId:operationId:)`: `GET /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `delete(notebookRuntimeTemplateId:operationId:)`: `DELETE /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `list(notebookRuntimeTemplateId:_:)`: `GET /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations`

### `GoogleVertexAIContracts7.NotebookRuntimes.Operations`

- `cancel(notebookRuntimeId:operationId:)`: `POST /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:cancel`
- `wait(notebookRuntimeId:operationId:_:)`: `POST /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:wait`
- `get(notebookRuntimeId:operationId:)`: `GET /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `delete(notebookRuntimeId:operationId:)`: `DELETE /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `list(notebookRuntimeId:_:)`: `GET /v1/notebookRuntimes/{notebookRuntimeId}/operations`

### `GoogleVertexAIContracts7.OnlineEvaluators.Operations`

- `cancel(onlineEvaluatorId:operationId:)`: `POST /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:cancel`
- `wait(onlineEvaluatorId:operationId:_:)`: `POST /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:wait`
- `get(onlineEvaluatorId:operationId:)`: `GET /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `delete(onlineEvaluatorId:operationId:)`: `DELETE /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `list(onlineEvaluatorId:_:)`: `GET /v1/onlineEvaluators/{onlineEvaluatorId}/operations`

### `GoogleVertexAIContracts7.Operations`

- `cancel(operationId:)`: `POST /v1/operations/{operationId}:cancel`
- `wait(operationId:_:)`: `POST /v1/operations/{operationId}:wait`
- `get(operationId:)`: `GET /v1/operations/{operationId}`
- `delete(operationId:)`: `DELETE /v1/operations/{operationId}`
- `list(_:)`: `GET /v1/operations`

### `GoogleVertexAIContracts7.PersistentResources.Operations`

- `cancel(persistentResourceId:operationId:)`: `POST /v1/persistentResources/{persistentResourceId}/operations/{operationId}:cancel`
- `wait(persistentResourceId:operationId:_:)`: `POST /v1/persistentResources/{persistentResourceId}/operations/{operationId}:wait`
- `get(persistentResourceId:operationId:)`: `GET /v1/persistentResources/{persistentResourceId}/operations/{operationId}`
- `delete(persistentResourceId:operationId:)`: `DELETE /v1/persistentResources/{persistentResourceId}/operations/{operationId}`
- `list(persistentResourceId:_:)`: `GET /v1/persistentResources/{persistentResourceId}/operations`

### `GoogleVertexAIContracts7.PipelineJobs.Operations`

- `cancel(pipelineJobId:operationId:)`: `POST /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}:cancel`
- `wait(pipelineJobId:operationId:_:)`: `POST /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}:wait`
- `get(pipelineJobId:operationId:)`: `GET /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `delete(pipelineJobId:operationId:)`: `DELETE /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `list(pipelineJobId:_:)`: `GET /v1/pipelineJobs/{pipelineJobId}/operations`

### `GoogleVertexAIContracts7.Publishers.Models`

- `computeTokens(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:computeTokens`
- `countTokens(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:countTokens`
- `fetchPredictOperation(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:fetchPredictOperation`
- `generateContent(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:generateContent`
- `predict(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:predict`
- `predictLongRunning(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:predictLongRunning`
- `streamGenerateContent(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:streamGenerateContent?alt=sse`
- `get(publisherId:modelId:_:)`: `GET /v1/publishers/{publisherId}/models/{modelId}`

### `GoogleVertexAIContracts7.RagCorpora.Operations`

- `cancel(ragCorporaId:operationId:)`: `POST /v1/ragCorpora/{ragCorporaId}/operations/{operationId}:cancel`
- `wait(ragCorporaId:operationId:_:)`: `POST /v1/ragCorpora/{ragCorporaId}/operations/{operationId}:wait`
- `get(ragCorporaId:operationId:)`: `GET /v1/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `delete(ragCorporaId:operationId:)`: `DELETE /v1/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `list(ragCorporaId:_:)`: `GET /v1/ragCorpora/{ragCorporaId}/operations`

### `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations`

- `cancel(ragCorporaId:ragFileId:operationId:)`: `POST /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}:cancel`
- `wait(ragCorporaId:ragFileId:operationId:_:)`: `POST /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}:wait`
- `get(ragCorporaId:ragFileId:operationId:)`: `GET /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}`
- `delete(ragCorporaId:ragFileId:operationId:)`: `DELETE /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}`
- `list(ragCorporaId:ragFileId:_:)`: `GET /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations`

### `GoogleVertexAIContracts8.RagEngineConfig.Operations`

- `cancel(operationId:)`: `POST /v1/ragEngineConfig/operations/{operationId}:cancel`
- `wait(operationId:_:)`: `POST /v1/ragEngineConfig/operations/{operationId}:wait`
- `get(operationId:)`: `GET /v1/ragEngineConfig/operations/{operationId}`
- `delete(operationId:)`: `DELETE /v1/ragEngineConfig/operations/{operationId}`
- `list(_:)`: `GET /v1/ragEngineConfig/operations`

### `GoogleVertexAIContracts8.ReasoningEngines`

- `asyncQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:asyncQuery`
- `cancelAsyncQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:cancelAsyncQuery`
- `executeCode(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:executeCode`
- `query(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:query`
- `streamQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:streamQuery`
- `list(_:)`: `GET /v1/reasoningEngines`
- `create(_:_:)`: `POST /v1/reasoningEngines`
- `get(reasoningEngineId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}`
- `update(reasoningEngineId:_:_:)`: `PATCH /v1/reasoningEngines/{reasoningEngineId}`
- `delete(reasoningEngineId:_:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}`

### `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations`

- `cancel(reasoningEngineId:memoryId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:memoryId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}:wait`
- `get(reasoningEngineId:memoryId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}`
- `delete(reasoningEngineId:memoryId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}`
- `list(reasoningEngineId:memoryId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts8.ReasoningEngines.Operations`

- `cancel(reasoningEngineId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}:wait`
- `get(reasoningEngineId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `delete(reasoningEngineId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/operations`

### `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions`

- `query(reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:query`
- `streamQuery(reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:streamQuery`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots`

- `get(reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `delete(reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates`

- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `create(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `get(reasoningEngineId:sandboxEnvironmentTemplateId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`
- `delete(reasoningEngineId:sandboxEnvironmentTemplateId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments`

- `authorizeAccess(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:authorizeAccess`
- `execute(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:execute`
- `pause(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:pause`
- `resume(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:resume`
- `snapshot(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:snapshot`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `create(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `get(reasoningEngineId:sandboxEnvironmentId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`
- `delete(reasoningEngineId:sandboxEnvironmentId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations`

- `cancel(reasoningEngineId:sessionId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sessionId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sessionId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}`
- `delete(reasoningEngineId:sessionId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}`
- `list(reasoningEngineId:sessionId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations`

### `GoogleVertexAIContracts8.Schedules.Operations`

- `cancel(scheduleId:operationId:)`: `POST /v1/schedules/{scheduleId}/operations/{operationId}:cancel`
- `wait(scheduleId:operationId:_:)`: `POST /v1/schedules/{scheduleId}/operations/{operationId}:wait`
- `get(scheduleId:operationId:)`: `GET /v1/schedules/{scheduleId}/operations/{operationId}`
- `delete(scheduleId:operationId:)`: `DELETE /v1/schedules/{scheduleId}/operations/{operationId}`
- `list(scheduleId:_:)`: `GET /v1/schedules/{scheduleId}/operations`

### `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations`

- `cancel(semanticGovernancePolicyId:operationId:)`: `POST /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:cancel`
- `wait(semanticGovernancePolicyId:operationId:_:)`: `POST /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:wait`
- `get(semanticGovernancePolicyId:operationId:)`: `GET /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `delete(semanticGovernancePolicyId:operationId:)`: `DELETE /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `list(semanticGovernancePolicyId:_:)`: `GET /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations`

### `GoogleVertexAIContracts8.ServingProfiles.Operations`

- `cancel(servingProfileId:operationId:)`: `POST /v1/servingProfiles/{servingProfileId}/operations/{operationId}:cancel`
- `wait(servingProfileId:operationId:_:)`: `POST /v1/servingProfiles/{servingProfileId}/operations/{operationId}:wait`
- `get(servingProfileId:operationId:)`: `GET /v1/servingProfiles/{servingProfileId}/operations/{operationId}`
- `delete(servingProfileId:operationId:)`: `DELETE /v1/servingProfiles/{servingProfileId}/operations/{operationId}`
- `list(servingProfileId:_:)`: `GET /v1/servingProfiles/{servingProfileId}/operations`

### `GoogleVertexAIContracts8.Skills.Operations`

- `cancel(skillId:operationId:)`: `POST /v1/skills/{skillId}/operations/{operationId}:cancel`
- `wait(skillId:operationId:_:)`: `POST /v1/skills/{skillId}/operations/{operationId}:wait`
- `get(skillId:operationId:)`: `GET /v1/skills/{skillId}/operations/{operationId}`
- `delete(skillId:operationId:)`: `DELETE /v1/skills/{skillId}/operations/{operationId}`
- `list(skillId:_:)`: `GET /v1/skills/{skillId}/operations`

### `GoogleVertexAIContracts8.SpecialistPools.Operations`

- `cancel(specialistPoolId:operationId:)`: `POST /v1/specialistPools/{specialistPoolId}/operations/{operationId}:cancel`
- `wait(specialistPoolId:operationId:_:)`: `POST /v1/specialistPools/{specialistPoolId}/operations/{operationId}:wait`
- `get(specialistPoolId:operationId:)`: `GET /v1/specialistPools/{specialistPoolId}/operations/{operationId}`
- `delete(specialistPoolId:operationId:)`: `DELETE /v1/specialistPools/{specialistPoolId}/operations/{operationId}`
- `list(specialistPoolId:_:)`: `GET /v1/specialistPools/{specialistPoolId}/operations`

### `GoogleVertexAIContracts8.Studies.Operations`

- `cancel(studyId:operationId:)`: `POST /v1/studies/{studyId}/operations/{operationId}:cancel`
- `wait(studyId:operationId:_:)`: `POST /v1/studies/{studyId}/operations/{operationId}:wait`
- `get(studyId:operationId:)`: `GET /v1/studies/{studyId}/operations/{operationId}`
- `delete(studyId:operationId:)`: `DELETE /v1/studies/{studyId}/operations/{operationId}`
- `list(studyId:_:)`: `GET /v1/studies/{studyId}/operations`

### `GoogleVertexAIContracts8.Studies.Trials.Operations`

- `cancel(studyId:trialId:operationId:)`: `POST /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}:cancel`
- `wait(studyId:trialId:operationId:_:)`: `POST /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}:wait`
- `get(studyId:trialId:operationId:)`: `GET /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}`
- `delete(studyId:trialId:operationId:)`: `DELETE /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}`
- `list(studyId:trialId:_:)`: `GET /v1/studies/{studyId}/trials/{trialId}/operations`

### `GoogleVertexAIContracts8.TaskStores.Operations`

- `cancel(taskStoreId:operationId:)`: `POST /v1/taskStores/{taskStoreId}/operations/{operationId}:cancel`
- `wait(taskStoreId:operationId:_:)`: `POST /v1/taskStores/{taskStoreId}/operations/{operationId}:wait`
- `get(taskStoreId:operationId:)`: `GET /v1/taskStores/{taskStoreId}/operations/{operationId}`
- `delete(taskStoreId:operationId:)`: `DELETE /v1/taskStores/{taskStoreId}/operations/{operationId}`
- `list(taskStoreId:_:)`: `GET /v1/taskStores/{taskStoreId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations`

- `cancel(tensorboardId:experimentId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}:cancel`
- `wait(tensorboardId:experimentId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}:wait`
- `get(tensorboardId:experimentId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}`
- `delete(tensorboardId:experimentId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}`
- `list(tensorboardId:experimentId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations`

- `cancel(tensorboardId:experimentId:runId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}:cancel`
- `wait(tensorboardId:experimentId:runId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}:wait`
- `get(tensorboardId:experimentId:runId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}`
- `delete(tensorboardId:experimentId:runId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}`
- `list(tensorboardId:experimentId:runId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations`

- `cancel(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:cancel`
- `wait(tensorboardId:experimentId:runId:timeSeriesId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:wait`
- `get(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `delete(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `list(tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/timeSeries/{timeSeriesId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Operations`

- `cancel(tensorboardId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/operations/{operationId}:cancel`
- `wait(tensorboardId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/operations/{operationId}:wait`
- `get(tensorboardId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/operations/{operationId}`
- `delete(tensorboardId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/operations/{operationId}`
- `list(tensorboardId:_:)`: `GET /v1/tensorboards/{tensorboardId}/operations`

### `GoogleVertexAIContracts8.TrainingPipelines.Operations`

- `cancel(trainingPipelineId:operationId:)`: `POST /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}:cancel`
- `wait(trainingPipelineId:operationId:_:)`: `POST /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}:wait`
- `get(trainingPipelineId:operationId:)`: `GET /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `delete(trainingPipelineId:operationId:)`: `DELETE /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `list(trainingPipelineId:_:)`: `GET /v1/trainingPipelines/{trainingPipelineId}/operations`

### `GoogleVertexAIContracts8.TuningJobs.Operations`

- `cancel(tuningJobId:operationId:)`: `POST /v1/tuningJobs/{tuningJobId}/operations/{operationId}:cancel`
- `wait(tuningJobId:operationId:_:)`: `POST /v1/tuningJobs/{tuningJobId}/operations/{operationId}:wait`
- `get(tuningJobId:operationId:)`: `GET /v1/tuningJobs/{tuningJobId}/operations/{operationId}`
- `delete(tuningJobId:operationId:)`: `DELETE /v1/tuningJobs/{tuningJobId}/operations/{operationId}`
- `list(tuningJobId:_:)`: `GET /v1/tuningJobs/{tuningJobId}/operations`

### `GoogleVertexAIContracts9.Projects.CacheConfig`

- `get(projectId:)`: `GET /v1/projects/{projectId}/cacheConfig`
- `update(projectId:_:_:)`: `PATCH /v1/projects/{projectId}/cacheConfig`

### `GoogleVertexAIContracts9.Projects.Locations`

- `askContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:askContexts`
- `asyncRetrieveContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:asyncRetrieveContexts`
- `augmentPrompt(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:augmentPrompt`
- `corroborateContent(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:corroborateContent`
- `deploy(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:deploy`
- `evaluateDataset(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:evaluateDataset`
- `evaluateInstances(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:evaluateInstances`
- `generateInstanceRubrics(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateInstanceRubrics`
- `generateLossClusters(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateLossClusters`
- `generateSyntheticData(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateSyntheticData`
- `generateUserScenarios(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateUserScenarios`
- `retrieveContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:retrieveContexts`
- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/locations`

## Laws

- `Google.VertexAI.API.Laws.reads(_:)`

## Left out

- The three methods that Google's description declares without a project (`v1:evaluateDataset`, `v1:evaluateInstances`, `v1:generateInstanceRubrics`): the generator writes no call for an address that is only a version and a verb. The same three under `projects/{project}/locations/{location}` are here.
- The calls that Google offers over gRPC alone, both directions streamed (`StreamDirectPredict`, `StreamDirectRawPredict`, `StreamingPredict`, `StreamingRawPredict`, `FeatureViewDirectWrite`), and the Live API: the description of the REST API does not hold them.
- Parts as they arrive from `streamRawPredict` and `streamQuery`: their replies are the bytes of the model's own answer, given whole.
- A word that marks the end of `streamGenerateContent`: Google states none, so a stream ends where Google closes it, and one that is cut between two parts is not told apart from a whole one.
- A service account's sign-in: the client takes an access token or an API key. [google-identity](https://github.com/rule-interfaces/google-identity) gives a token; a server signs in with the key file of a service account through its product `Google Identity Service`.
- An API key asks Google's models without a project, in Google's express mode, which is a preview. `http` is an `HTTP.Client`:

  ```swift
  let client = Google.VertexAI.client(key: try Google.VertexAI.Key(key), over: http)
  let gemini = Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("gemini-2.5-flash")
  for try await part in try await gemini.streamGenerateContent(contents: [.init(parts: [.init(text: "Hello")], role: "user")]) {
      print(part.candidates?.first?.content?.parts?.first?.text ?? "")
  }
  ```

  With a project, sign with an access token and send the calls to the address of the location:

  ```swift
  let client = try Google.VertexAI.client(access: token, origin: Google.VertexAI.origin(location: "europe-west4")!, over: http)
  let models = Google.VertexAI.Path(Google.VertexAI.API(over: client)).project("my-project").location("europe-west4").publisher("google")
  ```

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/aiplatform.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/aiplatform.v1.json) of googleapis/discovery-artifact-manager, revision 20261216, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in it, and from which source.

`swift run --traits Generator "Google VertexAI Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
