public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TensorboardBlobSequence: Hashable, Sendable, JSON.Coded {
        public var values: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlob]?

        public init(values: [Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlob]? = nil) {
            self.values = values
        }
    }
}
