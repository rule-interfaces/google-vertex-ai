public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct TuningJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tuningJobId: String
    }
}

extension Google.VertexAI.Path {
    public func tuningJob(_ tuningJobId: String) -> Google.VertexAI.Path.TuningJob { .init(contract: contract, tuningJobId: tuningJobId) }
}
