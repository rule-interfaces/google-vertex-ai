public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1SpeakerConfig: Hashable, Sendable, JSON.Coded {
        public var speakers: [Google.VertexAI.GenaiVertexV1SpeechConfig]?

        public init(speakers: [Google.VertexAI.GenaiVertexV1SpeechConfig]? = nil) {
            self.speakers = speakers
        }
    }
}
