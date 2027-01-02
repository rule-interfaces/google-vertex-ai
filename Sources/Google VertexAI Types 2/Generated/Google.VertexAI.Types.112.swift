import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentSpec: Hashable, Sendable, JSON.Coded {
        @Named("codeExecutionEnvironment")
        public var codeExecutionEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment?
        @Named("shellEnvironment")
        public var shellEnvironment: JSON?

        public init(codeExecutionEnvironment: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment? = nil, shellEnvironment: JSON? = nil) {
            self.codeExecutionEnvironment = codeExecutionEnvironment
            self.shellEnvironment = shellEnvironment
        }
    }
}
