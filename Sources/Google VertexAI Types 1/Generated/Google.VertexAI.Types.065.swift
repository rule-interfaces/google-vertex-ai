import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NetworkSpec: Hashable, Sendable, JSON.Coded {
        @Named("enableInternetAccess")
        public var enableInternetAccess: Bool?
        public var network: String?
        public var subnetwork: String?

        public init(enableInternetAccess: Bool? = nil, network: String? = nil, subnetwork: String? = nil) {
            self.enableInternetAccess = enableInternetAccess
            self.network = network
            self.subnetwork = subnetwork
        }
    }
}
