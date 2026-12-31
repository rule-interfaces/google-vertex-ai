public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.TrainingPipeline {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let trainingPipelineId: String
    }
}

extension Google.VertexAI.Path.TrainingPipeline {
    public var operations: Google.VertexAI.Path.TrainingPipeline.Operations { .init(contract: contract, trainingPipelineId: trainingPipelineId) }
}

extension Google.VertexAI.Path.TrainingPipeline.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.trainingPipelines.operations.list(
            trainingPipelineId: self.trainingPipelineId,
            GoogleVertexAIContracts8.TrainingPipelines.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
