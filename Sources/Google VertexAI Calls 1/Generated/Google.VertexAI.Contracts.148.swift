public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct DeploymentResourcePool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let deploymentResourcePoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func deploymentResourcePool(_ deploymentResourcePoolId: String) -> Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
        .init(contract: contract, projectId: projectId, locationId: locationId, deploymentResourcePoolId: deploymentResourcePoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool {
        try await self.contract.projects.locations.deploymentResourcePools.get(projectId: self.projectId, locationId: self.locationId, deploymentResourcePoolId: self.deploymentResourcePoolId)
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploymentResourcePools.update(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploymentResourcePools.delete(projectId: self.projectId, locationId: self.locationId, deploymentResourcePoolId: self.deploymentResourcePoolId)
    }

    public func queryDeployedModels(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryDeployedModelsResponse {
        try await self.contract.projects.locations.deploymentResourcePools.queryDeployedModels(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.QueryDeployedModelsQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
