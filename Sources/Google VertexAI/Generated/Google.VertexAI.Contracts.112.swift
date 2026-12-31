public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.IndexEndpoint {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let indexEndpointId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.IndexEndpoint {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.IndexEndpoint.Operation { .init(contract: contract, indexEndpointId: indexEndpointId, operationId: operationId) }
}

extension Google.VertexAI.Path.IndexEndpoint.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.indexEndpoints.operations.cancel(indexEndpointId: self.indexEndpointId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.indexEndpoints.operations.get(
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.IndexEndpoints.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.indexEndpoints.operations.delete(indexEndpointId: self.indexEndpointId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.indexEndpoints.operations.wait(
            indexEndpointId: self.indexEndpointId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.IndexEndpoints.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
