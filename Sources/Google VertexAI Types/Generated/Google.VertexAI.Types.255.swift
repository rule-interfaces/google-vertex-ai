import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricResult: Hashable, Sendable, JSON.Coded {
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var explanation: String?
        @Named("rubricVerdicts")
        public var rubricVerdicts: [Google.VertexAI.GoogleCloudAiplatformV1RubricVerdict]?
        public var score: Google.ProtocolBuffers.Floating?

        public init(
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            explanation: String? = nil,
            rubricVerdicts: [Google.VertexAI.GoogleCloudAiplatformV1RubricVerdict]? = nil,
            score: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.error = error
            self.explanation = explanation
            self.rubricVerdicts = rubricVerdicts
            self.score = score
        }
    }
}
