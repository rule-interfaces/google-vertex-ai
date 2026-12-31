public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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
    public struct EvaluationSets: EvaluationSets.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationSetsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet
            func get(
                projectId: String,
                locationId: String,
                evaluationSetId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet
            func update(
                projectId: String,
                locationId: String,
                evaluationSetId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet
            func delete(
                projectId: String,
                locationId: String,
                evaluationSetId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func `import`(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ImportQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Import
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets"
        \.evaluationSetId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets"
        \.evaluationSetId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets"
        \.evaluationSetId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "evaluationSets:import"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ImportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Import.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("agentConfigs")
        public var agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("evaluationItems")
        public var evaluationItems: [String]?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            evaluationItems: [String]? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentConfigs = agentConfigs
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.evaluationItems = evaluationItems
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("agentConfigs")
        public var agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        @Named("evaluationItems")
        public var evaluationItems: [String]?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentConfigs: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            evaluationItems: [String]? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentConfigs = agentConfigs
            self.createTime = createTime
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.evaluationItems = evaluationItems
            self.labels = labels
            self.metadata = metadata
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        @Named("evaluationSet")
        public var evaluationSet: Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet
        @Named("agentEngineSource")
        public var agentEngineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestAgentEngineSource?
        @Named("bigquerySource")
        public var bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet?
        @Named("cloudTraceSource")
        public var cloudTraceSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestCloudTraceSource?
        @Named("gcsDestination")
        public var gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestGcsSource?
        @Named("inlineSource")
        public var inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInlineSource?
        @Named("interactionsSource")
        public var interactionsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInteractionsSource?

        public init(
            evaluationSet: Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet,
            agentEngineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestAgentEngineSource? = nil,
            bigquerySource: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet? = nil,
            cloudTraceSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestCloudTraceSource? = nil,
            gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            gcsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestGcsSource? = nil,
            inlineSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInlineSource? = nil,
            interactionsSource: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInteractionsSource? = nil
        ) {
            self.evaluationSet = evaluationSet
            self.agentEngineSource = agentEngineSource
            self.bigquerySource = bigquerySource
            self.cloudTraceSource = cloudTraceSource
            self.gcsDestination = gcsDestination
            self.gcsSource = gcsSource
            self.inlineSource = inlineSource
            self.interactionsSource = interactionsSource
        }
    }
}
