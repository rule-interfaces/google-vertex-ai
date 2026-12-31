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
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Annotations: Annotations.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                datasetId: String,
                dataItemId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListAnnotationsResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "dataItems"
        \.dataItemId
        "annotations"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}
