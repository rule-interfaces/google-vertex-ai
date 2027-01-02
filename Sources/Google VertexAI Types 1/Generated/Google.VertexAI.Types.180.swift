import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecContainerSpec: Hashable, Sendable, JSON.Coded {
        @Named("imageUri")
        public var imageUri: String?
        public var port: Int32?

        public init(imageUri: String? = nil, port: Int32? = nil) {
            self.imageUri = imageUri
            self.port = port
        }
    }
}
