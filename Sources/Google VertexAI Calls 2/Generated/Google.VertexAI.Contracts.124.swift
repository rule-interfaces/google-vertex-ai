public import Coder
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct Session: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sessionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func session(_ sessionId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.Session {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, sessionId: sessionId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.Session {
    public func appendEvent(
        actions: Google.VertexAI.GoogleCloudAiplatformV1EventActions? = nil,
        author: String? = nil,
        content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        errorCode: String? = nil,
        errorMessage: String? = nil,
        eventMetadata: Google.VertexAI.GoogleCloudAiplatformV1EventMetadata? = nil,
        invocationId: String? = nil,
        name: String? = nil,
        rawEvent: [String: JSON]? = nil,
        timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.reasoningEngines.sessions.appendEvent(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEvent(
                actions: actions,
                author: author,
                content: content,
                errorCode: errorCode,
                errorMessage: errorMessage,
                eventMetadata: eventMetadata,
                invocationId: invocationId,
                name: name,
                rawEvent: rawEvent,
                timestamp: timestamp
            )
        )
    }

    public func compact(compaction: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfig) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sessions.compact(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Compact(compaction: compaction)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Session {
        try await self.contract.projects.locations.reasoningEngines.sessions.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Session {
        try await self.contract.projects.locations.reasoningEngines.sessions.update(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId,
            query,
            request
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sessions.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sessionId: self.sessionId
        )
    }
}
