import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ServerToolResultDelta: Hashable, Sendable, JSON.Coded {
        @Named("codeExecutionResult")
        public var codeExecutionResult: Google.VertexAI.GenaiVertexV1CodeExecutionResultDelta?
        @Named("fileSearchResult")
        public var fileSearchResult: Google.VertexAI.GenaiVertexV1FileSearchResultDelta?
        @Named("googleMapsResult")
        public var googleMapsResult: Google.VertexAI.GenaiVertexV1GoogleMapsResultDelta?
        @Named("googleSearchResult")
        public var googleSearchResult: Google.VertexAI.GenaiVertexV1GoogleSearchResultDelta?
        @Named("processingResult")
        public var processingResult: JSON?
        @Named("retrievalResult")
        public var retrievalResult: Google.VertexAI.GenaiVertexV1RetrievalResultDelta?
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("urlContextResult")
        public var urlContextResult: Google.VertexAI.GenaiVertexV1UrlContextResultDelta?

        public init(
            codeExecutionResult: Google.VertexAI.GenaiVertexV1CodeExecutionResultDelta? = nil,
            fileSearchResult: Google.VertexAI.GenaiVertexV1FileSearchResultDelta? = nil,
            googleMapsResult: Google.VertexAI.GenaiVertexV1GoogleMapsResultDelta? = nil,
            googleSearchResult: Google.VertexAI.GenaiVertexV1GoogleSearchResultDelta? = nil,
            processingResult: JSON? = nil,
            retrievalResult: Google.VertexAI.GenaiVertexV1RetrievalResultDelta? = nil,
            signature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            urlContextResult: Google.VertexAI.GenaiVertexV1UrlContextResultDelta? = nil
        ) {
            self.codeExecutionResult = codeExecutionResult
            self.fileSearchResult = fileSearchResult
            self.googleMapsResult = googleMapsResult
            self.googleSearchResult = googleSearchResult
            self.processingResult = processingResult
            self.retrievalResult = retrievalResult
            self.signature = signature
            self.urlContextResult = urlContextResult
        }
    }
}
