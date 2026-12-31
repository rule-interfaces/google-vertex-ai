public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
        package let timeSeriesId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operation {
        .init(contract: contract, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId, timeSeriesId: timeSeriesId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.tensorboards.experiments.runs.timeSeries.operations.cancel(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.tensorboards.experiments.runs.timeSeries.operations.get(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.tensorboards.experiments.runs.timeSeries.operations.delete(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.tensorboards.experiments.runs.timeSeries.operations.wait(
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
