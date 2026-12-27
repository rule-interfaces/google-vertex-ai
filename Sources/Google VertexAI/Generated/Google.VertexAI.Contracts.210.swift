public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Study {
    public struct Trials: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let studyId: String
    }
}

extension Google.VertexAI.Path.Study {
    public var trials: Google.VertexAI.Path.Study.Trials { .init(contract: contract, studyId: studyId) }
}
