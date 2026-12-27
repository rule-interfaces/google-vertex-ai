public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.IndexEndpoint {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let indexEndpointId: String
    }
}

extension Google.VertexAI.Path.IndexEndpoint {
    public var operations: Google.VertexAI.Path.IndexEndpoint.Operations { .init(contract: contract, indexEndpointId: indexEndpointId) }
}

extension Google.VertexAI.Path.IndexEndpoint.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.indexEndpoints.operations.list(
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts7.IndexEndpoints.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
