import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types

extension Google.VertexAI.Path {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var operations: Google.VertexAI.Path.Operations { .init(contract: contract) }
}

extension Google.VertexAI.Path.Operations {
    public func list(
        filter: String? = nil,
        name: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.operations.list(
            GoogleVertexAIContracts7.Operations.Request.ListQuery(filter: filter, name: name, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess, fields: fields)
        )
    }
}
