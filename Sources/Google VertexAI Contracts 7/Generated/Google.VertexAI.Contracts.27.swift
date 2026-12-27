public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.MetadataStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Artifacts: Artifacts.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MetadataStores.Artifacts: HTTP.Interface {}
