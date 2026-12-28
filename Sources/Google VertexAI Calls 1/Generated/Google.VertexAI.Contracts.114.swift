public import Byte
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import HTTP
public import HTTP_Router

extension Google.VertexAI.Path.Project.Location.Publisher.Model {
    public struct InvokeStep: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let publisherId: String
        package let modelId: String
        package let invokeId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.Model {
    public func invoke(_ invokeId: String) -> Google.VertexAI.Path.Project.Location.Publisher.Model.InvokeStep {
        .init(contract: contract, projectId: projectId, locationId: locationId, publisherId: publisherId, modelId: modelId, invokeId: invokeId)
    }
}

extension Google.VertexAI.Path.Project.Location.Publisher.Model.InvokeStep {
    public func create(_ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Request.CreateQuery, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.publishers.models.invoke.create(
            projectId: self.projectId,
            locationId: self.locationId,
            publisherId: self.publisherId,
            modelId: self.modelId,
            invokeId: self.invokeId,
            query,
            request
        )
    }
}
