public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let featurestoreId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Featurestore {
    public var operations: Google.VertexAI.Path.Project.Location.Featurestore.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, featurestoreId: featurestoreId) }
}

extension Google.VertexAI.Path.Project.Location.Featurestore.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.featurestores.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            featurestoreId: self.featurestoreId,
            GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
