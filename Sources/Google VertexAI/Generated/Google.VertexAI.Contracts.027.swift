public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public struct Experiment: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
        package let experimentId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public func experiment(_ experimentId: String) -> Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId, experimentId: experimentId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiment {
    public func batchCreate(
        requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardTimeSeriesResponse {
        try await self.contract.projects.locations.tensorboards.experiments.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreateQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreate(requests: requests)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment {
        try await self.contract.projects.locations.tensorboards.experiments.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.GetQuery(fields: fields)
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
        source: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment {
        try await self.contract.projects.locations.tensorboards.experiments.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                etag: etag,
                labels: labels,
                name: name,
                source: source,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.experiments.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.DeleteQuery(fields: fields)
        )
    }

    public func write(writeRunDataRequests: [Google.VertexAI.GoogleCloudAiplatformV1WriteTensorboardRunDataRequest], fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.tensorboards.experiments.write(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.WriteQuery(fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Write(writeRunDataRequests: writeRunDataRequests)
        )
    }
}
