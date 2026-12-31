public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Skill {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let skillId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Skill {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Skill.Operation { .init(contract: contract, skillId: skillId, operationId: operationId) }
}

extension Google.VertexAI.Path.Skill.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.skills.operations.cancel(skillId: self.skillId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.skills.operations.get(skillId: self.skillId, operationId: self.operationId, GoogleVertexAIContracts8.Skills.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.skills.operations.delete(skillId: self.skillId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.skills.operations.wait(
            skillId: self.skillId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.Skills.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
