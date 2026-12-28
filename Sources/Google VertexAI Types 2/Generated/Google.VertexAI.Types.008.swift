public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StreamingPredictResponse: Hashable, Sendable, JSON.Coded {
        public var outputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor?

        public init(outputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil, parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil) {
            self.outputs = outputs
            self.parameters = parameters
        }
    }
}
