public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
    public struct AnalyzedInvocations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let monitoredAgentId: String
        package let analyzedSessionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
    public var analyzedInvocations: Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocations {
        .init(contract: contract, projectId: projectId, locationId: locationId, monitoredAgentId: monitoredAgentId, analyzedSessionId: analyzedSessionId)
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocations {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedInvocationsResponse {
        try await self.contract.projects.locations.monitoredAgents.analyzedSessions.analyzedInvocations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            analyzedSessionId: self.analyzedSessionId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
