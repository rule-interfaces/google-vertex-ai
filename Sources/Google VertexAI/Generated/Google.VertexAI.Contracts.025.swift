public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public struct Experiments: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public var experiments: Google.VertexAI.Path.Project.Location.Tensorboard.Experiments { .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId) }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard.Experiments {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardExperimentsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.ListQuery(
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
        tensorboardExperimentId: String? = nil,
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
        try await self.contract.projects.locations.tensorboards.experiments.create(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.CreateQuery(tensorboardExperimentId: tensorboardExperimentId, fields: fields),
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Create(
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
}
