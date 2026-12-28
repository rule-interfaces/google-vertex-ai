import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PythonPackageSpec: Hashable, Sendable, JSON.Coded {
        public var args: [String]?
        public var env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]?
        @Named("executorImageUri")
        public var executorImageUri: String?
        @Named("packageUris")
        public var packageUris: [String]?
        @Named("pythonModule")
        public var pythonModule: String?

        public init(args: [String]? = nil, env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]? = nil, executorImageUri: String? = nil, packageUris: [String]? = nil, pythonModule: String? = nil) {
            self.args = args
            self.env = env
            self.executorImageUri = executorImageUri
            self.packageUris = packageUris
            self.pythonModule = pythonModule
        }
    }
}
