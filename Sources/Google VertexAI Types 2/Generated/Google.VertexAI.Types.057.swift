import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("publicEndpointDomainName")
        public var publicEndpointDomainName: String?
        @Named("serviceAttachment")
        public var serviceAttachment: String?

        public init(privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil, publicEndpointDomainName: String? = nil, serviceAttachment: String? = nil) {
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.publicEndpointDomainName = publicEndpointDomainName
            self.serviceAttachment = serviceAttachment
        }
    }
}
