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

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var annotationSpecs: GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs { get }
            var dataItems: GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems { get }
            var datasetVersions: GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions { get }
            var operations: GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations { get }
            var savedQueries: GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries { get }
            func export(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ExportQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Export
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func getIamPolicy(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func `import`(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ImportQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Import
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func searchDataItems(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SearchDataItemsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchDataItemsResponse
            func setIamPolicy(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDatasetsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset
            func update(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset
            func delete(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Export: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":export")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ExportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Export.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":import")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ImportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Import.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SearchDataItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":searchDataItems")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SearchDataItemsQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Export: Hashable, Sendable, JSON.Coded {
        @Named("exportConfig")
        public var exportConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig

        public init(exportConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig) {
            self.exportConfig = exportConfig
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("options.requestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        @Named("importConfigs")
        public var importConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ImportDataConfig]

        public init(importConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ImportDataConfig]) {
            self.importConfigs = importConfigs
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchDataItemsQuery: Hashable, Sendable, Form.Coded {
        @Named("annotationFilters")
        public var annotationFilters: [String]?
        @Named("annotationsFilter")
        public var annotationsFilter: String?
        @Named("annotationsLimit")
        public var annotationsLimit: Int32?
        @Named("dataItemFilter")
        public var dataItemFilter: String?
        @Named("dataLabelingJob")
        public var dataLabelingJob: String?
        @Named("fieldMask")
        public var fieldMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        @Named("orderBy")
        public var orderBy: String?
        @Named("orderByAnnotation.orderBy")
        public var orderByAnnotationOrderBy: String?
        @Named("orderByAnnotation.savedQuery")
        public var orderByAnnotationSavedQuery: String?
        @Named("orderByDataItem")
        public var orderByDataItem: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("savedQuery")
        public var savedQuery: String?
        public var fields: String?

        public init(
            annotationFilters: [String]? = nil,
            annotationsFilter: String? = nil,
            annotationsLimit: Int32? = nil,
            dataItemFilter: String? = nil,
            dataLabelingJob: String? = nil,
            fieldMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            orderBy: String? = nil,
            orderByAnnotationOrderBy: String? = nil,
            orderByAnnotationSavedQuery: String? = nil,
            orderByDataItem: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            savedQuery: String? = nil,
            fields: String? = nil
        ) {
            self.annotationFilters = annotationFilters
            self.annotationsFilter = annotationsFilter
            self.annotationsLimit = annotationsLimit
            self.dataItemFilter = dataItemFilter
            self.dataLabelingJob = dataLabelingJob
            self.fieldMask = fieldMask
            self.orderBy = orderBy
            self.orderByAnnotationOrderBy = orderByAnnotationOrderBy
            self.orderByAnnotationSavedQuery = orderByAnnotationSavedQuery
            self.orderByDataItem = orderByDataItem
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.savedQuery = savedQuery
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var permissions: [String]?
        public var fields: String?

        public init(permissions: [String]? = nil, fields: String? = nil) {
            self.permissions = permissions
            self.fields = fields
        }
    }
}
