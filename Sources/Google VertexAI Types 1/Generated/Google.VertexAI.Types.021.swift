import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CachedContentUsageMetadata: Hashable, Sendable, JSON.Coded {
        @Named("audioDurationSeconds")
        public var audioDurationSeconds: Int32?
        @Named("imageCount")
        public var imageCount: Int32?
        @Named("textCount")
        public var textCount: Int32?
        @Named("totalTokenCount")
        public var totalTokenCount: Int32?
        @Named("videoDurationSeconds")
        public var videoDurationSeconds: Int32?

        public init(audioDurationSeconds: Int32? = nil, imageCount: Int32? = nil, textCount: Int32? = nil, totalTokenCount: Int32? = nil, videoDurationSeconds: Int32? = nil) {
            self.audioDurationSeconds = audioDurationSeconds
            self.imageCount = imageCount
            self.textCount = textCount
            self.totalTokenCount = totalTokenCount
            self.videoDurationSeconds = videoDurationSeconds
        }
    }
}
