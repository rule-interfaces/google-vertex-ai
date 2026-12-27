public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Session {
    public struct Events: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sessionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Session {
    public var events: Google.VertexAI.Path.Project.Location.ReasoningEngine.Session.Events {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sessionId: sessionId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Session.Events {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEventsResponse {
        try await self.contract.projects.locations.reasoningEngines.sessions.events.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
