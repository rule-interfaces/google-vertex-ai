public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public struct MetadataSchema: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let metadataSchemaId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore {
    public func metadataSchema(_ metadataSchemaId: String) -> Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchema {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, metadataSchemaId: metadataSchemaId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchema {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema {
        try await self.contract.projects.locations.metadataStores.metadataSchemas.get(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            metadataSchemaId: self.metadataSchemaId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.GetQuery(fields: fields)
        )
    }
}
