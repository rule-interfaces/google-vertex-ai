import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let deploymentResourcePoolId: String
    }
}

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePool {
    public var operations: Google.VertexAI.Path.Project.Location.DeploymentResourcePool.Operations {
        .init(contract: contract, projectId: projectId, locationId: locationId, deploymentResourcePoolId: deploymentResourcePoolId)
    }
}

extension Google.VertexAI.Path.Project.Location.DeploymentResourcePool.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.deploymentResourcePools.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            deploymentResourcePoolId: self.deploymentResourcePoolId,
            GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
