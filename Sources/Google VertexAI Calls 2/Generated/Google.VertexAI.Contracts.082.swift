public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
    public struct AnalyzedInvocation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let monitoredAgentId: String
        package let analyzedSessionId: String
        package let analyzedInvocationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession {
    public func analyzedInvocation(_ analyzedInvocationId: String) -> Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocation {
        .init(contract: contract, projectId: projectId, locationId: locationId, monitoredAgentId: monitoredAgentId, analyzedSessionId: analyzedSessionId, analyzedInvocationId: analyzedInvocationId)
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocation {
    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation {
        try await self.contract.projects.locations.monitoredAgents.analyzedSessions.analyzedInvocations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            analyzedSessionId: self.analyzedSessionId,
            analyzedInvocationId: self.analyzedInvocationId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.GetQuery(fields: fields)
        )
    }
}
