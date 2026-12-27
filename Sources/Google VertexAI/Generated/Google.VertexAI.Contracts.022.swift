public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
    public struct TimeSeriesStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
        package let timeSeriesId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
    public func timeSeries(_ timeSeriesId: String) -> Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeriesStep {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId, timeSeriesId: timeSeriesId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeriesStep {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId
        )
    }

    public func exportTensorboardTimeSeries(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExportTensorboardTimeSeriesDataResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.exportTensorboardTimeSeries(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeries(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }

    public func read(filter: String? = nil, maxDataPoints: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardTimeSeriesDataResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.read(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadQuery(filter: filter, maxDataPoints: maxDataPoints)
        )
    }

    public func readBlobData(blobIds: [String]? = nil) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardBlobDataResponse] {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.readBlobData(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadBlobDataQuery(blobIds: blobIds)
        )
    }
}
