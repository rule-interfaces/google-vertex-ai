public import Coder
import Coder_Macros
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

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, notebookRuntimeTemplateId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(projectId: String, locationId: String, notebookRuntimeTemplateId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                notebookRuntimeTemplateId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        "operations"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "notebookRuntimeTemplates"
        \.notebookRuntimeTemplateId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, returnPartialSuccess: Bool? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.returnPartialSuccess = returnPartialSuccess
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request {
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
