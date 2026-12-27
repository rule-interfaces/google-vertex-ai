public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.Featurestores.EntityTypes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.Featurestores.EntityTypes.Features: HTTP.Interface {}
