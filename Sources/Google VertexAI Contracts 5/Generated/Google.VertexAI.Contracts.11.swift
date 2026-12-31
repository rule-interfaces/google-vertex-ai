public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SandboxEnvironments: SandboxEnvironments.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations { get }
            func authorizeAccess(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.AuthorizeAccessQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> JSON
            func execute(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ExecuteQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Execute
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteSandboxEnvironmentResponse
            func pause(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.PauseQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func resume(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ResumeQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func snapshot(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.SnapshotQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentsResponse
            func create(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment
            func delete(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                sandboxEnvironmentId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.AuthorizeAccess: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Segment.Value<String>(ending: ":authorizeAccess")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.AuthorizeAccessQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        \.sandboxEnvironmentId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        \.sandboxEnvironmentId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Execute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Segment.Value<String>(ending: ":execute")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ExecuteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Execute.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Segment.Value<String>(ending: ":pause")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.PauseQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Segment.Value<String>(ending: ":resume")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ResumeQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Snapshot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironments"
        HTTP.Segment.Value<String>(ending: ":snapshot")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.SnapshotQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AuthorizeAccessQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("connectionInfo")
        public var connectionInfo: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestSandboxEnvironmentSnapshot")
        public var latestSandboxEnvironmentSnapshot: String?
        public var name: String?
        public var owner: String?
        @Named("sandboxEnvironmentSnapshot")
        public var sandboxEnvironmentSnapshot: String?
        @Named("sandboxEnvironmentTemplate")
        public var sandboxEnvironmentTemplate: String?
        public var spec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec?
        public var state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.State?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            connectionInfo: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            latestSandboxEnvironmentSnapshot: String? = nil,
            name: String? = nil,
            owner: String? = nil,
            sandboxEnvironmentSnapshot: String? = nil,
            sandboxEnvironmentTemplate: String? = nil,
            spec: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec? = nil,
            state: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.State? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.connectionInfo = connectionInfo
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.latestSandboxEnvironmentSnapshot = latestSandboxEnvironmentSnapshot
            self.name = name
            self.owner = owner
            self.sandboxEnvironmentSnapshot = sandboxEnvironmentSnapshot
            self.sandboxEnvironmentTemplate = sandboxEnvironmentTemplate
            self.spec = spec
            self.state = state
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExecuteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Execute: Hashable, Sendable, JSON.Coded {
        public var inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]

        public init(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) {
            self.inputs = inputs
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PauseQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResumeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SnapshotQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var owner: String?
        @Named("parentSnapshot")
        public var parentSnapshot: String?
        @Named("postSnapshotAction")
        public var postSnapshotAction: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction?
        @Named("sizeBytes")
        public var sizeBytes: Coder::Coder.Text<Int64>?
        @Named("sourceSandboxEnvironment")
        public var sourceSandboxEnvironment: String?
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            owner: String? = nil,
            parentSnapshot: String? = nil,
            postSnapshotAction: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction? = nil,
            sizeBytes: Coder::Coder.Text<Int64>? = nil,
            sourceSandboxEnvironment: String? = nil,
            ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.expireTime = expireTime
            self.name = name
            self.owner = owner
            self.parentSnapshot = parentSnapshot
            self.postSnapshotAction = postSnapshotAction
            self.sizeBytes = sizeBytes
            self.sourceSandboxEnvironment = sourceSandboxEnvironment
            self.ttl = ttl
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STATE_PROVISIONING": .stateProvisioning
            case "STATE_RUNNING": .stateRunning
            case "STATE_DEPROVISIONING": .stateDeprovisioning
            case "STATE_TERMINATED": .stateTerminated
            case "STATE_DELETED": .stateDeleted
            case "STATE_PAUSED": .statePaused
            case "STATE_PAUSING": .statePausing
            case "STATE_RESUMING": .stateResuming
            case "STATE_STOPPING": .stateStopping
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stateProvisioning: "STATE_PROVISIONING"
        case .stateRunning: "STATE_RUNNING"
        case .stateDeprovisioning: "STATE_DEPROVISIONING"
        case .stateTerminated: "STATE_TERMINATED"
        case .stateDeleted: "STATE_DELETED"
        case .statePaused: "STATE_PAUSED"
        case .statePausing: "STATE_PAUSING"
        case .stateResuming: "STATE_RESUMING"
        case .stateStopping: "STATE_STOPPING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stateProvisioning
        case stateRunning
        case stateDeprovisioning
        case stateTerminated
        case stateDeleted
        case statePaused
        case statePausing
        case stateResuming
        case stateStopping
        case other(String)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST_SNAPSHOT_ACTION_UNSPECIFIED": .postSnapshotActionUnspecified
            case "RUNNING": .running
            case "PAUSE": .pause
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .postSnapshotActionUnspecified: "POST_SNAPSHOT_ACTION_UNSPECIFIED"
        case .running: "RUNNING"
        case .pause: "PAUSE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot {
    public enum PostSnapshotAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case postSnapshotActionUnspecified
        case running
        case pause
        case other(String)
    }
}
