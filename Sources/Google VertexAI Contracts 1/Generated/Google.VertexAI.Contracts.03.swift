import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RagFiles: RagFiles.Interface, Sendable {
        public protocol Interface {
            var upload: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload { get }
            var operations: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations { get }
            func get(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                ragFileId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RagFile
            func delete(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                ragFileId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func `import`(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ImportQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.Import
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                ragCorporaId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListRagFilesResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles"
        \.ragFileId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles"
        \.ragFileId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Import: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles:import"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ImportQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.Import.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "ragCorpora"
        \.ragCorporaId
        "ragFiles"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("forceDelete")
        public var forceDelete: Bool?
        public var fields: String?

        public init(forceDelete: Bool? = nil, fields: String? = nil) {
            self.forceDelete = forceDelete
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ImportQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Import: Hashable, Sendable, JSON.Coded {
        @Named("importRagFilesConfig")
        public var importRagFilesConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportRagFilesConfig

        public init(importRagFilesConfig: Google.VertexAI.GoogleCloudAiplatformV1ImportRagFilesConfig) {
            self.importRagFilesConfig = importRagFilesConfig
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request {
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
