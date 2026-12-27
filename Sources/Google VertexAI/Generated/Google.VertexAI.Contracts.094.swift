public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct HyperparameterTuningJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let hyperparameterTuningJobId: String
    }
}

extension Google.VertexAI.Path {
    public func hyperparameterTuningJob(_ hyperparameterTuningJobId: String) -> Google.VertexAI.Path.HyperparameterTuningJob {
        .init(contract: contract, hyperparameterTuningJobId: hyperparameterTuningJobId)
    }
}
