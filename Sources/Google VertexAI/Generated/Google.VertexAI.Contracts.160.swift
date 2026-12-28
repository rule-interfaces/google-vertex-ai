public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct PipelineJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let pipelineJobId: String
    }
}

extension Google.VertexAI.Path {
    public func pipelineJob(_ pipelineJobId: String) -> Google.VertexAI.Path.PipelineJob { .init(contract: contract, pipelineJobId: pipelineJobId) }
}
