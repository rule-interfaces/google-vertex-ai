import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1TextContentAnnotation: Hashable, Sendable, JSON.Coded {
        @Named("endIndex")
        public var endIndex: Int32?
        @Named("fileCitation")
        public var fileCitation: Google.VertexAI.GenaiVertexV1FileCitation?
        @Named("placeCitation")
        public var placeCitation: Google.VertexAI.GenaiVertexV1PlaceCitation?
        @Named("speechMetadata")
        public var speechMetadata: Google.VertexAI.GenaiVertexV1SpeechAnnotation?
        @Named("startIndex")
        public var startIndex: Int32?
        @Named("urlCitation")
        public var urlCitation: Google.VertexAI.GenaiVertexV1UrlCitation?
        @Named("wordInfo")
        public var wordInfo: Google.VertexAI.GenaiVertexV1WordInfo?

        public init(
            endIndex: Int32? = nil,
            fileCitation: Google.VertexAI.GenaiVertexV1FileCitation? = nil,
            placeCitation: Google.VertexAI.GenaiVertexV1PlaceCitation? = nil,
            speechMetadata: Google.VertexAI.GenaiVertexV1SpeechAnnotation? = nil,
            startIndex: Int32? = nil,
            urlCitation: Google.VertexAI.GenaiVertexV1UrlCitation? = nil,
            wordInfo: Google.VertexAI.GenaiVertexV1WordInfo? = nil
        ) {
            self.endIndex = endIndex
            self.fileCitation = fileCitation
            self.placeCitation = placeCitation
            self.speechMetadata = speechMetadata
            self.startIndex = startIndex
            self.urlCitation = urlCitation
            self.wordInfo = wordInfo
        }
    }
}
