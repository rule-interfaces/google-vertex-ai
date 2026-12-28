import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewOptimizedConfig: Hashable, Sendable, JSON.Coded {
        @Named("automaticResources")
        public var automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources?

        public init(automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources? = nil) {
            self.automaticResources = automaticResources
        }
    }
}
