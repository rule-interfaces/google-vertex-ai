public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MetadataStores: MetadataStores.Interface, Sendable {
        public protocol Interface {
            var artifacts: GoogleVertexAIContracts7.MetadataStores.Artifacts { get }
            var contexts: GoogleVertexAIContracts7.MetadataStores.Contexts { get }
            var executions: GoogleVertexAIContracts7.MetadataStores.Executions { get }
            var operations: GoogleVertexAIContracts7.MetadataStores.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.MetadataStores: HTTP.Interface {}
