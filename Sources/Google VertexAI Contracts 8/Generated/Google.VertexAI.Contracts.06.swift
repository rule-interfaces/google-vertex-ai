import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts8.ReasoningEngines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SandboxEnvironmentSnapshots: SandboxEnvironmentSnapshots.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations { get }
            func get(
                reasoningEngineId: String,
                sandboxEnvironmentSnapshotId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot
            func delete(
                reasoningEngineId: String,
                sandboxEnvironmentSnapshotId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                reasoningEngineId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentSnapshotsResponse
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots: HTTP.Interface {}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentSnapshots"
        \.sandboxEnvironmentSnapshotId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentSnapshots"
        \.sandboxEnvironmentSnapshotId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentSnapshots"
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots {
    public enum Request {}
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request {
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
