import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfigHttpBasicAuthConfig: Hashable, Sendable, JSON.Coded {
        @Named("credentialSecret")
        public var credentialSecret: String?

        public init(credentialSecret: String? = nil) {
            self.credentialSecret = credentialSecret
        }
    }
}
