import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RawOutput: Hashable, Sendable, JSON.Coded {
        @Named("rawOutput")
        public var rawOutput: [String]?

        public init(rawOutput: [String]? = nil) {
            self.rawOutput = rawOutput
        }
    }
}
