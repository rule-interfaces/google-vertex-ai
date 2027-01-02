public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessResult: Hashable, Sendable, JSON.Coded {
        public var confidence: Google.ProtocolBuffers.Floating?
        public var explanation: String?
        public var score: Google.ProtocolBuffers.Floating?

        public init(confidence: Google.ProtocolBuffers.Floating? = nil, explanation: String? = nil, score: Google.ProtocolBuffers.Floating? = nil) {
            self.confidence = confidence
            self.explanation = explanation
            self.score = score
        }
    }
}
