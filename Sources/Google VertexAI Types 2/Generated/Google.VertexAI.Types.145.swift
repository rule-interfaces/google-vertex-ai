import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployRequestEndpointConfig: Hashable, Sendable, JSON.Coded {
        @Named("dedicatedEndpointDisabled")
        public var dedicatedEndpointDisabled: Bool?
        @Named("dedicatedEndpointEnabled")
        public var dedicatedEndpointEnabled: Bool?
        @Named("endpointDisplayName")
        public var endpointDisplayName: String?
        @Named("endpointUserId")
        public var endpointUserId: String?
        public var labels: [String: String]?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?

        public init(
            dedicatedEndpointDisabled: Bool? = nil,
            dedicatedEndpointEnabled: Bool? = nil,
            endpointDisplayName: String? = nil,
            endpointUserId: String? = nil,
            labels: [String: String]? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil
        ) {
            self.dedicatedEndpointDisabled = dedicatedEndpointDisabled
            self.dedicatedEndpointEnabled = dedicatedEndpointEnabled
            self.endpointDisplayName = endpointDisplayName
            self.endpointUserId = endpointUserId
            self.labels = labels
            self.privateServiceConnectConfig = privateServiceConnectConfig
        }
    }
}
