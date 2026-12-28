import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OutputInfo: Hashable, Sendable, JSON.Coded {
        @Named("gcsOutputDirectory")
        public var gcsOutputDirectory: String?

        public init(gcsOutputDirectory: String? = nil) {
            self.gcsOutputDirectory = gcsOutputDirectory
        }
    }
}
