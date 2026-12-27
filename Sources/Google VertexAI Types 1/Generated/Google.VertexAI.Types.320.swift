public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ProbeExecAction: Hashable, Sendable, JSON.Coded {
        public var command: [String]?

        public init(command: [String]? = nil) {
            self.command = command
        }
    }
}
