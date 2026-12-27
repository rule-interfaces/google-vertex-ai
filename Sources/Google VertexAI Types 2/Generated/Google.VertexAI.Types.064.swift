import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CsvSource: Hashable, Sendable, JSON.Coded {
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?

        public init(gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil) {
            self.gcsSource = gcsSource
        }
    }
}
