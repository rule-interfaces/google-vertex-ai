public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Skill: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let skillId: String
    }
}

extension Google.VertexAI.Path {
    public func skill(_ skillId: String) -> Google.VertexAI.Path.Skill { .init(contract: contract, skillId: skillId) }
}
