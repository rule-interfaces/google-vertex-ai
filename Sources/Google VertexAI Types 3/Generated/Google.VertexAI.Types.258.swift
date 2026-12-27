import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MultiSpeakerVoiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("speakerVoiceConfigs")
        public var speakerVoiceConfigs: [Google.VertexAI.GoogleCloudAiplatformV1SpeakerVoiceConfig]?

        public init(speakerVoiceConfigs: [Google.VertexAI.GoogleCloudAiplatformV1SpeakerVoiceConfig]? = nil) {
            self.speakerVoiceConfigs = speakerVoiceConfigs
        }
    }
}
