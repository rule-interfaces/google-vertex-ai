import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PrebuiltVoiceConfig: Hashable, Sendable, JSON.Coded {
        @Named("voiceName")
        public var voiceName: String?

        public init(voiceName: String? = nil) {
            self.voiceName = voiceName
        }
    }
}
