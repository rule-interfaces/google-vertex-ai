import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct AgentAnomalyDetectionScope: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let agentAnomalyDetectionScopeId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func agentAnomalyDetectionScope(_ agentAnomalyDetectionScopeId: String) -> Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScope {
        .init(contract: contract, projectId: projectId, locationId: locationId, agentAnomalyDetectionScopeId: agentAnomalyDetectionScopeId)
    }
}

extension Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScope {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope {
        try await self.contract.projects.locations.agentAnomalyDetectionScopes.get(
            projectId: self.projectId,
            locationId: self.locationId,
            agentAnomalyDetectionScopeId: self.agentAnomalyDetectionScopeId,
            GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.agentAnomalyDetectionScopes.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            agentAnomalyDetectionScopeId: self.agentAnomalyDetectionScopeId,
            GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.DeleteQuery(fields: fields)
        )
    }
}
