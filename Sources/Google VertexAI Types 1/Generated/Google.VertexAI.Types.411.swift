import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponseFileData: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("fileUri")
        public var fileUri: String?
        @Named("mimeType")
        public var mimeType: String?

        public init(displayName: String? = nil, fileUri: String? = nil, mimeType: String? = nil) {
            self.displayName = displayName
            self.fileUri = fileUri
            self.mimeType = mimeType
        }
    }
}
