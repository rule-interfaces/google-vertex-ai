public import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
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
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CacheConfig { try await self.contract.projects.cacheConfig.get(projectId: self.projectId) }

    public func update(
        _ query: GoogleVertexAIContracts9.Projects.CacheConfig.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts9.Projects.CacheConfig.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.cacheConfig.update(projectId: self.projectId, query, request)
    }
}
