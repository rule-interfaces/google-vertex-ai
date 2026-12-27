public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct Memories: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public var memories: Google.VertexAI.Path.Project.Location.ReasoningEngine.Memories {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Memories {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoriesResponse {
        try await self.contract.projects.locations.reasoningEngines.memories.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.CreateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.create(projectId: self.projectId, locationId: self.locationId, reasoningEngineId: self.reasoningEngineId, query, request)
    }

    public func generate(
        allowedTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
        directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource? = nil,
        directMemoriesSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource? = nil,
        disableConsolidation: Bool? = nil,
        disableMemoryRevisions: Bool? = nil,
        metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
        metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.MetadataMergeStrategy? = nil,
        revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionLabels: [String: String]? = nil,
        revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        scope: [String: String]? = nil,
        timeZone: String? = nil,
        vertexSessionSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestVertexSessionSource? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.generate(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate(
                allowedTopics: allowedTopics,
                directContentsSource: directContentsSource,
                directMemoriesSource: directMemoriesSource,
                disableConsolidation: disableConsolidation,
                disableMemoryRevisions: disableMemoryRevisions,
                metadata: metadata,
                metadataMergeStrategy: metadataMergeStrategy,
                revisionExpireTime: revisionExpireTime,
                revisionLabels: revisionLabels,
                revisionTtl: revisionTtl,
                scope: scope,
                timeZone: timeZone,
                vertexSessionSource: vertexSessionSource
            )
        )
    }

    public func ingestEvents(
        scope: [String: String],
        directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource? = nil,
        disableMemoryRevisions: Bool? = nil,
        forceFlush: Bool? = nil,
        generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig? = nil,
        metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
        metadataMergeStrategy: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.MetadataMergeStrategy? = nil,
        revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionLabels: [String: String]? = nil,
        revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        streamId: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.ingestEvents(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents(
                scope: scope,
                directContentsSource: directContentsSource,
                disableMemoryRevisions: disableMemoryRevisions,
                forceFlush: forceFlush,
                generationTriggerConfig: generationTriggerConfig,
                metadata: metadata,
                metadataMergeStrategy: metadataMergeStrategy,
                revisionExpireTime: revisionExpireTime,
                revisionLabels: revisionLabels,
                revisionTtl: revisionTtl,
                streamId: streamId
            )
        )
    }

    public func purge(
        filter: String,
        filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil,
        force: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.memories.purge(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Purge(filter: filter, filterGroups: filterGroups, force: force)
        )
    }

    public func retrieve(
        scope: [String: String],
        filter: String? = nil,
        filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil,
        memoryTypes: [GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.MemoryTypes]? = nil,
        similaritySearchParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams? = nil,
        simpleRetrievalParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponse {
        try await self.contract.projects.locations.reasoningEngines.memories.retrieve(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve(
                scope: scope,
                filter: filter,
                filterGroups: filterGroups,
                memoryTypes: memoryTypes,
                similaritySearchParams: similaritySearchParams,
                simpleRetrievalParams: simpleRetrievalParams
            )
        )
    }
}
