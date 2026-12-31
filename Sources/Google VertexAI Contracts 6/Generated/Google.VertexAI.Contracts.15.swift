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
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts6.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voices: Voices.Interface, Sendable {
        public protocol Interface {
            func delete(
                projectId: String,
                locationId: String,
                voiceId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Voices.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
            func get(
                projectId: String,
                locationId: String,
                voiceId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Voices.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Voice
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Voices.Request.CreateQuery,
                _ request: GoogleVertexAIContracts6.Projects.Locations.Voices.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Voice
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts6.Projects.Locations.Voices.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLearningVertexApiInteractionsV1ListVoicesResponse
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices: HTTP.Interface {}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "voices:create"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Voices.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts6.Projects.Locations.Voices.Request.Create.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "voices"
        HTTP.Segment.Value<String>(ending: ":delete")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Voices.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "voices"
        HTTP.Segment.Value<String>(ending: ":get")
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Voices.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "voices:list"
        HTTP.Query.form(GoogleVertexAIContracts6.Projects.Locations.Voices.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices {
    public enum Request {}
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var voice: Google.VertexAI.GenaiVertexV1Voice
        public var store: Bool?

        public init(voice: Google.VertexAI.GenaiVertexV1Voice, store: Bool? = nil) {
            self.voice = voice
            self.store = store
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts6.Projects.Locations.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var accent: [String]?
        public var context: [String]?
        public var gender: [String]?
        @Named("languageCode")
        public var languageCode: [String]?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var persona: [String]?
        public var pitch: [String]?
        @Named("regionCode")
        public var regionCode: [String]?
        public var search: String?
        public var type: [String]?
        public var fields: String?

        public init(
            accent: [String]? = nil,
            context: [String]? = nil,
            gender: [String]? = nil,
            languageCode: [String]? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            persona: [String]? = nil,
            pitch: [String]? = nil,
            regionCode: [String]? = nil,
            search: String? = nil,
            type: [String]? = nil,
            fields: String? = nil
        ) {
            self.accent = accent
            self.context = context
            self.gender = gender
            self.languageCode = languageCode
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.persona = persona
            self.pitch = pitch
            self.regionCode = regionCode
            self.search = search
            self.type = type
            self.fields = fields
        }
    }
}
