import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PipelineJobRuntimeConfigInputArtifact: Hashable, Sendable, JSON.Coded {
        @Named("artifactId")
        public var artifactId: String?

        public init(artifactId: String? = nil) {
            self.artifactId = artifactId
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerSpec: Hashable, Sendable, JSON.Coded {
        @Named("imageUri")
        public var imageUri: String?

        public init(imageUri: String? = nil) {
            self.imageUri = imageUri
        }
    }
}
