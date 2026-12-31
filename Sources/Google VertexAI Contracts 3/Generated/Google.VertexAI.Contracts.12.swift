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

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations { get }
            func removeDatapoints(
                projectId: String,
                locationId: String,
                indexId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapointsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapoints
            ) async throws(Google.VertexAI.Failure) -> JSON
            func upsertDatapoints(
                projectId: String,
                locationId: String,
                indexId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapointsQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapoints
            ) async throws(Google.VertexAI.Failure) -> JSON
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListIndexesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                indexId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Index
            func update(
                projectId: String,
                locationId: String,
                indexId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                indexId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        \.indexId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        \.indexId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        \.indexId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.RemoveDatapoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        HTTP.Segment.Value<String>(ending: ":removeDatapoints")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapointsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapoints.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.UpsertDatapoints: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "indexes"
        HTTP.Segment.Value<String>(ending: ":upsertDatapoints")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapointsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapoints.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("indexStats")
        public var indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats?
        @Named("indexUpdateMethod")
        public var indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.IndexUpdateMethod?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats? = nil,
            indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.IndexUpdateMethod? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataSchemaUri: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.indexStats = indexStats
            self.indexUpdateMethod = indexUpdateMethod
            self.labels = labels
            self.metadata = metadata
            self.metadataSchemaUri = metadataSchemaUri
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deployedIndexes")
        public var deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("indexStats")
        public var indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats?
        @Named("indexUpdateMethod")
        public var indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.IndexUpdateMethod?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deployedIndexes: [Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            indexStats: Google.VertexAI.GoogleCloudAiplatformV1IndexStats? = nil,
            indexUpdateMethod: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.IndexUpdateMethod? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataSchemaUri: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.deployedIndexes = deployedIndexes
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.indexStats = indexStats
            self.indexUpdateMethod = indexUpdateMethod
            self.labels = labels
            self.metadata = metadata
            self.metadataSchemaUri = metadataSchemaUri
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemoveDatapointsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveDatapoints: Hashable, Sendable, JSON.Coded {
        @Named("datapointIds")
        public var datapointIds: [String]?

        public init(datapointIds: [String]? = nil) {
            self.datapointIds = datapointIds
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpsertDatapointsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertDatapoints: Hashable, Sendable, JSON.Coded {
        public var datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.datapoints = datapoints
            self.updateMask = updateMask
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.IndexUpdateMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_UPDATE_METHOD_UNSPECIFIED": .indexUpdateMethodUnspecified
            case "BATCH_UPDATE": .batchUpdate
            case "STREAM_UPDATE": .streamUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexUpdateMethodUnspecified: "INDEX_UPDATE_METHOD_UNSPECIFIED"
        case .batchUpdate: "BATCH_UPDATE"
        case .streamUpdate: "STREAM_UPDATE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create {
    public enum IndexUpdateMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexUpdateMethodUnspecified
        case batchUpdate
        case streamUpdate
        case other(String)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.IndexUpdateMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_UPDATE_METHOD_UNSPECIFIED": .indexUpdateMethodUnspecified
            case "BATCH_UPDATE": .batchUpdate
            case "STREAM_UPDATE": .streamUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexUpdateMethodUnspecified: "INDEX_UPDATE_METHOD_UNSPECIFIED"
        case .batchUpdate: "BATCH_UPDATE"
        case .streamUpdate: "STREAM_UPDATE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update {
    public enum IndexUpdateMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexUpdateMethodUnspecified
        case batchUpdate
        case streamUpdate
        case other(String)
    }
}
