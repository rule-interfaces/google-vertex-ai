import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CustomOutputFormatConfig: Hashable, Sendable, JSON.Coded {
        @Named("returnRawOutput")
        public var returnRawOutput: Bool?

        public init(returnRawOutput: Bool? = nil) {
            self.returnRawOutput = returnRawOutput
        }
    }
}
