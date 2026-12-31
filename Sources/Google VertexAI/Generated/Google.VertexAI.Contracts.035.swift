public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import IETF_RFC_4648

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
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        metadata: Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata? = nil,
        name: String? = nil,
        pluginData: IETF.RFC.`4648`.Base64.Bytes? = nil,
        pluginName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.ValueType? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                metadata: metadata,
                name: name,
                pluginData: pluginData,
                pluginName: pluginName,
                updateTime: updateTime,
                valueType: valueType
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.DeleteQuery(fields: fields)
        )
    }

    public func exportTensorboardTimeSeries(
        fields: String? = nil,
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
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeriesQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeries(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }

    public func read(
        filter: String? = nil,
        maxDataPoints: Int32? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardTimeSeriesDataResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.read(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadQuery(filter: filter, maxDataPoints: maxDataPoints, fields: fields)
        )
    }

    public func readBlobData(blobIds: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardBlobDataResponse] {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.readBlobData(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            timeSeriesId: self.timeSeriesId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadBlobDataQuery(blobIds: blobIds, fields: fields)
        )
    }
}
