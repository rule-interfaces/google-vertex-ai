import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ServingProfileCmekConfig: Hashable, Sendable, JSON.Coded {
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?

        public init(encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil) {
            self.encryptionSpec = encryptionSpec
        }
    }
}
