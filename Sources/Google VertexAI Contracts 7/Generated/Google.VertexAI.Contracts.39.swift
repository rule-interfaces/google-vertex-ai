public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.Models.Evaluations.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.Models.Evaluations: HTTP.Interface {}
