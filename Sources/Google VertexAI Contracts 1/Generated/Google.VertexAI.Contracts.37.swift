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

extension GoogleVertexAIContracts1.Projects.Locations.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SavedQueries: SavedQueries.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations { get }
            func delete(
                projectId: String,
                locationId: String,
                datasetId: String,
                savedQueryId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                datasetId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSavedQueriesResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "savedQueries"
        \.savedQueryId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "datasets"
        \.datasetId
        "savedQueries"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request {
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
