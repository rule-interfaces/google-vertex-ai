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

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureOnlineStores: FeatureOnlineStores.Interface, Sendable {
        public protocol Interface {
            var featureViews: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews { get }
            var operations: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations { get }
            func getIamPolicy(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func setIamPolicy(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureOnlineStoresResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore
            func update(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("featureOnlineStoreId")
        public var featureOnlineStoreId: String?
        public var fields: String?

        public init(featureOnlineStoreId: String? = nil, fields: String? = nil) {
            self.featureOnlineStoreId = featureOnlineStoreId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedServingEndpoint")
        public var dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var optimized: JSON?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimized: JSON? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigtable = bigtable
            self.createTime = createTime
            self.dedicatedServingEndpoint = dedicatedServingEndpoint
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.optimized = optimized
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedServingEndpoint")
        public var dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var optimized: JSON?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        public var state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.State?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigtable: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedServingEndpoint: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            optimized: JSON? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            state: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.State? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigtable = bigtable
            self.createTime = createTime
            self.dedicatedServingEndpoint = dedicatedServingEndpoint
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.optimized = optimized
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.state = state
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.State {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.State {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case stable
        case updating
        case other(String)
    }
}
