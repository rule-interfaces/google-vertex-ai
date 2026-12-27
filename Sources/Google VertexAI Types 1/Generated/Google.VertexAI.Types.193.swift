import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VoicePromptedVoice: Hashable, Sendable, JSON.Coded {
        @Named("baseVoice")
        public var baseVoice: String?
        public var input: String?

        public init(baseVoice: String? = nil, input: String? = nil) {
            self.baseVoice = baseVoice
            self.input = input
        }
    }
}
