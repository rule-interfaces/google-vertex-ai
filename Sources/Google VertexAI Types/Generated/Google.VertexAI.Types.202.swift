import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CandidateResult: Hashable, Sendable, JSON.Coded {
        @Named("additionalResults")
        public var additionalResults: JSON?
        public var candidate: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        public var explanation: String?
        public var metric: String?
        @Named("rubricVerdicts")
        public var rubricVerdicts: [Google.VertexAI.GoogleCloudAiplatformV1RubricVerdict]?
        public var score: Google.ProtocolBuffers.Floating?

        public init(
            additionalResults: JSON? = nil,
            candidate: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            explanation: String? = nil,
            metric: String? = nil,
            rubricVerdicts: [Google.VertexAI.GoogleCloudAiplatformV1RubricVerdict]? = nil,
            score: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.additionalResults = additionalResults
            self.candidate = candidate
            self.error = error
            self.explanation = explanation
            self.metric = metric
            self.rubricVerdicts = rubricVerdicts
            self.score = score
        }
    }
}
