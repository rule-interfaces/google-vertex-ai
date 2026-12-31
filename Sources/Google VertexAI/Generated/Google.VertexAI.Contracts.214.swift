public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.ServingProfile {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let servingProfileId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.ServingProfile {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.ServingProfile.Operation { .init(contract: contract, servingProfileId: servingProfileId, operationId: operationId) }
}

extension Google.VertexAI.Path.ServingProfile.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.servingProfiles.operations.cancel(servingProfileId: self.servingProfileId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.servingProfiles.operations.get(
            servingProfileId: self.servingProfileId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ServingProfiles.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.servingProfiles.operations.delete(servingProfileId: self.servingProfileId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.servingProfiles.operations.wait(
            servingProfileId: self.servingProfileId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.ServingProfiles.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
