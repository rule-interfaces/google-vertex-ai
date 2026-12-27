public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RayLogsSpec: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}
