import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ServerToolCallDelta: Hashable, Sendable, JSON.Coded {
        @Named("codeExecutionCall")
        public var codeExecutionCall: Google.VertexAI.GenaiVertexV1CodeExecutionCallDelta?
        @Named("fileSearchCall")
        public var fileSearchCall: JSON?
        @Named("googleMapsCall")
        public var googleMapsCall: Google.VertexAI.GenaiVertexV1GoogleMapsCallDelta?
        @Named("googleSearchCall")
        public var googleSearchCall: Google.VertexAI.GenaiVertexV1GoogleSearchCallDelta?
        @Named("processingCall")
        public var processingCall: JSON?
        @Named("retrievalCall")
        public var retrievalCall: Google.VertexAI.GenaiVertexV1RetrievalCallDelta?
        public var signature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("urlContextCall")
        public var urlContextCall: Google.VertexAI.GenaiVertexV1UrlContextCallDelta?

        public init(
            codeExecutionCall: Google.VertexAI.GenaiVertexV1CodeExecutionCallDelta? = nil,
            fileSearchCall: JSON? = nil,
            googleMapsCall: Google.VertexAI.GenaiVertexV1GoogleMapsCallDelta? = nil,
            googleSearchCall: Google.VertexAI.GenaiVertexV1GoogleSearchCallDelta? = nil,
            processingCall: JSON? = nil,
            retrievalCall: Google.VertexAI.GenaiVertexV1RetrievalCallDelta? = nil,
            signature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            urlContextCall: Google.VertexAI.GenaiVertexV1UrlContextCallDelta? = nil
        ) {
            self.codeExecutionCall = codeExecutionCall
            self.fileSearchCall = fileSearchCall
            self.googleMapsCall = googleMapsCall
            self.googleSearchCall = googleSearchCall
            self.processingCall = processingCall
            self.retrievalCall = retrievalCall
            self.signature = signature
            self.urlContextCall = urlContextCall
        }
    }
}
