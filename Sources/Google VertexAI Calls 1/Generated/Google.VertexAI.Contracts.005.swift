public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct CustomJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var customJobs: Google.VertexAI.Path.CustomJobs { .init(contract: contract) }
}

extension Google.VertexAI.Path {
    public struct DataLabelingJobs: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var dataLabelingJobs: Google.VertexAI.Path.DataLabelingJobs { .init(contract: contract) }
}
