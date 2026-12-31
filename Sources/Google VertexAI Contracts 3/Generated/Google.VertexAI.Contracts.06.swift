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
    public struct Featurestores: Featurestores.Interface, Sendable {
        public protocol Interface {
            var entityTypes: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes { get }
            var operations: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations { get }
            func batchReadFeatureValues(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValuesQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValues
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func getIamPolicy(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func setIamPolicy(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeaturestoresResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Featurestore
            func update(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func searchFeatures(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SearchFeaturesQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchFeaturesResponse
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.BatchReadFeatureValues: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Segment.Value<String>(ending: ":batchReadFeatureValues")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValuesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValues.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        \.featurestoreId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.SearchFeatures: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores:searchFeatures"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SearchFeaturesQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featurestores"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchReadFeatureValuesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchReadFeatureValues: Hashable, Sendable, JSON.Coded {
        public var destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination
        @Named("entityTypeSpecs")
        public var entityTypeSpecs: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec]
        @Named("bigqueryReadInstances")
        public var bigqueryReadInstances: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource?
        @Named("csvReadInstances")
        public var csvReadInstances: Google.VertexAI.GoogleCloudAiplatformV1CsvSource?
        @Named("passThroughFields")
        public var passThroughFields: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            destination: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination,
            entityTypeSpecs: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec],
            bigqueryReadInstances: Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource? = nil,
            csvReadInstances: Google.VertexAI.GoogleCloudAiplatformV1CsvSource? = nil,
            passThroughFields: [Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.destination = destination
            self.entityTypeSpecs = entityTypeSpecs
            self.bigqueryReadInstances = bigqueryReadInstances
            self.csvReadInstances = csvReadInstances
            self.passThroughFields = passThroughFields
            self.startTime = startTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("featurestoreId")
        public var featurestoreId: String?
        public var fields: String?

        public init(featurestoreId: String? = nil, fields: String? = nil) {
            self.featurestoreId = featurestoreId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("onlineServingConfig")
        public var onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig?
        @Named("onlineStorageTtlDays")
        public var onlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig? = nil,
            onlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.onlineServingConfig = onlineServingConfig
            self.onlineStorageTtlDays = onlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("onlineServingConfig")
        public var onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig?
        @Named("onlineStorageTtlDays")
        public var onlineStorageTtlDays: Int32?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            onlineServingConfig: Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig? = nil,
            onlineStorageTtlDays: Int32? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.onlineServingConfig = onlineServingConfig
            self.onlineStorageTtlDays = onlineStorageTtlDays
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SearchFeaturesQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var query: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, query: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.query = query
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STABLE": .stable
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stable: "STABLE"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "STABLE": .stable
            case "UPDATING": .updating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .stable: "STABLE"
        case .updating: "UPDATING"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}
