import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1VerbatimTranscriptionMode: Hashable, Sendable, JSON.Coded {
        @Named("diarizationMode")
        public var diarizationMode: String?
        @Named("timestampGranularities")
        public var timestampGranularities: [String]?

        public init(diarizationMode: String? = nil, timestampGranularities: [String]? = nil) {
            self.diarizationMode = diarizationMode
            self.timestampGranularities = timestampGranularities
        }
    }
}
