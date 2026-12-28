public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct TrainingPipeline: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let trainingPipelineId: String
    }
}

extension Google.VertexAI.Path {
    public func trainingPipeline(_ trainingPipelineId: String) -> Google.VertexAI.Path.TrainingPipeline { .init(contract: contract, trainingPipelineId: trainingPipelineId) }
}
