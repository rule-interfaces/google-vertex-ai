import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrievalMetadata: Hashable, Sendable, JSON.Coded {
        @Named("googleSearchDynamicRetrievalScore")
        public var googleSearchDynamicRetrievalScore: Google.ProtocolBuffers.Floating?

        public init(googleSearchDynamicRetrievalScore: Google.ProtocolBuffers.Floating? = nil) {
            self.googleSearchDynamicRetrievalScore = googleSearchDynamicRetrievalScore
        }
    }
}
