public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public struct Memory: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let memoryBankId: String
        package let memoryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank {
    public func memory(_ memoryId: String) -> Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
        .init(contract: contract, projectId: projectId, locationId: locationId, memoryBankId: memoryBankId, memoryId: memoryId)
    }
}

extension Google.VertexAI.Path.Project.Location.MemoryBank.Memory {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Memory {
        try await self.contract.projects.locations.memoryBanks.memories.get(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        context: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disableMemoryRevisions: Bool? = nil,
        displayName: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fact: String? = nil,
        metadata: [String: Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue]? = nil,
        name: String? = nil,
        revisionExpireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionLabels: [String: String]? = nil,
        revisionTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        scope: [String: String]? = nil,
        topics: [Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId]? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.update(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Update(
                context: context,
                createTime: createTime,
                description: description,
                disableMemoryRevisions: disableMemoryRevisions,
                displayName: displayName,
                expireTime: expireTime,
                fact: fact,
                metadata: metadata,
                name: name,
                revisionExpireTime: revisionExpireTime,
                revisionLabels: revisionLabels,
                revisionTtl: revisionTtl,
                scope: scope,
                topics: topics,
                ttl: ttl,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.DeleteQuery(fields: fields)
        )
    }

    public func rollback(targetRevisionId: Coder::Coder.Text<Int64>, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.memoryBanks.memories.rollback(
            projectId: self.projectId,
            locationId: self.locationId,
            memoryBankId: self.memoryBankId,
            memoryId: self.memoryId,
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.RollbackQuery(fields: fields),
            GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Rollback(targetRevisionId: targetRevisionId)
        )
    }
}
