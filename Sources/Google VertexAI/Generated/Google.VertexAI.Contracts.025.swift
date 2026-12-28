public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
    public struct TimeSeries: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
    public var timeSeries: Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeries {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeries {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardTimeSeriesResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readMask: readMask
            )
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.CreateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.create(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            query,
            request
        )
    }
}
