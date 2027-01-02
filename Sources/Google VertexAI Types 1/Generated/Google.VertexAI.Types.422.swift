public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1SpeechConfig: Hashable, Sendable, JSON.Coded {
        public var language: String?
        public var speaker: String?
        public var voice: String?

        public init(language: String? = nil, speaker: String? = nil, voice: String? = nil) {
            self.language = language
            self.speaker = speaker
            self.voice = voice
        }
    }
}
