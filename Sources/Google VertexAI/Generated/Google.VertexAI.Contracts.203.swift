public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Skill {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let skillId: String
    }
}

extension Google.VertexAI.Path.Skill {
    public var operations: Google.VertexAI.Path.Skill.Operations { .init(contract: contract, skillId: skillId) }
}

extension Google.VertexAI.Path.Skill.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.skills.operations.list(
            skillId: self.skillId,
            GoogleVertexAIContracts8.Skills.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
