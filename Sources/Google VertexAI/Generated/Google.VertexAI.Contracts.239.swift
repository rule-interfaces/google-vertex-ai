public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run {
    public var operations: Google.VertexAI.Path.Tensorboard.Experiment.Run.Operations { .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId) }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.tensorboards.experiments.runs.operations.list(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
