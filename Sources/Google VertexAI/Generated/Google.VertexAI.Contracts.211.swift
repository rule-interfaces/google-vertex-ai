public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.SemanticGovernancePolicy {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let semanticGovernancePolicyId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.SemanticGovernancePolicy {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.SemanticGovernancePolicy.Operation {
        .init(contract: contract, semanticGovernancePolicyId: semanticGovernancePolicyId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.SemanticGovernancePolicy.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.semanticGovernancePolicies.operations.cancel(semanticGovernancePolicyId: self.semanticGovernancePolicyId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.semanticGovernancePolicies.operations.get(
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.semanticGovernancePolicies.operations.delete(semanticGovernancePolicyId: self.semanticGovernancePolicyId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.semanticGovernancePolicies.operations.wait(
            semanticGovernancePolicyId: self.semanticGovernancePolicyId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
