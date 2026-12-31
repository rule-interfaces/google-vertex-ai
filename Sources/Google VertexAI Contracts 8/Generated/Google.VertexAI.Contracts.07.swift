public import Coder
public import Form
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
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(reasoningEngineId: String, sandboxEnvironmentTemplateId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                reasoningEngineId: String,
                sandboxEnvironmentTemplateId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                reasoningEngineId: String,
                sandboxEnvironmentTemplateId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(reasoningEngineId: String, sandboxEnvironmentTemplateId: String, operationId: String) async throws(Google.VertexAI.Failure)
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reasoningEngines"
        \.reasoningEngineId
        "sandboxEnvironmentTemplates"
        \.sandboxEnvironmentTemplateId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var fields: String?

        public init(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) {
            self.timeout = timeout
            self.fields = fields
        }
    }
}
