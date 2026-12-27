import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VoiceReplicatedVoice: Hashable, Sendable, JSON.Coded {
        @Named("consentAudio")
        public var consentAudio: Google.VertexAI.GenaiVertexV1AudioData?
        @Named("sourceAudio")
        public var sourceAudio: Google.VertexAI.GenaiVertexV1AudioData?

        public init(consentAudio: Google.VertexAI.GenaiVertexV1AudioData? = nil, sourceAudio: Google.VertexAI.GenaiVertexV1AudioData? = nil) {
            self.consentAudio = consentAudio
            self.sourceAudio = sourceAudio
        }
    }
}
