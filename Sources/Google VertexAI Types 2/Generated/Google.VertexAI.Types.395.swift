public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1TranscriptionMode: Hashable, Sendable, JSON.Coded {
        public var smart: Google.VertexAI.GenaiVertexV1SmartTranscriptionMode?
        public var verbatim: Google.VertexAI.GenaiVertexV1VerbatimTranscriptionMode?

        public init(smart: Google.VertexAI.GenaiVertexV1SmartTranscriptionMode? = nil, verbatim: Google.VertexAI.GenaiVertexV1VerbatimTranscriptionMode? = nil) {
            self.smart = smart
            self.verbatim = verbatim
        }
    }
}
