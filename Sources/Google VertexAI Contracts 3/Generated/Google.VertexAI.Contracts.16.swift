import Coder_Macros
public import Form
public import Form_Macros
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

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revisions: Revisions.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                locationId: String,
                memoryBankId: String,
                memoryId: String,
                revisionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision
            func list(
                projectId: String,
                locationId: String,
                memoryBankId: String,
                memoryId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListMemoryRevisionsResponse
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        HTTP.Segment.Value<String>(after: "locations")
        HTTP.Segment.Value<String>(after: "memoryBanks")
        HTTP.Segment.Value<String>(after: "memories")
        HTTP.Segment.Value<String>(after: "revisions")
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "memoryBanks"
        \.memoryBankId
        "memories"
        \.memoryId
        "revisions"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
