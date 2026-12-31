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
public import JSON_Macros

extension GoogleVertexAIContracts3.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interactions: Interactions.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1Interaction
            func createStream(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStreamQuery,
                _ request: GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1InteractionStreamingEvent
            func delete(
                projectId: String,
                locationId: String,
                interactionId: String,
                _ query: GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions: HTTP.Interface {}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactions:create"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.CreateStream: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactions:createStream"
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStreamQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "interactions"
        \.interactionId
        HTTP.Query.form(GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions {
    public enum Request {}
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var background: Bool?
        public var interaction: Google.VertexAI.GenaiVertexV1Interaction?
        public var store: Bool?
        public var stream: Bool?

        @inline(never)
        public init(background: Bool? = nil, interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil, store: Bool? = nil, stream: Bool? = nil) {
            self.background = background
            self.interaction = interaction
            self.store = store
            self.stream = stream
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateStreamQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateStream: Hashable, Sendable, JSON.Coded {
        public var background: Bool?
        public var interaction: Google.VertexAI.GenaiVertexV1Interaction?
        public var store: Bool?
        public var stream: Bool?

        @inline(never)
        public init(background: Bool? = nil, interaction: Google.VertexAI.GenaiVertexV1Interaction? = nil, store: Bool? = nil, stream: Bool? = nil) {
            self.background = background
            self.interaction = interaction
            self.store = store
            self.stream = stream
        }
    }
}

extension GoogleVertexAIContracts3.Projects.Locations.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
