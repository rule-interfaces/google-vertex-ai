import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VoiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("prebuiltVoiceConfig")
        public var prebuiltVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1PrebuiltVoiceConfig?
        @Named("replicatedVoiceConfig")
        public var replicatedVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1ReplicatedVoiceConfig?
        public var voice: String?

        public init(
            prebuiltVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1PrebuiltVoiceConfig? = nil,
            replicatedVoiceConfig: Google.VertexAI.GoogleCloudAiplatformV1ReplicatedVoiceConfig? = nil,
            voice: String? = nil
        ) {
            self.prebuiltVoiceConfig = prebuiltVoiceConfig
            self.replicatedVoiceConfig = replicatedVoiceConfig
            self.voice = voice
        }
    }
}
