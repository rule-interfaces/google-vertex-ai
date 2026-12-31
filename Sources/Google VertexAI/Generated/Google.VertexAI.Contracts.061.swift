public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Dataset.AnnotationSpec {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
        package let annotationSpecId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Dataset.AnnotationSpec {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Dataset.AnnotationSpec.Operation {
        .init(contract: contract, datasetId: datasetId, annotationSpecId: annotationSpecId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Dataset.AnnotationSpec.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.datasets.annotationSpecs.operations.cancel(datasetId: self.datasetId, annotationSpecId: self.annotationSpecId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.annotationSpecs.operations.get(
            datasetId: self.datasetId,
            annotationSpecId: self.annotationSpecId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.datasets.annotationSpecs.operations.delete(datasetId: self.datasetId, annotationSpecId: self.annotationSpecId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.annotationSpecs.operations.wait(
            datasetId: self.datasetId,
            annotationSpecId: self.annotationSpecId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
