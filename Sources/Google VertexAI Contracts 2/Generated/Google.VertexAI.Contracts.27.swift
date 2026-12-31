public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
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
    public struct FeatureGroups: FeatureGroups.Interface, Sendable {
        public protocol Interface {
            var features: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features { get }
            var operations: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations { get }
            func getIamPolicy(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func setIamPolicy(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func testIamPermissions(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFeatureGroupsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup
            func update(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                featureGroupId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        \.featureGroupId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        \.featureGroupId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        \.featureGroupId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureGroups"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("featureGroupId")
        public var featureGroupId: String?
        public var fields: String?

        public init(featureGroupId: String? = nil, fields: String? = nil) {
            self.featureGroupId = featureGroupId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bigQuery")
        public var bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.ServiceAgentType?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.ServiceAgentType? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigQuery = bigQuery
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.name = name
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("bigQuery")
        public var bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        @Named("serviceAgentType")
        public var serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.ServiceAgentType?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bigQuery: Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            serviceAccountEmail: String? = nil,
            serviceAgentType: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.ServiceAgentType? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bigQuery = bigQuery
            self.createTime = createTime
            self.description = description
            self.etag = etag
            self.labels = labels
            self.name = name
            self.serviceAccountEmail = serviceAccountEmail
            self.serviceAgentType = serviceAgentType
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_GROUP": .serviceAgentTypeFeatureGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureGroup: "SERVICE_AGENT_TYPE_FEATURE_GROUP"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureGroup
        case other(String)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.ServiceAgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_AGENT_TYPE_UNSPECIFIED": .serviceAgentTypeUnspecified
            case "SERVICE_AGENT_TYPE_PROJECT": .serviceAgentTypeProject
            case "SERVICE_AGENT_TYPE_FEATURE_GROUP": .serviceAgentTypeFeatureGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceAgentTypeUnspecified: "SERVICE_AGENT_TYPE_UNSPECIFIED"
        case .serviceAgentTypeProject: "SERVICE_AGENT_TYPE_PROJECT"
        case .serviceAgentTypeFeatureGroup: "SERVICE_AGENT_TYPE_FEATURE_GROUP"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update {
    public enum ServiceAgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceAgentTypeUnspecified
        case serviceAgentTypeProject
        case serviceAgentTypeFeatureGroup
        case other(String)
    }
}
