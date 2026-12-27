public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.Featurestores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EntityTypes: EntityTypes.Interface, Sendable {
        public protocol Interface {
            var features: GoogleVertexAIContracts7.Featurestores.EntityTypes.Features { get }
            var operations: GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.Featurestores.EntityTypes: HTTP.Interface {}
