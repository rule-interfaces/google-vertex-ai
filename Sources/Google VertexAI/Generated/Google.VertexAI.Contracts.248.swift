public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.TrainingPipeline {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let trainingPipelineId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.TrainingPipeline {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.TrainingPipeline.Operation { .init(contract: contract, trainingPipelineId: trainingPipelineId, operationId: operationId) }
}

extension Google.VertexAI.Path.TrainingPipeline.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.trainingPipelines.operations.cancel(trainingPipelineId: self.trainingPipelineId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.trainingPipelines.operations.get(
            trainingPipelineId: self.trainingPipelineId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.TrainingPipelines.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.trainingPipelines.operations.delete(trainingPipelineId: self.trainingPipelineId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.trainingPipelines.operations.wait(
            trainingPipelineId: self.trainingPipelineId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.TrainingPipelines.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
