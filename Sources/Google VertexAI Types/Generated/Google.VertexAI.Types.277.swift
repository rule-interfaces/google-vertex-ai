import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ToolCallStep: Hashable, Sendable, JSON.Coded {
        @Named("codeExecutionCall")
        public var codeExecutionCall: Google.VertexAI.GenaiVertexV1CodeExecutionCallStep?
        @Named("fileSearchCall")
        public var fileSearchCall: JSON?
        @Named("functionCall")
        public var functionCall: Google.VertexAI.GenaiVertexV1FunctionCallStep?
        @Named("googleMapsCall")
        public var googleMapsCall: Google.VertexAI.GenaiVertexV1GoogleMapsCallStep?
        @Named("googleSearchCall")
        public var googleSearchCall: Google.VertexAI.GenaiVertexV1GoogleSearchCallStep?
        public var id: String?
        @Named("processingCall")
        public var processingCall: JSON?
        @Named("retrievalCall")
        public var retrievalCall: Google.VertexAI.GenaiVertexV1RetrievalCallStep?
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("urlContextCall")
        public var urlContextCall: Google.VertexAI.GenaiVertexV1UrlContextCallStep?

        public init(
            codeExecutionCall: Google.VertexAI.GenaiVertexV1CodeExecutionCallStep? = nil,
            fileSearchCall: JSON? = nil,
            functionCall: Google.VertexAI.GenaiVertexV1FunctionCallStep? = nil,
            googleMapsCall: Google.VertexAI.GenaiVertexV1GoogleMapsCallStep? = nil,
            googleSearchCall: Google.VertexAI.GenaiVertexV1GoogleSearchCallStep? = nil,
            id: String? = nil,
            processingCall: JSON? = nil,
            retrievalCall: Google.VertexAI.GenaiVertexV1RetrievalCallStep? = nil,
            signature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            urlContextCall: Google.VertexAI.GenaiVertexV1UrlContextCallStep? = nil
        ) {
            self.codeExecutionCall = codeExecutionCall
            self.fileSearchCall = fileSearchCall
            self.functionCall = functionCall
            self.googleMapsCall = googleMapsCall
            self.googleSearchCall = googleSearchCall
            self.id = id
            self.processingCall = processingCall
            self.retrievalCall = retrievalCall
            self.signature = signature
            self.urlContextCall = urlContextCall
        }
    }
}
