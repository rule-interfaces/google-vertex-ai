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

extension GoogleVertexAIContracts1.Projects.Locations.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interactions: Interactions.Interface, Sendable {
        public protocol Interface {
            func delete(
                projectId: String,
                locationId: String,
                agentId: String,
                interactionId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> JSON
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "agents"
        \.agentId
        "interactions"
        \.interactionId
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
