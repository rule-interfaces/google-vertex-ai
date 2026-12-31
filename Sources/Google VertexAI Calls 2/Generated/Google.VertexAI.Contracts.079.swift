public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.MonitoredAgent {
    public struct AnalyzedSessions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let monitoredAgentId: String
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent {
    public var analyzedSessions: Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSessions {
        .init(contract: contract, projectId: projectId, locationId: locationId, monitoredAgentId: monitoredAgentId)
    }
}

extension Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSessions {
    public func aggregate(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponse {
        try await self.contract.projects.locations.monitoredAgents.analyzedSessions.aggregate(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.AggregateQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.View? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponse {
        try await self.contract.projects.locations.monitoredAgents.analyzedSessions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            monitoredAgentId: self.monitoredAgentId,
            GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery(
                filter: filter,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                view: view,
                fields: fields
            )
        )
    }
}
