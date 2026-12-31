public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EvaluationItems: EvaluationItems.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationItemsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem
            func get(
                projectId: String,
                locationId: String,
                evaluationItemId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem
            func delete(
                projectId: String,
                locationId: String,
                evaluationItemId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationItems"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationItems"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationItems"
        \.evaluationItemId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationItems"
        \.evaluationItemId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluationItemType")
        public var evaluationItemType: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType?
        @Named("evaluationRequest")
        public var evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest?
        @Named("evaluationResponse")
        public var evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult?
        @Named("gcsUri")
        public var gcsUri: String?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluationItemType: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType? = nil,
            evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest? = nil,
            evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult? = nil,
            gcsUri: String? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.error = error
            self.evaluationItemType = evaluationItemType
            self.evaluationRequest = evaluationRequest
            self.evaluationResponse = evaluationResponse
            self.gcsUri = gcsUri
            self.labels = labels
            self.metadata = metadata
            self.name = name
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVALUATION_ITEM_TYPE_UNSPECIFIED": .evaluationItemTypeUnspecified
            case "REQUEST": .request
            case "RESULT": .result
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evaluationItemTypeUnspecified: "EVALUATION_ITEM_TYPE_UNSPECIFIED"
        case .request: "REQUEST"
        case .result: "RESULT"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create {
    public enum EvaluationItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluationItemTypeUnspecified
        case request
        case result
        case other(String)
    }
}
