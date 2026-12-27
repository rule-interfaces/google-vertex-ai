public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct TrainingPipelines: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var trainingPipelines: Google.VertexAI.Path.TrainingPipelines { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct TuningJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var tuningJobs: Google.VertexAI.Path.TuningJobs { .init(contract: contract) }
}
