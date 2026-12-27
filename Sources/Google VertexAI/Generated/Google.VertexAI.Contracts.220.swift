public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Tensorboard {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path.Tensorboard {
    public var operations: Google.VertexAI.Path.Tensorboard.Operations { .init(contract: contract, tensorboardId: tensorboardId) }
}

extension Google.VertexAI.Path.Tensorboard.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.tensorboards.operations.list(
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts8.Tensorboards.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess)
        )
    }
}
