public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct OnlineEvaluator: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let onlineEvaluatorId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func onlineEvaluator(_ onlineEvaluatorId: String) -> Google.VertexAI.Path.Project.Location.OnlineEvaluator {
        .init(contract: contract, projectId: projectId, locationId: locationId, onlineEvaluatorId: onlineEvaluatorId)
    }
}

extension Google.VertexAI.Path.Project.Location.OnlineEvaluator {
    public func activate(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.activate(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId, request)
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator {
        try await self.contract.projects.locations.onlineEvaluators.get(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId)
    }

    public func update(
        _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.update(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.delete(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId)
    }

    public func suspend(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.onlineEvaluators.suspend(projectId: self.projectId, locationId: self.locationId, onlineEvaluatorId: self.onlineEvaluatorId, request)
    }
}
