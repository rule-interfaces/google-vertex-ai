public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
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
    public struct EvaluationMetrics: EvaluationMetrics.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationMetricsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric
            func get(
                projectId: String,
                locationId: String,
                evaluationMetricId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric
            func delete(
                projectId: String,
                locationId: String,
                evaluationMetricId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationMetrics"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationMetrics"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationMetrics"
        \.evaluationMetricId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationMetrics"
        \.evaluationMetricId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("evaluationMetricId")
        public var evaluationMetricId: String?
        public var fields: String?

        public init(evaluationMetricId: String? = nil, fields: String? = nil) {
            self.evaluationMetricId = evaluationMetricId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("gcsUri")
        public var gcsUri: String?
        public var labels: [String: String]?
        public var metric: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            gcsUri: String? = nil,
            labels: [String: String]? = nil,
            metric: Google.VertexAI.Indirect<Google.VertexAI.GoogleCloudAiplatformV1Metric>? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.gcsUri = gcsUri
            self.labels = labels
            self.metric = metric
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
