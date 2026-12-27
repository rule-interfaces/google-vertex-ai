import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolParameterKVMatchSpec: Hashable, Sendable, JSON.Coded {
        @Named("useStrictStringMatch")
        public var useStrictStringMatch: Bool?

        public init(useStrictStringMatch: Bool? = nil) {
            self.useStrictStringMatch = useStrictStringMatch
        }
    }
}
