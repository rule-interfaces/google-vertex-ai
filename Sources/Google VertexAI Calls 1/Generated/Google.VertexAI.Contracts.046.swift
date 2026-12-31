import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct DeploymentResourcePools: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var deploymentResourcePools: Google.VertexAI.Path.Project.Location.DeploymentResourcePools { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePools {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDeploymentResourcePoolsResponse {
        try await self.contract.projects.locations.deploymentResourcePools.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        deploymentResourcePool: Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool,
        deploymentResourcePoolId: String,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploymentResourcePools.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Create(deploymentResourcePool: deploymentResourcePool, deploymentResourcePoolId: deploymentResourcePoolId)
        )
    }
}
