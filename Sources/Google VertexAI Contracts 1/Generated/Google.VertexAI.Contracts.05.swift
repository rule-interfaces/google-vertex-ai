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

extension GoogleVertexAIContracts1.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagCorpora: RagCorpora.Interface, Sendable {
        public protocol Interface {
            var ragFiles: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles { get }
            var operations: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListRagCorporaResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.CreateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagCorpus
            func update(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Create.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Update.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("corpusStatus")
        public var corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vectorDbConfig")
        public var vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig?
        @Named("vertexAiSearchConfig")
        public var vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig?

        public init(
            corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig? = nil,
            vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig? = nil
        ) {
            self.corpusStatus = corpusStatus
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
            self.vectorDbConfig = vectorDbConfig
            self.vertexAiSearchConfig = vertexAiSearchConfig
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("corpusStatus")
        public var corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var name: String?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("vectorDbConfig")
        public var vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig?
        @Named("vertexAiSearchConfig")
        public var vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig?

        public init(
            corpusStatus: Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            name: String? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            vectorDbConfig: Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig? = nil,
            vertexAiSearchConfig: Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig? = nil
        ) {
            self.corpusStatus = corpusStatus
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.name = name
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.updateTime = updateTime
            self.vectorDbConfig = vectorDbConfig
            self.vertexAiSearchConfig = vertexAiSearchConfig
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var fields: String?

        public init(force: Bool? = nil, fields: String? = nil) {
            self.force = force
            self.fields = fields
        }
    }
}
