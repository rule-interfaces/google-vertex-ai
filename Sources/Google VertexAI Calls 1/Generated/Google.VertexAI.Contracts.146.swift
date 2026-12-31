import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct SavedQuery: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let savedQueryId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public func savedQuery(_ savedQueryId: String) -> Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, savedQueryId: savedQueryId)
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.SavedQuery {
    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.savedQueries.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            savedQueryId: self.savedQueryId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.DeleteQuery(fields: fields)
        )
    }
}
