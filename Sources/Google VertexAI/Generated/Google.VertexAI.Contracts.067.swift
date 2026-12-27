public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Endpoint {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let endpointId: String
    }
}

extension Google.VertexAI.Path.Endpoint {
    public var operations: Google.VertexAI.Path.Endpoint.Operations { .init(contract: contract, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Endpoint.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.endpoints.operations.list(
            endpointId: self.endpointId,
            GoogleVertexAIContracts6.Endpoints.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
