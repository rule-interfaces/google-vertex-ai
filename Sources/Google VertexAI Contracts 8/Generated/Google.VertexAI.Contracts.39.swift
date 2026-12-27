public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tensorboards: Tensorboards.Interface, Sendable {
        public protocol Interface {
            var experiments: GoogleVertexAIContracts8.Tensorboards.Experiments { get }
            var operations: GoogleVertexAIContracts8.Tensorboards.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.Tensorboards: HTTP.Interface {}
