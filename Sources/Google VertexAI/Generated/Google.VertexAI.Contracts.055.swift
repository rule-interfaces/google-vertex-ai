public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset.DataItem {
    public struct Annotation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let dataItemId: String
        package let annotationId: String
    }
}

extension Google.VertexAI.Path.Dataset.DataItem {
    public func annotation(_ annotationId: String) -> Google.VertexAI.Path.Dataset.DataItem.Annotation {
        .init(contract: contract, datasetId: datasetId, dataItemId: dataItemId, annotationId: annotationId)
    }
}
