public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SemanticGovernancePolicies: SemanticGovernancePolicies.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts8.SemanticGovernancePolicies: HTTP.Interface {}
