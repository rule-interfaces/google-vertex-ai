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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations { get }
            func addExecutionEvents(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                executionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEventsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEvents
            ) async throws(Google.VertexAI.Failure) -> JSON
            func queryExecutionInputsAndOutputs(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                executionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.QueryExecutionInputsAndOutputsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph
            func list(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListExecutionsResponse
            func create(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution
            func get(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                executionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution
            func update(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                executionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Execution
            func delete(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                executionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func purge(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.PurgeQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Purge
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.AddExecutionEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        HTTP.Segment.Value<String>(ending: ":addExecutionEvents")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEventsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEvents.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        \.executionId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        \.executionId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        \.executionId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Purge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions:purge"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.PurgeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Purge.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.QueryExecutionInputsAndOutputs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "executions"
        HTTP.Segment.Value<String>(ending: ":queryExecutionInputsAndOutputs")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.QueryExecutionInputsAndOutputsQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddExecutionEventsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddExecutionEvents: Hashable, Sendable, JSON.Coded {
        public var events: [Google.VertexAI.GoogleCloudAiplatformV1Event]?

        public init(events: [Google.VertexAI.GoogleCloudAiplatformV1Event]? = nil) {
            self.events = events
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("executionId")
        public var executionId: String?
        public var fields: String?

        public init(executionId: String? = nil, fields: String? = nil) {
            self.executionId = executionId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        public var state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("allowMissing")
        public var allowMissing: Bool?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(allowMissing: Bool? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.allowMissing = allowMissing
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: [String: JSON]?
        public var name: String?
        @Named("schemaTitle")
        public var schemaTitle: String?
        @Named("schemaVersion")
        public var schemaVersion: String?
        public var state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: [String: JSON]? = nil,
            name: String? = nil,
            schemaTitle: String? = nil,
            schemaVersion: String? = nil,
            state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.schemaTitle = schemaTitle
            self.schemaVersion = schemaVersion
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?
        public var fields: String?

        public init(etag: String? = nil, fields: String? = nil) {
            self.etag = etag
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PurgeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Purge: Hashable, Sendable, JSON.Coded {
        public var filter: String
        public var force: Bool?

        public init(filter: String, force: Bool? = nil) {
            self.filter = filter
            self.force = force
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryExecutionInputsAndOutputsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "NEW": .new
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            case "CACHED": .cached
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .new: "NEW"
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .cached: "CACHED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case new
        case running
        case complete
        case failed
        case cached
        case cancelled
        case other(String)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "NEW": .new
            case "RUNNING": .running
            case "COMPLETE": .complete
            case "FAILED": .failed
            case "CACHED": .cached
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .new: "NEW"
        case .running: "RUNNING"
        case .complete: "COMPLETE"
        case .failed: "FAILED"
        case .cached: "CACHED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case new
        case running
        case complete
        case failed
        case cached
        case cancelled
        case other(String)
    }
}
