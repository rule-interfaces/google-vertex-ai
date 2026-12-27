public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Featurestores: Featurestores.Interface, Sendable {
        public protocol Interface {
            var entityTypes: GoogleVertexAIContracts7.Featurestores.EntityTypes { get }
            var operations: GoogleVertexAIContracts7.Featurestores.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.Featurestores: HTTP.Interface {}
