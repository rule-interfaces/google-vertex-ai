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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var annotationSpecs: GoogleVertexAIContracts6.Datasets.AnnotationSpecs { get }
            var dataItems: GoogleVertexAIContracts6.Datasets.DataItems { get }
            var datasetVersions: GoogleVertexAIContracts6.Datasets.DatasetVersions { get }
            var operations: GoogleVertexAIContracts6.Datasets.Operations { get }
            var savedQueries: GoogleVertexAIContracts6.Datasets.SavedQueries { get }
            func list(_ query: GoogleVertexAIContracts6.Datasets.Request.ListQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetsResponse
            func create(
                _ query: GoogleVertexAIContracts6.Datasets.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Datasets.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(datasetId: String, _ query: GoogleVertexAIContracts6.Datasets.Request.GetQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset
            func update(
                datasetId: String,
                _ query: GoogleVertexAIContracts6.Datasets.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts6.Datasets.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset
            func delete(datasetId: String, _ query: GoogleVertexAIContracts6.Datasets.Request.DeleteQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts6.Datasets: HTTP.Interface {}

extension GoogleVertexAIContracts6.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/datasets"
        HTTP.Query.form(GoogleVertexAIContracts6.Datasets.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/datasets"
        HTTP.Query.form(GoogleVertexAIContracts6.Datasets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Datasets.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts6.Datasets.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Datasets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts6.Datasets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Datasets.Request.Update.self)
    }
}

extension GoogleVertexAIContracts6.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts6.Datasets.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Datasets {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var parent: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            parent: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.parent = parent
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var parent: String?
        public var fields: String?

        public init(parent: String? = nil, fields: String? = nil) {
            self.parent = parent
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataItemCount")
        public var dataItemCount: Coder::Coder.Text<Int64>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataArtifact")
        public var metadataArtifact: String?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        @Named("modelReference")
        public var modelReference: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("savedQueries")
        public var savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataItemCount: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataArtifact: String? = nil,
            metadataSchemaUri: String? = nil,
            modelReference: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataItemCount = dataItemCount
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.metadataArtifact = metadataArtifact
            self.metadataSchemaUri = metadataSchemaUri
            self.modelReference = modelReference
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.savedQueries = savedQueries
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.Request {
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

extension GoogleVertexAIContracts6.Datasets.Request {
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

extension GoogleVertexAIContracts6.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataItemCount")
        public var dataItemCount: Coder::Coder.Text<Int64>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var metadata: JSON?
        @Named("metadataArtifact")
        public var metadataArtifact: String?
        @Named("metadataSchemaUri")
        public var metadataSchemaUri: String?
        @Named("modelReference")
        public var modelReference: String?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("savedQueries")
        public var savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataItemCount: Coder::Coder.Text<Int64>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            metadataArtifact: String? = nil,
            metadataSchemaUri: String? = nil,
            modelReference: String? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataItemCount = dataItemCount
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.metadata = metadata
            self.metadataArtifact = metadataArtifact
            self.metadataSchemaUri = metadataSchemaUri
            self.modelReference = modelReference
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.savedQueries = savedQueries
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts6.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
