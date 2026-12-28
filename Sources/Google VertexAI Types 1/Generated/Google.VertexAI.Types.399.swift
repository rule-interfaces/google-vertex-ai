public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SecretRef: Hashable, Sendable, JSON.Coded {
        public var secret: String?
        public var version: String?

        public init(secret: String? = nil, version: String? = nil) {
            self.secret = secret
            self.version = version
        }
    }
}
