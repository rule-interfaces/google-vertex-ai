import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationSpecOverride: Hashable, Sendable, JSON.Coded {
        @Named("examplesOverride")
        public var examplesOverride: Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverride?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1ExplanationParameters?

        public init(
            examplesOverride: Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverride? = nil,
            parameters: Google.VertexAI.GoogleCloudAiplatformV1ExplanationParameters? = nil
        ) {
            self.examplesOverride = examplesOverride
            self.metadata = metadata
            self.parameters = parameters
        }
    }
}
