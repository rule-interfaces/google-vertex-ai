public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct Sessions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public var sessions: Google.VertexAI.Path.Project.Location.ReasoningEngine.Sessions {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Sessions {
    public func list(
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSessionsResponse {
        try await self.contract.projects.locations.reasoningEngines.sessions.list(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.ListQuery(filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        sessionId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        sessionState: [String: JSON]? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        userId: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sessions.create(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CreateQuery(sessionId: sessionId, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Create(
                createTime: createTime,
                displayName: displayName,
                expireTime: expireTime,
                labels: labels,
                name: name,
                sessionState: sessionState,
                ttl: ttl,
                updateTime: updateTime,
                userId: userId
            )
        )
    }
}
