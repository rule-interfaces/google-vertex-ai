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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, featurestoreId: String, entityTypeId: String, featureId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func wait(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.WaitQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                operationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(projectId: String, locationId: String, featurestoreId: String, entityTypeId: String, featureId: String, operationId: String) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                featurestoreId: String,
                entityTypeId: String,
                featureId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Segment.Value<String>(after: "operations", ending: ":cancel")
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Segment.Value<String>(after: "operations")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Segment.Value<String>(after: "operations")
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        "operations"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Wait: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "featurestores")
        HTTP.Segment.Value<String>(after: "entityTypes")
        HTTP.Segment.Value<String>(after: "features")
        HTTP.Segment.Value<String>(after: "operations", ending: ":wait")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.WaitQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request {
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

extension GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request {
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
