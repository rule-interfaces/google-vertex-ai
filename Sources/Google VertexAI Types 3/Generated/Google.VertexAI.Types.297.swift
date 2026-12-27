import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SpeakerVoiceConfig: Hashable, Sendable, JSON.Coded {
        public var speaker: String?
        @Named("voiceConfig")
        public var voiceConfig: Google.VertexAI.GoogleCloudAiplatformV1VoiceConfig?

        public init(speaker: String? = nil, voiceConfig: Google.VertexAI.GoogleCloudAiplatformV1VoiceConfig? = nil) {
            self.speaker = speaker
            self.voiceConfig = voiceConfig
        }
    }
}
