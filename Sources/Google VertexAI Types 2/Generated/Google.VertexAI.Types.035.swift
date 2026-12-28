import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig: Hashable, Sendable, JSON.Coded {
        @Named("ragConfig")
        public var ragConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfigRagConfig?

        public init(ragConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfigRagConfig? = nil) {
            self.ragConfig = ragConfig
        }
    }
}
