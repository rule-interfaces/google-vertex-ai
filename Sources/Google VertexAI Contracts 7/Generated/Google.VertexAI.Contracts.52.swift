public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersistentResources: PersistentResources.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.PersistentResources.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.PersistentResources: HTTP.Interface {}
