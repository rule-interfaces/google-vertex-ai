public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts6.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(endpointId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                endpointId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts6.Endpoints.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(endpointId: String, operationId: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(endpointId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func list(
                endpointId: String,
                _ query: GoogleVertexAIContracts6.Endpoints.Operations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts6.Endpoints.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/endpoints"
        \.endpointId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/endpoints"
        \.endpointId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/endpoints"
        \.endpointId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/endpoints"
        \.endpointId
        "operations"
        HTTP.Query.form(GoogleVertexAIContracts6.Endpoints.Operations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/endpoints"
        \.endpointId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts6.Endpoints.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Endpoints.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, returnPartialSuccess: Bool? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.returnPartialSuccess = returnPartialSuccess
        }
    }
}

extension GoogleVertexAIContracts6.Endpoints.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.timeout = timeout
        }
    }
}
