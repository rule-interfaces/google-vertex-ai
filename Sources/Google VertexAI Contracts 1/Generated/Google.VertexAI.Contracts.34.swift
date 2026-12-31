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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DatasetVersions: DatasetVersions.Interface, Sendable {
        public protocol Interface {
            func restore(
                projectId: String,
                locationId: String,
                datasetId: String,
                datasetVersionId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.RestoreQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetVersionsResponse
            func create(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                datasetId: String,
                datasetVersionId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion
            func update(
                projectId: String,
                locationId: String,
                datasetId: String,
                datasetVersionId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion
            func delete(
                projectId: String,
                locationId: String,
                datasetId: String,
                datasetVersionId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        \.datasetVersionId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        \.datasetVersionId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        \.datasetVersionId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "datasetVersions"
        HTTP.Segment.Value<String>(ending: ":restore")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.RestoreQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bigQueryDatasetName")
        public var bigQueryDatasetName: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: JSON?
        @Named("modelReference")
        public var modelReference: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigQueryDatasetName: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: JSON? = nil,
            modelReference: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigQueryDatasetName = bigQueryDatasetName
            self.createTime = createTime
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.modelReference = modelReference
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bigQueryDatasetName")
        public var bigQueryDatasetName: String?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var etag: String?
        public var metadata: JSON?
        @Named("modelReference")
        public var modelReference: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigQueryDatasetName: String? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            etag: String? = nil,
            metadata: JSON? = nil,
            modelReference: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigQueryDatasetName = bigQueryDatasetName
            self.createTime = createTime
            self.displayName = displayName
            self.etag = etag
            self.metadata = metadata
            self.modelReference = modelReference
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RestoreQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
