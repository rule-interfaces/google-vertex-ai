public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations { get }
            var slices: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices { get }
            func get(
                projectId: String,
                locationId: String,
                modelId: String,
                evaluationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation
            func `import`(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ImportQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.Import
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation
            func list(
                projectId: String,
                locationId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        "evaluations"
        \.evaluationId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        "evaluations:import"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ImportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.Import.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "models"
        \.modelId
        "evaluations"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        @Named("modelEvaluation")
        public var modelEvaluation: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation

        public init(modelEvaluation: Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation) {
            self.modelEvaluation = modelEvaluation
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}
