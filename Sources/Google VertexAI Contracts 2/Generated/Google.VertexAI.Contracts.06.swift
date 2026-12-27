public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions { get }
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat: HTTP.Interface {}
