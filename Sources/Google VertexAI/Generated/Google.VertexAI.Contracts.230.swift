public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
        package let timeSeriesId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep {
    public var operations: Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operations {
        .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId, timeSeriesId: timeSeriesId)
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.tensorboards.experiments.runs.timeSeries.operations.list(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess
            )
        )
    }
}
