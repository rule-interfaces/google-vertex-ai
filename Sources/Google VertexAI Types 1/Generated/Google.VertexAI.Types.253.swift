public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeechMetadata: Hashable, Sendable, JSON.Coded {
        public var speaker: String?
        public var style: String?

        public init(speaker: String? = nil, style: String? = nil) {
            self.speaker = speaker
            self.style = style
        }
    }
}
