public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.SpecialistPool {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let specialistPoolId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.SpecialistPool {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.SpecialistPool.Operation { .init(contract: contract, specialistPoolId: specialistPoolId, operationId: operationId) }
}

extension Google.VertexAI.Path.SpecialistPool.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.specialistPools.operations.cancel(specialistPoolId: self.specialistPoolId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.specialistPools.operations.get(
            specialistPoolId: self.specialistPoolId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.SpecialistPools.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.specialistPools.operations.delete(specialistPoolId: self.specialistPoolId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.specialistPools.operations.wait(
            specialistPoolId: self.specialistPoolId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.SpecialistPools.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
