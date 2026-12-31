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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts1.Projects.Locations.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnnotationSpecs: AnnotationSpecs.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations { get }
            func get(
                projectId: String,
                locationId: String,
                datasetId: String,
                annotationSpecId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AnnotationSpec
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "annotationSpecs"
        \.annotationSpecId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.readMask = readMask
            self.fields = fields
        }
    }
}
