public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6

extension Google.VertexAI.Path.Dataset.AnnotationSpec {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let annotationSpecId: String
    }
}

extension Google.VertexAI.Path.Dataset.AnnotationSpec {
    public var operations: Google.VertexAI.Path.Dataset.AnnotationSpec.Operations { .init(contract: contract, datasetId: datasetId, annotationSpecId: annotationSpecId) }
}

extension Google.VertexAI.Path.Dataset.AnnotationSpec.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.datasets.annotationSpecs.operations.list(
            datasetId: self.datasetId,
            annotationSpecId: self.annotationSpecId,
            GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
