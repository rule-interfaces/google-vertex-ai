import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let savedQueryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
    public var operations: Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, savedQueryId: savedQueryId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.datasets.savedQueries.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
