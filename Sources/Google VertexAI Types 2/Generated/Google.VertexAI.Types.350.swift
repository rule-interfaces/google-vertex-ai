import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomOutput: Hashable, Sendable, JSON.Coded {
        @Named("rawOutputs")
        public var rawOutputs: Google.VertexAI.GoogleCloudAiplatformV1RawOutput?

        public init(rawOutputs: Google.VertexAI.GoogleCloudAiplatformV1RawOutput? = nil) {
            self.rawOutputs = rawOutputs
        }
    }
}
