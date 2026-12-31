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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureViews: FeatureViews.Interface, Sendable {
        public protocol Interface {
            var featureViewSyncs: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs { get }
            var operations: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations { get }
            func directWrite(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWriteQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWrite
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponse
            func fetchFeatureValues(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValuesQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse
            func generateFetchAccessToken(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GenerateFetchAccessTokenQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateFetchAccessTokenResponse
            func getIamPolicy(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func searchNearestEntities(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntitiesQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntities
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchNearestEntitiesResponse
            func setIamPolicy(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func sync(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SyncQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SyncFeatureViewResponse
            func testIamPermissions(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureViewsResponse
            func create(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureView
            func update(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                featureViewId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        \.featureViewId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        \.featureViewId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        \.featureViewId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.DirectWrite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":directWrite")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWriteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWrite.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FetchFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":fetchFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GenerateFetchAccessToken: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":generateFetchAccessToken")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GenerateFetchAccessTokenQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SearchNearestEntities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":searchNearestEntities")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntitiesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntities.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Sync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":sync")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SyncQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "featureViews"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("featureViewId")
        public var featureViewId: String?
        @Named("runSyncImmediately")
        public var runSyncImmediately: Bool?
        public var fields: String?

        public init(featureViewId: String? = nil, runSyncImmediately: Bool? = nil, fields: String? = nil) {
            self.featureViewId = featureViewId
            self.runSyncImmediately = runSyncImmediately
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bigQuerySource")
        public var bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource?
        @Named("bigtableMetadata")
        public var bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("featureRegistrySource")
        public var featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource?
        @Named("indexConfig")
        public var indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig?
        public var labels: [String: String]?
        public var name: String?
        @Named("optimizedConfig")
        public var optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.ServiceAgentType?
        @Named("syncConfig")
        public var syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vertexRagSource")
        public var vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource?

        public init(
            bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource? = nil,
            bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource? = nil,
            indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.ServiceAgentType? = nil,
            syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource? = nil
        ) {
            self.bigQuerySource = bigQuerySource
            self.bigtableMetadata = bigtableMetadata
            self.createTime = createTime
            self.etag = etag
            self.featureRegistrySource = featureRegistrySource
            self.indexConfig = indexConfig
            self.labels = labels
            self.name = name
            self.optimizedConfig = optimizedConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.syncConfig = syncConfig
            self.updateTime = updateTime
            self.vertexRagSource = vertexRagSource
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bigQuerySource")
        public var bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource?
        @Named("bigtableMetadata")
        public var bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var etag: String?
        @Named("featureRegistrySource")
        public var featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource?
        @Named("indexConfig")
        public var indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig?
        public var labels: [String: String]?
        public var name: String?
        @Named("optimizedConfig")
        public var optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.ServiceAgentType?
        @Named("syncConfig")
        public var syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vertexRagSource")
        public var vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource?

        public init(
            bigQuerySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource? = nil,
            bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            etag: String? = nil,
            featureRegistrySource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource? = nil,
            indexConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimizedConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.ServiceAgentType? = nil,
            syncConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vertexRagSource: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource? = nil
        ) {
            self.bigQuerySource = bigQuerySource
            self.bigtableMetadata = bigtableMetadata
            self.createTime = createTime
            self.etag = etag
            self.featureRegistrySource = featureRegistrySource
            self.indexConfig = indexConfig
            self.labels = labels
            self.name = name
            self.optimizedConfig = optimizedConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.syncConfig = syncConfig
            self.updateTime = updateTime
            self.vertexRagSource = vertexRagSource
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DirectWriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectWrite: Hashable, Sendable, JSON.Coded {
        @Named("dataKeyAndFeatureValues")
        public var dataKeyAndFeatureValues: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues]

        public init(dataKeyAndFeatureValues: [Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues]) {
            self.dataKeyAndFeatureValues = dataKeyAndFeatureValues
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FetchFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchFeatureValues: Hashable, Sendable, JSON.Coded {
        @Named("dataFormat")
        public var dataFormat: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat?
        @Named("dataKey")
        public var dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey?

        public init(
            dataFormat: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat? = nil,
            dataKey: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey? = nil
        ) {
            self.dataFormat = dataFormat
            self.dataKey = dataKey
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateFetchAccessTokenQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchNearestEntitiesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchNearestEntities: Hashable, Sendable, JSON.Coded {
        public var query: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQuery
        @Named("returnFullEntity")
        public var returnFullEntity: Bool?

        public init(query: Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQuery, returnFullEntity: Bool? = nil) {
            self.query = query
            self.returnFullEntity = returnFullEntity
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SyncQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_VIEW": .serviceAgentTypeFeatureView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureView: "SERVICE_AGENT_TYPE_FEATURE_VIEW"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureView
        case other(String)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_VIEW": .serviceAgentTypeFeatureView
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureView: "SERVICE_AGENT_TYPE_FEATURE_VIEW"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureView
        case other(String)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FEATURE_VIEW_DATA_FORMAT_UNSPECIFIED": .featureViewDataFormatUnspecified
            case "KEY_VALUE": .keyValue
            case "PROTO_STRUCT": .protoStruct
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .featureViewDataFormatUnspecified: "FEATURE_VIEW_DATA_FORMAT_UNSPECIFIED"
        case .keyValue: "KEY_VALUE"
        case .protoStruct: "PROTO_STRUCT"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case featureViewDataFormatUnspecified
        case keyValue
        case protoStruct
        case other(String)
    }
}
