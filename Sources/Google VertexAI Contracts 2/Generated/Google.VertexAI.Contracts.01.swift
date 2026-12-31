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

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decisions: Decisions.Interface, Sendable {
        public protocol Interface {
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1CreateDecisionResponse
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Decisions: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Decisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "decisions:create"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Decisions {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.Decisions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Decisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var input: [Google.VertexAI.GenaiVertexV1Content]
        public var model: String
        public var questions: [String: Google.VertexAI.GenaiVertexV1CreateDecisionRequestQuestion]

        public init(input: [Google.VertexAI.GenaiVertexV1Content], model: String, questions: [String: Google.VertexAI.GenaiVertexV1CreateDecisionRequestQuestion]) {
            self.input = input
            self.model = model
            self.questions = questions
        }
    }
}
