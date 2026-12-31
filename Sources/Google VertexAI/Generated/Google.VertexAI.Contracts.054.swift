public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Dataset {
    public struct AnnotationSpecs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Dataset {
    public var annotationSpecs: Google.VertexAI.Path.Dataset.AnnotationSpecs { .init(contract: contract, datasetId: datasetId) }
}
