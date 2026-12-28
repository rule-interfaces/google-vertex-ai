public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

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
        requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardRunRequest]
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardRunsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreate(requests: requests)
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardRunsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.runs.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.CreateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun {
        try await self.contract.projects.locations.tensorboards.experiments.runs.create(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            query,
            request
        )
    }
}
