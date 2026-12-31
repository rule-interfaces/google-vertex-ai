import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnalyzedSessions: AnalyzedSessions.Interface, Sendable {
        public protocol Interface {
            var analyzedInvocations: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations { get }
            func aggregate(
                projectId: String,
                locationId: String,
                monitoredAgentId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.AggregateQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponse
            func get(
                projectId: String,
                locationId: String,
                monitoredAgentId: String,
                analyzedSessionId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession
            func list(
                projectId: String,
                locationId: String,
                monitoredAgentId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Aggregate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        \.monitoredAgentId
        "analyzedSessions:aggregate"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.AggregateQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Get: HTTP.Operation {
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
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.List: HTTP.Operation {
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
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AggregateQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.View?
        public var fields: String?

        public init(view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.View? = nil, fields: String? = nil) {
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.View?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            view: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.View? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case analyzedSessionViewUnspecified = "ANALYZED_SESSION_VIEW_UNSPECIFIED"
        case analyzedSessionViewBasic = "ANALYZED_SESSION_VIEW_BASIC"
        case analyzedSessionViewFull = "ANALYZED_SESSION_VIEW_FULL"
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case analyzedSessionViewUnspecified = "ANALYZED_SESSION_VIEW_UNSPECIFIED"
        case analyzedSessionViewBasic = "ANALYZED_SESSION_VIEW_BASIC"
        case analyzedSessionViewFull = "ANALYZED_SESSION_VIEW_FULL"
    }
}
