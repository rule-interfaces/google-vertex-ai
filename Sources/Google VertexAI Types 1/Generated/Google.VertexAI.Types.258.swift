import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImageConfigImageOutputOptions: Hashable, Sendable, JSON.Coded {
        @Named("compressionQuality")
        public var compressionQuality: Int32?
        @Named("mimeType")
        public var mimeType: String?

        public init(compressionQuality: Int32? = nil, mimeType: String? = nil) {
            self.compressionQuality = compressionQuality
            self.mimeType = mimeType
        }
    }
}
