public import Coder
public import Google_Protocol_Buffers
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project {
    public struct CacheConfig: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
    }
}

extension Google.VertexAI.Path.Project {
    public var cacheConfig: Google.VertexAI.Path.Project.CacheConfig { .init(contract: contract, projectId: projectId) }
}

extension Google.VertexAI.Path.Project.CacheConfig {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CacheConfig {
        try await self.contract.projects.cacheConfig.get(projectId: self.projectId, GoogleVertexAIContracts9.Projects.CacheConfig.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        disableCache: Bool? = nil,
        name: String? = nil,
        retentionConfig: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.cacheConfig.update(
            projectId: self.projectId,
            GoogleVertexAIContracts9.Projects.CacheConfig.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts9.Projects.CacheConfig.Request.Update(disableCache: disableCache, name: name, retentionConfig: retentionConfig)
        )
    }
}
