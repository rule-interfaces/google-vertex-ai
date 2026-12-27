public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var evaluations: GoogleVertexAIContracts7.Models.Evaluations { get }
            var operations: GoogleVertexAIContracts7.Models.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.Models: HTTP.Interface {}
