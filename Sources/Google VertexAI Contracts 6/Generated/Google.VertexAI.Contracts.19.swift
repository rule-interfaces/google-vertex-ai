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

extension GoogleVertexAIContracts6.DataLabelingJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(dataLabelingJobId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                dataLabelingJobId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                dataLabelingJobId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(dataLabelingJobId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func list(
                dataLabelingJobId: String,
                _ query: GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dataLabelingJobs"
        \.dataLabelingJobId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dataLabelingJobs"
        \.dataLabelingJobId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/dataLabelingJobs"
        \.dataLabelingJobId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dataLabelingJobs"
        \.dataLabelingJobId
        "operations"
        HTTP.Query.form(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/dataLabelingJobs"
        \.dataLabelingJobId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request {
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

extension GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request {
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
