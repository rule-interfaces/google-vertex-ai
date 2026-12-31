import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalyzedInvocations: AnalyzedInvocations.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                locationId: String,
                monitoredAgentId: String,
                analyzedSessionId: String,
                analyzedInvocationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation
            func list(
                projectId: String,
                locationId: String,
                monitoredAgentId: String,
                analyzedSessionId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedInvocationsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "monitoredAgents")
        HTTP.Segment.Value<String>(after: "analyzedSessions")
        HTTP.Segment.Value<String>(after: "analyzedInvocations")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        \.monitoredAgentId
        "analyzedSessions"
        \.analyzedSessionId
        "analyzedInvocations"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
