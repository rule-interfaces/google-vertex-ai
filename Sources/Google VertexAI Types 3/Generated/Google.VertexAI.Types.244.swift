public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceInstanceData: Hashable, Sendable, JSON.Coded {
        public var contents: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceDataContents?
        public var text: String?

        public init(contents: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceDataContents? = nil, text: String? = nil) {
            self.contents = contents
            self.text = text
        }
    }
}
