import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkImage: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        @Named("imageUri")
        public var imageUri: String?
        @Named("sourceUri")
        public var sourceUri: String?
        public var title: String?

        public init(domain: String? = nil, imageUri: String? = nil, sourceUri: String? = nil, title: String? = nil) {
            self.domain = domain
            self.imageUri = imageUri
            self.sourceUri = sourceUri
            self.title = title
        }
    }
}
