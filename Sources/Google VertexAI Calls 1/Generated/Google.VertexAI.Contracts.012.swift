public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct ModelDeploymentMonitoringJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var modelDeploymentMonitoringJobs: Google.VertexAI.Path.ModelDeploymentMonitoringJobs { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct Models: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var models: Google.VertexAI.Path.Models { .init(contract: contract) }
}
