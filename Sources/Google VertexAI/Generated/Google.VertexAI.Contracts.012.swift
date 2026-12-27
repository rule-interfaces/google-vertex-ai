public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_6
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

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
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardExperimentsResponse {
        try await self.contract.projects.locations.tensorboards.experiments.list(
            projectId: self.projectId,
            locationId: self.locationId,
            tensorboardId: self.tensorboardId,
            GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, readMask: readMask)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.CreateQuery,
        _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment {
        try await self.contract.projects.locations.tensorboards.experiments.create(projectId: self.projectId, locationId: self.locationId, tensorboardId: self.tensorboardId, query, request)
    }
}
