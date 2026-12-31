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

extension GoogleVertexAIContracts6.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tensorboards: Tensorboards.Interface, Sendable {
        public protocol Interface {
            var experiments: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments { get }
            var operations: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations { get }
            func batchRead(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.BatchReadQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchReadTensorboardTimeSeriesDataResponse
            func readSize(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadSizeQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardSizeResponse
            func readUsage(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadUsageQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Tensorboard
            func update(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                tensorboardId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.BatchRead: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        HTTP.Segment.Value<String>(ending: ":batchRead")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.BatchReadQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Update.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        \.tensorboardId
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadSize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        HTTP.Segment.Value<String>(ending: ":readSize")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadSizeQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadUsage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "tensorboards"
        HTTP.Segment.Value<String>(ending: ":readUsage")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ReadUsageQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchReadQuery: Hashable, Sendable, Form.Coded {
        @Named("timeSeries")
        public var timeSeries: [String]?
        public var fields: String?

        public init(timeSeries: [String]? = nil, fields: String? = nil) {
            self.timeSeries = timeSeries
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("blobStoragePathPrefix")
        public var blobStoragePathPrefix: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var labels: [String: String]?
        public var name: String?
        @Named("runCount")
        public var runCount: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            blobStoragePathPrefix: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            isDefault: Bool? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            runCount: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.blobStoragePathPrefix = blobStoragePathPrefix
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.isDefault = isDefault
            self.labels = labels
            self.name = name
            self.runCount = runCount
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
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

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("blobStoragePathPrefix")
        public var blobStoragePathPrefix: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var labels: [String: String]?
        public var name: String?
        @Named("runCount")
        public var runCount: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            blobStoragePathPrefix: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            isDefault: Bool? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            runCount: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.blobStoragePathPrefix = blobStoragePathPrefix
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.isDefault = isDefault
            self.labels = labels
            self.name = name
            self.runCount = runCount
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadSizeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadUsageQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
