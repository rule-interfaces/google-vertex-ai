public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7.FeatureOnlineStores {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureViews: FeatureViews.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews: HTTP.Interface {}
