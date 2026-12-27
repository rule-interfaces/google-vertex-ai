public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureGroups: FeatureGroups.Interface, Sendable {
        public protocol Interface {
            var features: GoogleVertexAIContracts7.FeatureGroups.Features { get }
            var operations: GoogleVertexAIContracts7.FeatureGroups.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.FeatureGroups: HTTP.Interface {}
