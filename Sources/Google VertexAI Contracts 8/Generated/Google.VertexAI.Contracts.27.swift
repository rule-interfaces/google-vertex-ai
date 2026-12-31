public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Studies: Studies.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.Studies.Operations { get }
            var trials: GoogleVertexAIContracts8.Studies.Trials { get }
        }
    }
}

extension GoogleVertexAIContracts8.Studies: HTTP.Interface {}
