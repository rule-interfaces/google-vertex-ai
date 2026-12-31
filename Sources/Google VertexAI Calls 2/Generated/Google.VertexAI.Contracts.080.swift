public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MonitoredAgent {
    public struct AnalyzedSession: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let monitoredAgentId: String
        package let analyzedSessionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent {
    public func analyzedSession(_ analyzedSessionId: String) -> Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
        .init(contract: contract, projectId: projectId, locationId: locationId, monitoredAgentId: monitoredAgentId, analyzedSessionId: analyzedSessionId)
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
    public func get(
        view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession {
        try await self.contract.projects.locations.monitoredAgents.analyzedSessions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            analyzedSessionId: self.analyzedSessionId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery(view: view, fields: fields)
        )
    }
}
