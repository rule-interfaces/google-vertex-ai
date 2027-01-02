import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ToolResultStep: Hashable, Sendable, JSON.Coded {
        @Named("callId")
        public var callId: String?
        @Named("codeExecutionResult")
        public var codeExecutionResult: Google.VertexAI.GenaiVertexV1CodeExecutionResultStep?
        @Named("fileSearchResult")
        public var fileSearchResult: JSON?
        @Named("functionResult")
        public var functionResult: Google.VertexAI.GenaiVertexV1FunctionResultStep?
        @Named("googleMapsResult")
        public var googleMapsResult: Google.VertexAI.GenaiVertexV1GoogleMapsResultStep?
        @Named("googleSearchResult")
        public var googleSearchResult: Google.VertexAI.GenaiVertexV1GoogleSearchResultStep?
        @Named("processingResult")
        public var processingResult: JSON?
        @Named("retrievalResult")
        public var retrievalResult: Google.VertexAI.GenaiVertexV1RetrievalResultStep?
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("urlContextResult")
        public var urlContextResult: Google.VertexAI.GenaiVertexV1UrlContextResultStep?

        @inline(never)
        public init(
            callId: String? = nil,
            codeExecutionResult: Google.VertexAI.GenaiVertexV1CodeExecutionResultStep? = nil,
            fileSearchResult: JSON? = nil,
            functionResult: Google.VertexAI.GenaiVertexV1FunctionResultStep? = nil,
            googleMapsResult: Google.VertexAI.GenaiVertexV1GoogleMapsResultStep? = nil,
            googleSearchResult: Google.VertexAI.GenaiVertexV1GoogleSearchResultStep? = nil,
            processingResult: JSON? = nil,
            retrievalResult: Google.VertexAI.GenaiVertexV1RetrievalResultStep? = nil,
            signature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            urlContextResult: Google.VertexAI.GenaiVertexV1UrlContextResultStep? = nil
        ) {
            self.callId = callId
            self.codeExecutionResult = codeExecutionResult
            self.fileSearchResult = fileSearchResult
            self.functionResult = functionResult
            self.googleMapsResult = googleMapsResult
            self.googleSearchResult = googleSearchResult
            self.processingResult = processingResult
            self.retrievalResult = retrievalResult
            self.signature = signature
            self.urlContextResult = urlContextResult
        }
    }
}
