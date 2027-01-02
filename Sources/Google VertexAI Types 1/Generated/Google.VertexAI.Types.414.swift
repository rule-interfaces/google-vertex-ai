import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfigGoogleServiceAccountConfig: Hashable, Sendable, JSON.Coded {
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(serviceAccount: String? = nil) {
            self.serviceAccount = serviceAccount
        }
    }
}
