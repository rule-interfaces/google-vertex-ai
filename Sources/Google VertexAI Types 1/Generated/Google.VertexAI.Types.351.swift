import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReplicatedVoiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("mimeType")
        public var mimeType: String?
        @Named("voiceSampleAudio")
        public var voiceSampleAudio: IETF.RFC.`4648`.Base64.Bytes?

        public init(mimeType: String? = nil, voiceSampleAudio: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.mimeType = mimeType
            self.voiceSampleAudio = voiceSampleAudio
        }
    }
}
