public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GeminiPreferenceExampleCompletion: Hashable, Sendable, JSON.Coded {
        public var completion: Google.VertexAI.GoogleCloudAiplatformV1Content?
        public var score: Google.ProtocolBuffers.Floating?

        public init(completion: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil, score: Google.ProtocolBuffers.Floating? = nil) {
            self.completion = completion
            self.score = score
        }
    }
}
