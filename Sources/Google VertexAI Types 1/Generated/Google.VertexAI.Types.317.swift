public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MigratableResourceMlEngineModelVersion: Hashable, Sendable, JSON.Coded {
        public var endpoint: String?
        public var version: String?

        public init(endpoint: String? = nil, version: String? = nil) {
            self.endpoint = endpoint
            self.version = version
        }
    }
}
