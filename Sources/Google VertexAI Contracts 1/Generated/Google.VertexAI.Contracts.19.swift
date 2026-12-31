import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentAnomalyDetectionScopes: AgentAnomalyDetectionScopes.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAgentAnomalyDetectionScopesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                agentAnomalyDetectionScopeId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope
            func delete(
                projectId: String,
                locationId: String,
                agentAnomalyDetectionScopeId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agentAnomalyDetectionScopes"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agentAnomalyDetectionScopes"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agentAnomalyDetectionScopes"
        \.agentAnomalyDetectionScopeId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agentAnomalyDetectionScopes"
        \.agentAnomalyDetectionScopeId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("agentAnomalyDetectionScopeId")
        public var agentAnomalyDetectionScopeId: String?
        public var fields: String?

        public init(agentAnomalyDetectionScopeId: String? = nil, fields: String? = nil) {
            self.agentAnomalyDetectionScopeId = agentAnomalyDetectionScopeId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("autoEnroll")
        public var autoEnroll: Bool?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("logBuckets")
        public var logBuckets: [String]?
        public var name: String?
        @Named("observabilityBuckets")
        public var observabilityBuckets: [String]?
        public var state: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.State?

        public init(
            autoEnroll: Bool? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            logBuckets: [String]? = nil,
            name: String? = nil,
            observabilityBuckets: [String]? = nil,
            state: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.State? = nil
        ) {
            self.autoEnroll = autoEnroll
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.logBuckets = logBuckets
            self.name = name
            self.observabilityBuckets = observabilityBuckets
            self.state = state
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "ACTIVE": .active
            case "DELETING": .deleting
            case "FAILED": .failed
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .active: "ACTIVE"
        case .deleting: "DELETING"
        case .failed: "FAILED"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case active
        case deleting
        case failed
        case updating
        case other(String)
    }
}
