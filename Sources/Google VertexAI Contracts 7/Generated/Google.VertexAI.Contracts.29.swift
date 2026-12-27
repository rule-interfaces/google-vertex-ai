public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.MetadataStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.MetadataStores.Contexts.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MetadataStores.Contexts: HTTP.Interface {}
