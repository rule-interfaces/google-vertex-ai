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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func wait(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
            func waitOperationId(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitOperationIdQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featureOnlineStoreId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(projectId: String, locationId: String, featureOnlineStoreId: String, operationId: String) async throws(Google.VertexAI.Failure)
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "operations"
        \.operationId
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.WaitOperationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "featureOnlineStores"
        \.featureOnlineStoreId
        "operations"
        HTTP.Segment.Value<String>(ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitOperationIdQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitQuery: Hashable, Sendable, Form.Coded {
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

extension GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WaitOperationIdQuery: Hashable, Sendable, Form.Coded {
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var fields: String?

        public init(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) {
            self.timeout = timeout
            self.fields = fields
        }
    }
}
