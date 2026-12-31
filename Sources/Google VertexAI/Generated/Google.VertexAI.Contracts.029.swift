public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
    public struct Runs: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
        package let experimentId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
    public var runs: Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Runs {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId, experimentId: experimentId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Runs {
    public func batchCreate(
        requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardRunRequest],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardRunsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreateQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreate(requests: requests)
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardRunsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.ListQuery(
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
        tensorboardRunId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun {
        try await self.contract.projects.locations.tensorboards.experiments.runs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.CreateQuery(tensorboardRunId: tensorboardRunId, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Create(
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
}
