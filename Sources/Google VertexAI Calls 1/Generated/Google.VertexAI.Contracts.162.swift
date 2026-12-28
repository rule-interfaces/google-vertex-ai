public import Byte
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel {
    public struct InvokeStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let endpointId: String
        package let deployedModelId: String
        package let invokeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel {
    public func invoke(_ invokeId: String) -> Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel.InvokeStep {
        .init(contract: contract, projectId: projectId, locationId: locationId, endpointId: endpointId, deployedModelId: deployedModelId, invokeId: invokeId)
    }
}

extension Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel.InvokeStep {
    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Request.CreateQuery,
        _ request: HTTP.Body.Media
    ) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.endpoints.deployedModels.invoke.create(
            projectId: self.projectId,
            locationId: self.locationId,
            endpointId: self.endpointId,
            deployedModelId: self.deployedModelId,
            invokeId: self.invokeId,
            query,
            request
        )
    }
}
