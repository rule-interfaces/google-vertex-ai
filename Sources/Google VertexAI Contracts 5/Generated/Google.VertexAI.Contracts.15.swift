public import Async_Sequence
public import Byte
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
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReasoningEngines: ReasoningEngines.Interface, Sendable {
        public protocol Interface {
            var memories: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories { get }
            var operations: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations { get }
            var runtimeRevisions: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions { get }
            var sandboxEnvironmentSnapshots: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots { get }
            var sandboxEnvironmentTemplates: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates { get }
            var sandboxEnvironments: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments { get }
            var sessions: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions { get }
            func asyncQuery(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery2,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func cancelAsyncQuery(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery2,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
            func executeCode(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCodeQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCode
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse
            func getIamPolicy(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetIamPolicyQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func query(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query2,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse
            func setIamPolicy(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicyQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy
            func streamQuery(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.StreamQuery
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
            func testIamPermissions(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.TestIamPermissionsQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine
            func update(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.AsyncQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":asyncQuery")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery2.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.CancelAsyncQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":cancelAsyncQuery")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery2.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.ExecuteCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":executeCode")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCodeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCode.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetIamPolicyQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":query")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query2.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicy.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.StreamQuery: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":streamQuery")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.StreamQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.TestIamPermissionsQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AsyncQuery2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncQuery: Hashable, Sendable, JSON.Coded {
        @Named("inputGcsUri")
        public var inputGcsUri: String?
        @Named("outputGcsUri")
        public var outputGcsUri: String?

        public init(inputGcsUri: String? = nil, outputGcsUri: String? = nil) {
            self.inputGcsUri = inputGcsUri
            self.outputGcsUri = outputGcsUri
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelAsyncQuery2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelAsyncQuery: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String

        public init(operationName: String) {
            self.operationName = operationName
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("contextSpec")
        public var contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.contextSpec = contextSpec
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.spec = spec
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("contextSpec")
        public var contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        public var labels: [String: String]?
        public var name: String?
        public var spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            labels: [String: String]? = nil,
            name: String? = nil,
            spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.contextSpec = contextSpec
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.labels = labels
            self.name = name
            self.spec = spec
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExecuteCodeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecuteCode: Hashable, Sendable, JSON.Coded {
        public var inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]

        public init(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) {
            self.inputs = inputs
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Query: Hashable, Sendable, JSON.Coded {
        @Named("classMethod")
        public var classMethod: String?
        public var input: [String: JSON]?

        public init(classMethod: String? = nil, input: [String: JSON]? = nil) {
            self.classMethod = classMethod
            self.input = input
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.VertexAI.GoogleIamV1Policy

        public init(policy: Google.VertexAI.GoogleIamV1Policy) {
            self.policy = policy
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamQuery: Hashable, Sendable, JSON.Coded {
        @Named("classMethod")
        public var classMethod: String?
        public var input: [String: JSON]?

        public init(classMethod: String? = nil, input: [String: JSON]? = nil) {
            self.classMethod = classMethod
            self.input = input
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request {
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
