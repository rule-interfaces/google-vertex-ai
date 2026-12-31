public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            var download: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download { get }
            func get(
                projectId: String,
                locationId: String,
                publisherId: String,
                fileId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Get: HTTP.Operation {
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
        "content"
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
