public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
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
    public struct EvaluationRuns: EvaluationRuns.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, evaluationRunId: String, _ request: JSON) async throws(Google.VertexAI.Failure)
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationRunsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun
            func get(
                projectId: String,
                locationId: String,
                evaluationRunId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun
            func delete(
                projectId: String,
                locationId: String,
                evaluationRunId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationRuns"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationRuns"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationRuns"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationRuns"
        \.evaluationRunId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationRuns"
        \.evaluationRunId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("completionTime")
        public var completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataSource")
        public var dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluationConfig")
        public var evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig?
        @Named("evaluationResults")
        public var evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults?
        @Named("evaluationSetSnapshot")
        public var evaluationSetSnapshot: String?
        @Named("inferenceConfigs")
        public var inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?
        @Named("serviceAccount")
        public var serviceAccount: String?
        public var state: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State?

        @inline(never)
        public init(
            completionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataSource: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluationConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig? = nil,
            evaluationResults: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults? = nil,
            evaluationSetSnapshot: String? = nil,
            inferenceConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig]? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            serviceAccount: String? = nil,
            state: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State? = nil
        ) {
            self.completionTime = completionTime
            self.createTime = createTime
            self.dataSource = dataSource
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.error = error
            self.evaluationConfig = evaluationConfig
            self.evaluationResults = evaluationResults
            self.evaluationSetSnapshot = evaluationSetSnapshot
            self.inferenceConfigs = inferenceConfigs
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.serviceAccount = serviceAccount
            self.state = state
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "PENDING": .pending
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "INFERENCE": .inference
            case "GENERATING_RUBRICS": .generatingRubrics
            case "GENERATING_LOSS_CLUSTERS": .generatingLossClusters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .pending: "PENDING"
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .inference: "INFERENCE"
        case .generatingRubrics: "GENERATING_RUBRICS"
        case .generatingLossClusters: "GENERATING_LOSS_CLUSTERS"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case pending
        case running
        case succeeded
        case failed
        case cancelled
        case inference
        case generatingRubrics
        case generatingLossClusters
        case other(String)
    }
}
