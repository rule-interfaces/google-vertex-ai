import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfigOidcConfig: Hashable, Sendable, JSON.Coded {
        @Named("idToken")
        public var idToken: String?
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(idToken: String? = nil, serviceAccount: String? = nil) {
            self.idToken = idToken
            self.serviceAccount = serviceAccount
        }
    }
}
