public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct MetadataStore: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func metadataStore(_ metadataStoreId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataStore {
        try await self.contract.projects.locations.metadataStores.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.GetQuery(fields: fields)
        )
    }

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.metadataStores.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.DeleteQuery(force: force, fields: fields)
        )
    }
}
