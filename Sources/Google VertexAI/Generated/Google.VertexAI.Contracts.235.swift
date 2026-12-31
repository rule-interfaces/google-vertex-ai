public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment {
    public var operations: Google.VertexAI.Path.Tensorboard.Experiment.Operations { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId) }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.tensorboards.experiments.operations.list(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
