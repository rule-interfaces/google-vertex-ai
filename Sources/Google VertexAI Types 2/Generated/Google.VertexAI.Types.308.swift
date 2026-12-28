import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ContainerSpec: Hashable, Sendable, JSON.Coded {
        public var args: [String]?
        public var command: [String]?
        public var env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]?
        @Named("imageUri")
        public var imageUri: String?

        public init(args: [String]? = nil, command: [String]? = nil, env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]? = nil, imageUri: String? = nil) {
            self.args = args
            self.command = command
            self.env = env
            self.imageUri = imageUri
        }
    }
}
