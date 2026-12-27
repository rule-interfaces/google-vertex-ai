public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct PersistentResource: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let persistentResourceId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func persistentResource(_ persistentResourceId: String) -> Google.VertexAI.Path.Project.Location.PersistentResource {
        .init(contract: contract, projectId: projectId, locationId: locationId, persistentResourceId: persistentResourceId)
    }
}

extension Google.VertexAI.Path.Project.Location.PersistentResource {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PersistentResource {
        try await self.contract.projects.locations.persistentResources.get(projectId: self.projectId, locationId: self.locationId, persistentResourceId: self.persistentResourceId)
    }

    public func update(
        _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.update(projectId: self.projectId, locationId: self.locationId, persistentResourceId: self.persistentResourceId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.delete(projectId: self.projectId, locationId: self.locationId, persistentResourceId: self.persistentResourceId)
    }

    public func reboot(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.persistentResources.reboot(projectId: self.projectId, locationId: self.locationId, persistentResourceId: self.persistentResourceId, request)
    }
}
