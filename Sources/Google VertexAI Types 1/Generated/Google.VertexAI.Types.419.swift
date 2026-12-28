import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfigOauthConfig: Hashable, Sendable, JSON.Coded {
        @Named("accessToken")
        public var accessToken: String?
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(accessToken: String? = nil, serviceAccount: String? = nil) {
            self.accessToken = accessToken
            self.serviceAccount = serviceAccount
        }
    }
}
