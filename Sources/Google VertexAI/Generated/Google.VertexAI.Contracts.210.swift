public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.SemanticGovernancePolicy {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let semanticGovernancePolicyId: String
    }
}

extension Google.VertexAI.Path.SemanticGovernancePolicy {
    public var operations: Google.VertexAI.Path.SemanticGovernancePolicy.Operations { .init(contract: contract, semanticGovernancePolicyId: semanticGovernancePolicyId) }
}

extension Google.VertexAI.Path.SemanticGovernancePolicy.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.semanticGovernancePolicies.operations.list(
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
