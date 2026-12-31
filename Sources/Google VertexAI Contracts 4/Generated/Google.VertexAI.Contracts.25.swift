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

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersistentResources: PersistentResources.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations { get }
            func reboot(
                projectId: String,
                locationId: String,
                persistentResourceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.RebootQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListPersistentResourcesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                persistentResourceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PersistentResource
            func update(
                projectId: String,
                locationId: String,
                persistentResourceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                persistentResourceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        \.persistentResourceId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        \.persistentResourceId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        \.persistentResourceId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Reboot: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "persistentResources"
        HTTP.Segment.Value<String>(ending: ":reboot")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.RebootQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("persistentResourceId")
        public var persistentResourceId: String?
        public var fields: String?

        public init(persistentResourceId: String? = nil, fields: String? = nil) {
            self.persistentResourceId = persistentResourceId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        @Named("resourcePools")
        public var resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]?
        @Named("resourceRuntime")
        public var resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime?
        @Named("resourceRuntimeSpec")
        public var resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]? = nil,
            resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime? = nil,
            resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.labels = labels
            self.name = name
            self.network = network
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.resourcePools = resourcePools
            self.resourceRuntime = resourceRuntime
            self.resourceRuntimeSpec = resourceRuntimeSpec
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.startTime = startTime
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var labels: [String: String]?
        public var name: String?
        public var network: String?
        @Named("pscInterfaceConfig")
        public var pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig?
        @Named("reservedIpRanges")
        public var reservedIpRanges: [String]?
        @Named("resourcePools")
        public var resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]?
        @Named("resourceRuntime")
        public var resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime?
        @Named("resourceRuntimeSpec")
        public var resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            network: String? = nil,
            pscInterfaceConfig: Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig? = nil,
            reservedIpRanges: [String]? = nil,
            resourcePools: [Google.VertexAI.GoogleCloudAiplatformV1ResourcePool]? = nil,
            resourceRuntime: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime? = nil,
            resourceRuntimeSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.labels = labels
            self.name = name
            self.network = network
            self.pscInterfaceConfig = pscInterfaceConfig
            self.reservedIpRanges = reservedIpRanges
            self.resourcePools = resourcePools
            self.resourceRuntime = resourceRuntime
            self.resourceRuntimeSpec = resourceRuntimeSpec
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.startTime = startTime
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RebootQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PROVISIONING": .provisioning
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "ERROR": .error
            case "REBOOTING": .rebooting
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .error: "ERROR"
        case .rebooting: "REBOOTING"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case provisioning
        case running
        case stopping
        case error
        case rebooting
        case updating
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PROVISIONING": .provisioning
            case "RUNNING": .running
            case "STOPPING": .stopping
            case "ERROR": .error
            case "REBOOTING": .rebooting
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .provisioning: "PROVISIONING"
        case .running: "RUNNING"
        case .stopping: "STOPPING"
        case .error: "ERROR"
        case .rebooting: "REBOOTING"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case provisioning
        case running
        case stopping
        case error
        case rebooting
        case updating
        case other(String)
    }
}
