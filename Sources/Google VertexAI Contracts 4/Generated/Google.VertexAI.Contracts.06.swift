public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slices: Slices.Interface, Sendable {
        public protocol Interface {
            func batchImport(
                projectId: String,
                locationId: String,
                modelId: String,
                evaluationId: String,
                sliceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImportQuery,
                _ request: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImport
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchImportEvaluatedAnnotationsResponse
            func get(
                projectId: String,
                locationId: String,
                modelId: String,
                evaluationId: String,
                sliceId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSlice
            func list(
                projectId: String,
                locationId: String,
                modelId: String,
                evaluationId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationSlicesResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.BatchImport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "models")
        HTTP.Segment.Value<String>(after: "evaluations")
        HTTP.Segment.Value<String>(after: "slices", ending: ":batchImport")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImport.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "models")
        HTTP.Segment.Value<String>(after: "evaluations")
        HTTP.Segment.Value<String>(after: "slices")
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.List: HTTP.Operation {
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
        "slices"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchImportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchImport: Hashable, Sendable, JSON.Coded {
        @Named("evaluatedAnnotations")
        public var evaluatedAnnotations: [Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation]

        public init(evaluatedAnnotations: [Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation]) {
            self.evaluatedAnnotations = evaluatedAnnotations
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request {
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
