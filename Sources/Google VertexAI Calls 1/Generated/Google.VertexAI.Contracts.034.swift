import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct RagEngineConfig: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var ragEngineConfig: Google.VertexAI.Path.Project.Location.RagEngineConfig { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.RagEngineConfig {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagEngineConfig {
        try await self.contract.projects.locations.ragEngineConfig.get(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        fields: String? = nil,
        name: String? = nil,
        ragManagedDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.ragEngineConfig.update(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.UpdateQuery(fields: fields),
            GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.Update(name: name, ragManagedDbConfig: ragManagedDbConfig)
        )
    }
}
