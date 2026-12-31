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
    public struct OnlineEvaluators: OnlineEvaluators.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations { get }
            func activate(
                projectId: String,
                locationId: String,
                onlineEvaluatorId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ActivateQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func suspend(
                projectId: String,
                locationId: String,
                onlineEvaluatorId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.SuspendQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListOnlineEvaluatorsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.CreateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                onlineEvaluatorId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator
            func update(
                projectId: String,
                locationId: String,
                onlineEvaluatorId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                onlineEvaluatorId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Activate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        HTTP.Segment.Value<String>(ending: ":activate")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ActivateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        \.onlineEvaluatorId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        \.onlineEvaluatorId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        \.onlineEvaluatorId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Suspend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "onlineEvaluators"
        HTTP.Segment.Value<String>(ending: ":suspend")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.SuspendQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ActivateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("agentResource")
        public var agentResource: String?
        @Named("cloudObservability")
        public var cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability?
        public var config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("metricSources")
        public var metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]?
        public var name: String?
        public var state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.State?
        @Named("stateDetails")
        public var stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentResource: String? = nil,
            cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability? = nil,
            config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
            name: String? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.State? = nil,
            stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentResource = agentResource
            self.cloudObservability = cloudObservability
            self.config = config
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.metricSources = metricSources
            self.name = name
            self.state = state
            self.stateDetails = stateDetails
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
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

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("agentResource")
        public var agentResource: String?
        @Named("cloudObservability")
        public var cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability?
        public var config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("metricSources")
        public var metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]?
        public var name: String?
        public var state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.State?
        @Named("stateDetails")
        public var stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentResource: String? = nil,
            cloudObservability: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability? = nil,
            config: Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
            name: String? = nil,
            state: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.State? = nil,
            stateDetails: [Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentResource = agentResource
            self.cloudObservability = cloudObservability
            self.config = config
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.metricSources = metricSources
            self.name = name
            self.state = state
            self.stateDetails = stateDetails
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SuspendQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "FAILED": .failed
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .failed: "FAILED"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case suspended
        case failed
        case warning
        case other(String)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "SUSPENDED": .suspended
            case "FAILED": .failed
            case "WARNING": .warning
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .suspended: "SUSPENDED"
        case .failed: "FAILED"
        case .warning: "WARNING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case suspended
        case failed
        case warning
        case other(String)
    }
}
