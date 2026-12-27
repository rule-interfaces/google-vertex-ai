public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Featurestores: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var featurestores: Google.VertexAI.Path.Featurestores { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct HyperparameterTuningJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var hyperparameterTuningJobs: Google.VertexAI.Path.HyperparameterTuningJobs { .init(contract: contract) }
}
