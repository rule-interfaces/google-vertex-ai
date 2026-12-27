public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct DataItem: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let dataItemId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public func dataItem(_ dataItemId: String) -> Google.VertexAI.Path.Project.Location.Dataset.DataItem {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, dataItemId: dataItemId)
    }
}
