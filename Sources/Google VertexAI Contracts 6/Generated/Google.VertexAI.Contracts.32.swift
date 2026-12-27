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

extension GoogleVertexAIContracts6.DeploymentResourcePools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(deploymentResourcePoolId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                deploymentResourcePoolId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(deploymentResourcePoolId: String, operationId: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(deploymentResourcePoolId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func list(
                deploymentResourcePoolId: String,
                _ query: GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/deploymentResourcePools"
        \.deploymentResourcePoolId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/deploymentResourcePools"
        \.deploymentResourcePoolId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/deploymentResourcePools"
        \.deploymentResourcePoolId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/deploymentResourcePools"
        \.deploymentResourcePoolId
        "operations"
        HTTP.Query.form(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/deploymentResourcePools"
        \.deploymentResourcePoolId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request {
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

extension GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.timeout = timeout
        }
    }
}
