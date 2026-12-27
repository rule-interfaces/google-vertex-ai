public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Publishers: Publishers.Interface, Sendable {
        public protocol Interface {
            var models: GoogleVertexAIContracts7.Publishers.Models { get }
        }
    }
}

extension GoogleVertexAIContracts7.Publishers: HTTP.Interface {}
