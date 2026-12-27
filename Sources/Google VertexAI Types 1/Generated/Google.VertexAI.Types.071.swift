import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo: Hashable, Sendable, JSON.Coded {
        @Named("loadBalancerHostname")
        public var loadBalancerHostname: String?
        @Named("loadBalancerIp")
        public var loadBalancerIp: String?
        @Named("routingToken")
        public var routingToken: String?
        @Named("sandboxInternalIp")
        public var sandboxInternalIp: String?
        @Named("serviceAttachment")
        public var serviceAttachment: String?

        public init(loadBalancerHostname: String? = nil, loadBalancerIp: String? = nil, routingToken: String? = nil, sandboxInternalIp: String? = nil, serviceAttachment: String? = nil) {
            self.loadBalancerHostname = loadBalancerHostname
            self.loadBalancerIp = loadBalancerIp
            self.routingToken = routingToken
            self.sandboxInternalIp = sandboxInternalIp
            self.serviceAttachment = serviceAttachment
        }
    }
}
