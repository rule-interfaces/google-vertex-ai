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
public import JSON

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonitoredAgents: MonitoredAgents.Interface, Sendable {
        public protocol Interface {
            var analyzedSessions: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions { get }
            func clearTrainingData(projectId: String, locationId: String, monitoredAgentId: String, _ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func disable(projectId: String, locationId: String, monitoredAgentId: String, _ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func enable(projectId: String, locationId: String, monitoredAgentId: String, _ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(projectId: String, locationId: String, monitoredAgentId: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMonitoredAgentsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.ClearTrainingData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        HTTP.Segment.Value<String>(ending: ":clearTrainingData")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        HTTP.Segment.Value<String>(ending: ":disable")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        HTTP.Segment.Value<String>(ending: ":enable")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        \.monitoredAgentId
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "monitoredAgents"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
