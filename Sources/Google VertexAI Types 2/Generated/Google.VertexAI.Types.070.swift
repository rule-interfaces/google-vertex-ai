import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DeployedIndexAuthConfig: Hashable, Sendable, JSON.Coded {
        @Named("authProvider")
        public var authProvider: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfigAuthProvider?

        public init(authProvider: Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfigAuthProvider? = nil) {
            self.authProvider = authProvider
        }
    }
}
