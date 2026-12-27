public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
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
        requests: [Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest]
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardTimeSeriesResponse {
        try await self.contract.projects.locations.tensorboards.experiments.batchCreate(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreate(requests: requests)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment {
        try await self.contract.projects.locations.tensorboards.experiments.get(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment {
        try await self.contract.projects.locations.tensorboards.experiments.update(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.experiments.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId
        )
    }

    public func write(writeRunDataRequests: [Google.VertexAI.GoogleCloudAiplatformV1WriteTensorboardRunDataRequest]) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.tensorboards.experiments.write(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            experimentId: self.experimentId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Write(writeRunDataRequests: writeRunDataRequests)
        )
    }
}
