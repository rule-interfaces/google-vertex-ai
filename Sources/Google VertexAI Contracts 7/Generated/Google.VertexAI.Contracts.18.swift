public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IndexEndpoints: IndexEndpoints.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.IndexEndpoints.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.IndexEndpoints: HTTP.Interface {}
