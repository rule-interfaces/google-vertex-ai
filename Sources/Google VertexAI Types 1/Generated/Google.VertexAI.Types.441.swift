import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1SmartTranscriptionMode: Hashable, Sendable, JSON.Coded {
        @Named("sourceText")
        public var sourceText: String?

        public init(sourceText: String? = nil) {
            self.sourceText = sourceText
        }
    }
}
