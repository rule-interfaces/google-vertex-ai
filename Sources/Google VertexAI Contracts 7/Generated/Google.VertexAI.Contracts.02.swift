public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.FeatureGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.FeatureGroups.Features.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.FeatureGroups.Features: HTTP.Interface {}
