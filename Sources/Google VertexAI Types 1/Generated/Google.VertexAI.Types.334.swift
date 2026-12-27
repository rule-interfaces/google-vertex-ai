import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecImageSpec: Hashable, Sendable, JSON.Coded {
        @Named("buildArgs")
        public var buildArgs: [String: String]?

        public init(buildArgs: [String: String]? = nil) {
            self.buildArgs = buildArgs
        }
    }
}
