public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct AnnotationSpec: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let annotationSpecId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public func annotationSpec(_ annotationSpecId: String) -> Google.VertexAI.Path.Dataset.AnnotationSpec { .init(contract: contract, datasetId: datasetId, annotationSpecId: annotationSpecId) }
}
