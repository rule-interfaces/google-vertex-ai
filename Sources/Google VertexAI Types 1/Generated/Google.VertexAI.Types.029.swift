import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewBigtableMetadata: Hashable, Sendable, JSON.Coded {
        @Named("readAppProfile")
        public var readAppProfile: String?

        public init(readAppProfile: String? = nil) {
            self.readAppProfile = readAppProfile
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewSyncConfig: Hashable, Sendable, JSON.Coded {
        public var continuous: Bool?
        public var cron: String?

        public init(continuous: Bool? = nil, cron: String? = nil) {
            self.continuous = continuous
            self.cron = cron
        }
    }
}
