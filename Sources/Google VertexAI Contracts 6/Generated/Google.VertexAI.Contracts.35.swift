public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts6.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: GoogleVertexAIContracts6.Endpoints.Chat.Completions { get }
        }
    }
}

extension GoogleVertexAIContracts6.Endpoints.Chat: HTTP.Interface {}
