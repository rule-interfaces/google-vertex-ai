public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Transcription: Hashable, Sendable, JSON.Coded {
        public var finished: Bool?
        public var text: String?

        public init(finished: Bool? = nil, text: String? = nil) {
            self.finished = finished
            self.text = text
        }
    }
}
