public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Study {
    public struct Trial: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let studyId: String
        package let trialId: String
    }
}

extension Google.VertexAI.Path.Study {
    public func trial(_ trialId: String) -> Google.VertexAI.Path.Study.Trial { .init(contract: contract, studyId: studyId, trialId: trialId) }
}
