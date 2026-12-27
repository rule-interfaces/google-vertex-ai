public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.MetadataStore.Context {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let metadataStoreId: String
        package let contextId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Context {
    public var operations: Google.VertexAI.Path.Project.Location.MetadataStore.Context.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, metadataStoreId: metadataStoreId, contextId: contextId)
    }
}

extension Google.VertexAI.Path.Project.Location.MetadataStore.Context.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.metadataStores.contexts.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            metadataStoreId: self.metadataStoreId,
            contextId: self.contextId,
            GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
