public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location {
    public struct MemoryBank: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func memoryBank(_ memoryBankId: String) -> Google.VertexAI.Path.Project.Location.MemoryBank {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public func ingestEvents(
        scope: [String: String],
        fields: String? = nil,
        directContentsSource: Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource? = nil,
        disableMemoryRevisions: Bool? = nil,
        forceFlush: Bool? = nil,
        generationTriggerConfig: Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig? = nil,
        metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
        metadataMergeStrategy: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.MetadataMergeStrategy? = nil,
        revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionLabels: [String: String]? = nil,
        revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        streamId: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.ingestEvents(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEventsQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents(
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
}
