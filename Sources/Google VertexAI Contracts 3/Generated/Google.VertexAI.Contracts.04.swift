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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityTypes: EntityTypes.Interface, Sendable {
        public protocol Interface {
            var features: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features { get }
            var operations: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations { get }
            func deleteFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func exportFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func getIamPolicy(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func importFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func readFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponse
            func setIamPolicy(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func streamingReadFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValues
            ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponse]
            func testIamPermissions(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func writeFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValues
            ) async throws(Google.VertexAI.Failure) -> JSON
            func list(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEntityTypesResponse
            func create(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EntityType
            func update(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EntityType
            func delete(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        \.entityTypeId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.DeleteFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":deleteFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ExportFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":exportFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ImportFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":importFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ReadFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":readFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.StreamingReadFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":streamingReadFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.WriteFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        "entityTypes"
        HTTP.Segment.Value<String>(ending: ":writeFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("entityTypeId")
        public var entityTypeId: String?
        public var fields: String?

        public init(entityTypeId: String? = nil, fields: String? = nil) {
            self.entityTypeId = entityTypeId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringConfig")
        public var monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig?
        public var name: String?
        @Named("offlineStorageTtlDays")
        public var offlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig? = nil,
            name: String? = nil,
            offlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.monitoringConfig = monitoringConfig
            self.name = name
            self.offlineStorageTtlDays = offlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        @Named("monitoringConfig")
        public var monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig?
        public var name: String?
        @Named("offlineStorageTtlDays")
        public var offlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            monitoringConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig? = nil,
            name: String? = nil,
            offlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.monitoringConfig = monitoringConfig
            self.name = name
            self.offlineStorageTtlDays = offlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var fields: String?

        public init(force: Bool? = nil, fields: String? = nil) {
            self.force = force
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("selectEntity")
        public var selectEntity: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectEntity?
        @Named("selectTimeRangeAndFeature")
        public var selectTimeRangeAndFeature: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectTimeRangeAndFeature?

        public init(
            selectEntity: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectEntity? = nil,
            selectTimeRangeAndFeature: Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectTimeRangeAndFeature? = nil
        ) {
            self.selectEntity = selectEntity
            self.selectTimeRangeAndFeature = selectTimeRangeAndFeature
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExportFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportFeatureValues: Hashable, Sendable, JSON.Coded {
        public var destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination
        @Named("featureSelector")
        public var featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector
        @Named("fullExport")
        public var fullExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestFullExport?
        public var settings: [Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting]?
        @Named("snapshotExport")
        public var snapshotExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestSnapshotExport?

        public init(
            destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination,
            featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector,
            fullExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestFullExport? = nil,
            settings: [Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting]? = nil,
            snapshotExport: Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestSnapshotExport? = nil
        ) {
            self.destination = destination
            self.featureSelector = featureSelector
            self.fullExport = fullExport
            self.settings = settings
            self.snapshotExport = snapshotExport
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("featureSpecs")
        public var featureSpecs: [Google.VertexAI.GoogleCloudAiplatformV1ImportFeatureValuesRequestFeatureSpec]
        @Named("avroSource")
        public var avroSource: Google.VertexAI.GoogleCloudAiplatformV1AvroSource?
        @Named("bigquerySource")
        public var bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource?
        @Named("csvSource")
        public var csvSource: Google.VertexAI.GoogleCloudAiplatformV1CsvSource?
        @Named("disableIngestionAnalysis")
        public var disableIngestionAnalysis: Bool?
        @Named("disableOnlineServing")
        public var disableOnlineServing: Bool?
        @Named("entityIdField")
        public var entityIdField: String?
        @Named("featureTime")
        public var featureTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("featureTimeField")
        public var featureTimeField: String?
        @Named("workerCount")
        public var workerCount: Int32?

        public init(
            featureSpecs: [Google.VertexAI.GoogleCloudAiplatformV1ImportFeatureValuesRequestFeatureSpec],
            avroSource: Google.VertexAI.GoogleCloudAiplatformV1AvroSource? = nil,
            bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
            csvSource: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil,
            disableIngestionAnalysis: Bool? = nil,
            disableOnlineServing: Bool? = nil,
            entityIdField: String? = nil,
            featureTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            featureTimeField: String? = nil,
            workerCount: Int32? = nil
        ) {
            self.featureSpecs = featureSpecs
            self.avroSource = avroSource
            self.bigquerySource = bigquerySource
            self.csvSource = csvSource
            self.disableIngestionAnalysis = disableIngestionAnalysis
            self.disableOnlineServing = disableOnlineServing
            self.entityIdField = entityIdField
            self.featureTime = featureTime
            self.featureTimeField = featureTimeField
            self.workerCount = workerCount
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReadFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReadFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("entityId")
        public var entityId: String
        @Named("featureSelector")
        public var featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector

        public init(entityId: String, featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector) {
            self.entityId = entityId
            self.featureSelector = featureSelector
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StreamingReadFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamingReadFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("entityIds")
        public var entityIds: [String]
        @Named("featureSelector")
        public var featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector

        public init(entityIds: [String], featureSelector: Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector) {
            self.entityIds = entityIds
            self.featureSelector = featureSelector
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteFeatureValues: Hashable, Sendable, JSON.Coded {
        public var payloads: [Google.VertexAI.GoogleCloudAiplatformV1WriteFeatureValuesPayload]

        public init(payloads: [Google.VertexAI.GoogleCloudAiplatformV1WriteFeatureValuesPayload]) {
            self.payloads = payloads
        }
    }
}
