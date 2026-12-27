public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleVertexAIContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureOnlineStores: FeatureOnlineStores.Interface, Sendable {
        public protocol Interface {
            var featureViews: GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews { get }
            var operations: GoogleVertexAIContracts7.FeatureOnlineStores.Operations { get }
        }
    }
}

extension GoogleVertexAIContracts7.FeatureOnlineStores: HTTP.Interface {}
