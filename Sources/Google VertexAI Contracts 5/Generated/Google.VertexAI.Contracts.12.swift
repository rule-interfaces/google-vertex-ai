import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sessionId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEventsResponse
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sessions"
        \.sessionId
        "events"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
