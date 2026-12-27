import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLearningVertexApiInteractionsV1ListVoicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var voices: [Google.VertexAI.GenaiVertexV1Voice]?

        public init(nextPageToken: String? = nil, voices: [Google.VertexAI.GenaiVertexV1Voice]? = nil) {
            self.nextPageToken = nextPageToken
            self.voices = voices
        }
    }
}
