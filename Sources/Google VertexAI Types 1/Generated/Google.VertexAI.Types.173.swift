import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ServiceAccountSpec: Hashable, Sendable, JSON.Coded {
        @Named("enableCustomServiceAccount")
        public var enableCustomServiceAccount: Bool?
        @Named("serviceAccount")
        public var serviceAccount: String?

        public init(enableCustomServiceAccount: Bool? = nil, serviceAccount: String? = nil) {
            self.enableCustomServiceAccount = enableCustomServiceAccount
            self.serviceAccount = serviceAccount
        }
    }
}
