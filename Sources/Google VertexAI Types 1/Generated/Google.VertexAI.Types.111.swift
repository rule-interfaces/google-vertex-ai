import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FasterDeploymentConfig: Hashable, Sendable, JSON.Coded {
        @Named("fastTryoutEnabled")
        public var fastTryoutEnabled: Bool?

        public init(fastTryoutEnabled: Bool? = nil) {
            self.fastTryoutEnabled = fastTryoutEnabled
        }
    }
}
