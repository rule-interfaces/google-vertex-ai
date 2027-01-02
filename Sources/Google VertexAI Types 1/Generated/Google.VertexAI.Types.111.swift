import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfigRagConfig: Hashable, Sendable, JSON.Coded {
        @Named("enableRag")
        public var enableRag: Bool?

        public init(enableRag: Bool? = nil) {
            self.enableRag = enableRag
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BleuSpec: Hashable, Sendable, JSON.Coded {
        @Named("useEffectiveOrder")
        public var useEffectiveOrder: Bool?

        public init(useEffectiveOrder: Bool? = nil) {
            self.useEffectiveOrder = useEffectiveOrder
        }
    }
}
