public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Tensorboard: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let tensorboardId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func tensorboard(_ tensorboardId: String) -> Google.VertexAI.Path.Project.Location.Tensorboard {
        .init(contract: contract, projectId: projectId, locationId: locationId, tensorboardId: tensorboardId)
    }
}

extension Google.VertexAI.Path.Project.Location.Tensorboard {
    public func batchRead(timeSeries: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchReadTensorboardTimeSeriesDataResponse {
        try await self.contract.projects.locations.tensorboards.batchRead(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.BatchReadQuery(timeSeries: timeSeries)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Tensorboard {
        try await self.contract.projects.locations.tensorboards.get(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId)
    }

    public func update(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.update(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.tensorboards.delete(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId)
    }

    public func readSize() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardSizeResponse {
        try await self.contract.projects.locations.tensorboards.readSize(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId)
    }

    public func readUsage() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponse {
        try await self.contract.projects.locations.tensorboards.readUsage(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId)
    }
}
