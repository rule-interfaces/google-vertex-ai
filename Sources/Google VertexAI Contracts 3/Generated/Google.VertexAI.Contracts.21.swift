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
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations { get }
            func queryArtifactLineageSubgraph(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                artifactId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.QueryArtifactLineageSubgraphQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph
            func list(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListArtifactsResponse
            func create(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact
            func get(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                artifactId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact
            func update(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                artifactId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Artifact
            func delete(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                artifactId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func purge(
                projectId: String,
                locationId: String,
                metadataStoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.PurgeQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Purge
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        \.artifactId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        \.artifactId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        \.artifactId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Purge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts:purge"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.PurgeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Purge.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.QueryArtifactLineageSubgraph: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "metadataStores"
        \.metadataStoreId
        "artifacts"
        HTTP.Segment.Value<String>(ending: ":queryArtifactLineageSubgraph")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.QueryArtifactLineageSubgraphQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("artifactId")
        public var artifactId: String?
        public var fields: String?

        public init(artifactId: String? = nil, fields: String? = nil) {
            self.artifactId = artifactId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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
        public var state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uri: String?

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
            state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uri: String? = nil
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
            self.uri = uri
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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
        public var state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uri: String?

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
            state: GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uri: String? = nil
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
            self.uri = uri
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PurgeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct QueryArtifactLineageSubgraphQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("maxHops")
        public var maxHops: Int32?
        public var fields: String?

        public init(filter: String? = nil, maxHops: Int32? = nil, fields: String? = nil) {
            self.filter = filter
            self.maxHops = maxHops
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "LIVE": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .live: "LIVE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case live
        case other(String)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "LIVE": .live
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .live: "LIVE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case live
        case other(String)
    }
}
