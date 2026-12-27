public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public struct Memories: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public var memories: Google.VertexAI.Path.Project.Location.MemoryBank.Memories { .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId) }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memories {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoriesResponse {
        try await self.contract.projects.locations.memoryBanks.memories.list(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.CreateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.create(projectId: self.projectId, locationId: self.locationId, memoryBankId: self.memoryBankId, query, request)
    }

    public func generate(
        allowedTopics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
        directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource? = nil,
        directMemoriesSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource? = nil,
        disableConsolidation: Bool? = nil,
        disableMemoryRevisions: Bool? = nil,
        metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
        metadataMergeStrategy: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Generate.MetadataMergeStrategy? = nil,
        revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionLabels: [String: String]? = nil,
        revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        scope: [String: String]? = nil,
        timeZone: String? = nil,
        vertexSessionSource: Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestVertexSessionSource? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.generate(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Generate(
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

    public func purge(
        filter: String,
        filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil,
        force: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.purge(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Purge(filter: filter, filterGroups: filterGroups, force: force)
        )
    }

    public func retrieve(
        scope: [String: String],
        filter: String? = nil,
        filterGroups: [Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter]? = nil,
        memoryTypes: [GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Retrieve.MemoryTypes]? = nil,
        similaritySearchParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams? = nil,
        simpleRetrievalParams: Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponse {
        try await self.contract.projects.locations.memoryBanks.memories.retrieve(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Retrieve(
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
