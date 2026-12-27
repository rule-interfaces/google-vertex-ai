import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SecretEnvVar: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("secretRef")
        public var secretRef: Google.VertexAI.GoogleCloudAiplatformV1SecretRef?

        public init(name: String? = nil, secretRef: Google.VertexAI.GoogleCloudAiplatformV1SecretRef? = nil) {
            self.name = name
            self.secretRef = secretRef
        }
    }
}
