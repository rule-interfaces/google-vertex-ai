public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct IndexEndpoint: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexEndpointId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func indexEndpoint(_ indexEndpointId: String) -> Google.VertexAI.Path.Project.Location.IndexEndpoint {
        .init(contract: contract, projectId: projectId, locationId: locationId, indexEndpointId: indexEndpointId)
    }
}

extension Google.VertexAI.Path.Project.Location.IndexEndpoint {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint {
        try await self.contract.projects.locations.indexEndpoints.get(projectId: self.projectId, locationId: self.locationId, indexEndpointId: self.indexEndpointId)
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint {
        try await self.contract.projects.locations.indexEndpoints.update(projectId: self.projectId, locationId: self.locationId, indexEndpointId: self.indexEndpointId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.delete(projectId: self.projectId, locationId: self.locationId, indexEndpointId: self.indexEndpointId)
    }

    public func deployIndex(deployedIndex: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.deployIndex(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndex(deployedIndex: deployedIndex)
        )
    }

    public func findNeighbors(
        deployedIndexId: String? = nil,
        queries: [Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQuery]? = nil,
        returnFullDatapoint: Bool? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponse {
        try await self.contract.projects.locations.indexEndpoints.findNeighbors(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighbors(deployedIndexId: deployedIndexId, queries: queries, returnFullDatapoint: returnFullDatapoint)
        )
    }

    public func mutateDeployedIndex(
        _ query: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndexQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.mutateDeployedIndex(projectId: self.projectId, locationId: self.locationId, indexEndpointId: self.indexEndpointId, query, request)
    }

    public func readIndexDatapoints(deployedIndexId: String? = nil, ids: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadIndexDatapointsResponse {
        try await self.contract.projects.locations.indexEndpoints.readIndexDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapoints(deployedIndexId: deployedIndexId, ids: ids)
        )
    }

    public func undeployIndex(deployedIndexId: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexEndpoints.undeployIndex(
            projectId: self.projectId,
            locationId: self.locationId,
            indexEndpointId: self.indexEndpointId,
            GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndex(deployedIndexId: deployedIndexId)
        )
    }
}
