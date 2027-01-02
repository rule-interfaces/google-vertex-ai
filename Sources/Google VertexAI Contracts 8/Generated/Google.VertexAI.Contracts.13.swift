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

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReasoningEngines: ReasoningEngines.Interface, Sendable {
        public protocol Interface {
            var memories: GoogleVertexAIContracts8.ReasoningEngines.Memories { get }
            var operations: GoogleVertexAIContracts8.ReasoningEngines.Operations { get }
            var runtimeRevisions: GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions { get }
            var sandboxEnvironmentSnapshots: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots { get }
            var sandboxEnvironmentTemplates: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates { get }
            var sandboxEnvironments: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments { get }
            var sessions: GoogleVertexAIContracts8.ReasoningEngines.Sessions { get }
            func asyncQuery(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery2,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func cancelAsyncQuery(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery2,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
            func executeCode(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCodeQuery,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCode
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse
            func query(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.Query2,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.Query
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse
            func streamQuery(
                reasoningEngineId: String,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.StreamQuery
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
            func list(_ query: GoogleVertexAIContracts8.ReasoningEngines.Request.ListQuery) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse
            func create(
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.CreateQuery,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine
            func update(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines: HTTP.Interface {}

extension GoogleVertexAIContracts8.ReasoningEngines.AsyncQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":asyncQuery")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery2.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.CancelAsyncQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":cancelAsyncQuery")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery2.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reasoningEngines"
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.Create.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.Update.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reasoningEngines"
        \.reasoningEngineId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.ExecuteCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":executeCode")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCodeQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCode.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Query: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":query")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.Request.Query2.self)
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.Query.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.StreamQuery: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        HTTP.Segment.Value<String>(ending: ":streamQuery")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.json(GoogleVertexAIContracts8.ReasoningEngines.Request.StreamQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts8.ReasoningEngines {
    public enum Request {}
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AsyncQuery2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelAsyncQuery2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CancelAsyncQuery: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String

        public init(operationName: String) {
            self.operationName = operationName
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var parent: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, parent: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.parent = parent
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExecuteCodeQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecuteCode: Hashable, Sendable, JSON.Coded {
        public var inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]

        public init(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) {
            self.inputs = inputs
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Query2: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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

extension GoogleVertexAIContracts8.ReasoningEngines.Request {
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
