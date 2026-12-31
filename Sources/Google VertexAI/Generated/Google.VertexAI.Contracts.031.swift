public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
    public struct Run: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
        package let experimentId: String
        package let runId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
    public func run(_ runId: String) -> Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId, experimentId: experimentId, runId: runId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun {
        try await self.contract.projects.locations.tensorboards.experiments.runs.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun {
        try await self.contract.projects.locations.tensorboards.experiments.runs.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                labels: labels,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.experiments.runs.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.DeleteQuery(fields: fields)
        )
    }

    public func write(
        fields: String? = nil,
        tensorboardRun: String? = nil,
        timeSeriesData: [Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData]? = nil
    ) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.tensorboards.experiments.runs.write(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            runId: self.runId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.WriteQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Write(tensorboardRun: tensorboardRun, timeSeriesData: timeSeriesData)
        )
    }
}
