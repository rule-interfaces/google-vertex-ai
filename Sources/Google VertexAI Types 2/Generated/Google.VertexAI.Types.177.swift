import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CacheConfig: Hashable, Sendable, JSON.Coded {
        @Named("disableCache")
        public var disableCache: Bool?
        public var name: String?
        @Named("retentionConfig")
        public var retentionConfig: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig?

        public init(disableCache: Bool? = nil, name: String? = nil, retentionConfig: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig? = nil) {
            self.disableCache = disableCache
            self.name = name
            self.retentionConfig = retentionConfig
        }
    }
}
