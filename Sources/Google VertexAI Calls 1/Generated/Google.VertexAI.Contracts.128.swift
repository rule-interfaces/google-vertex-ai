public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.Dataset {
    public struct AnnotationSpecs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public var annotationSpecs: Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpecs { .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId) }
}
