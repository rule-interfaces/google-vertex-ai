public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct SemanticGovernancePolicy: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let semanticGovernancePolicyId: String
    }
}

extension Google.VertexAI.Path {
    public func semanticGovernancePolicy(_ semanticGovernancePolicyId: String) -> Google.VertexAI.Path.SemanticGovernancePolicy {
        .init(contract: contract, semanticGovernancePolicyId: semanticGovernancePolicyId)
    }
}
