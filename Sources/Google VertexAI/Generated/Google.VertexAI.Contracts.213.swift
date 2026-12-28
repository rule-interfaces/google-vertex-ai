public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Study: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let studyId: String
    }
}

extension Google.VertexAI.Path {
    public func study(_ studyId: String) -> Google.VertexAI.Path.Study { .init(contract: contract, studyId: studyId) }
}
