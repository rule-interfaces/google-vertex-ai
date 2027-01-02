import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CompactionConfig: Hashable, Sendable, JSON.Coded {
        @Named("eventEditing")
        public var eventEditing: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigEventEditingConfig?
        public var summarization: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig?

        public init(
            eventEditing: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigEventEditingConfig? = nil,
            summarization: Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig? = nil
        ) {
            self.eventEditing = eventEditing
            self.summarization = summarization
        }
    }
}
