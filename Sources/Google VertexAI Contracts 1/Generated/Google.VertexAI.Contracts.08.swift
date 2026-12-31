public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GoogleVertexAIContracts1.Projects.Locations.Publishers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content { get }
            func list(
                projectId: String,
                locationId: String,
                publisherId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListFilesResponse
            func create(
                projectId: String,
                locationId: String,
                publisherId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.CreateQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile
            func get(
                projectId: String,
                locationId: String,
                publisherId: String,
                fileId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile
            func delete(
                projectId: String,
                locationId: String,
                publisherId: String,
                fileId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DeleteFileResponse
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.CreateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        \.fileId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "files"
        \.fileId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var page: String?
        public var fields: String?

        public init(limit: Int32? = nil, page: String? = nil, fields: String? = nil) {
            self.limit = limit
            self.page = page
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
