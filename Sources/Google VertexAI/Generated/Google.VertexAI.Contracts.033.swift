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
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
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
                readMask: readMask,
                fields: fields
            )
        )
    }

    public func create(
        tensorboardTimeSeriesId: String? = nil,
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
        valueType: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.ValueType? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries {
        try await self.contract.projects.locations.tensorboards.experiments.runs.timeSeries.create(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.CreateQuery(tensorboardTimeSeriesId: tensorboardTimeSeriesId, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create(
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
}
