public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem {
    public struct Annotation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
        package let dataItemId: String
        package let annotationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset.DataItem {
    public func annotation(_ annotationId: String) -> Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation {
        .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId, dataItemId: dataItemId, annotationId: annotationId)
    }
}
