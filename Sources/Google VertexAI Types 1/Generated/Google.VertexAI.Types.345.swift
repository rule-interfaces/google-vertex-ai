import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionDeployGke: Hashable, Sendable, JSON.Coded {
        @Named("gkeYamlConfigs")
        public var gkeYamlConfigs: [String]?

        public init(gkeYamlConfigs: [String]? = nil) {
            self.gkeYamlConfigs = gkeYamlConfigs
        }
    }
}
