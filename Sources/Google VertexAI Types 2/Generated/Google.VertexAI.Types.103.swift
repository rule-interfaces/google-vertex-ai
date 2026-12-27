import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookSoftwareConfig: Hashable, Sendable, JSON.Coded {
        @Named("colabImage")
        public var colabImage: Google.VertexAI.GoogleCloudAiplatformV1ColabImage?
        public var env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]?
        @Named("postStartupScriptConfig")
        public var postStartupScriptConfig: Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig?

        public init(
            colabImage: Google.VertexAI.GoogleCloudAiplatformV1ColabImage? = nil,
            env: [Google.VertexAI.GoogleCloudAiplatformV1EnvVar]? = nil,
            postStartupScriptConfig: Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig? = nil
        ) {
            self.colabImage = colabImage
            self.env = env
            self.postStartupScriptConfig = postStartupScriptConfig
        }
    }
}
