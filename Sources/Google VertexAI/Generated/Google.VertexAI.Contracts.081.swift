public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Endpoint {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let endpointId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Endpoint {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Endpoint.Operation { .init(contract: contract, endpointId: endpointId, operationId: operationId) }
}

extension Google.VertexAI.Path.Endpoint.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.endpoints.operations.cancel(endpointId: self.endpointId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.endpoints.operations.get(endpointId: self.endpointId, operationId: self.operationId, GoogleVertexAIContracts6.Endpoints.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.endpoints.operations.delete(endpointId: self.endpointId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.endpoints.operations.wait(
            endpointId: self.endpointId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.Endpoints.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
