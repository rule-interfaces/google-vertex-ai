import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1FileCitation: Hashable, Sendable, JSON.Coded {
        @Named("customMetadata")
        public var customMetadata: [String: JSON]?
        @Named("documentUri")
        public var documentUri: String?
        @Named("fileName")
        public var fileName: String?
        @Named("mediaId")
        public var mediaId: String?
        @Named("pageNumber")
        public var pageNumber: Int32?
        public var source: String?

        public init(customMetadata: [String: JSON]? = nil, documentUri: String? = nil, fileName: String? = nil, mediaId: String? = nil, pageNumber: Int32? = nil, source: String? = nil) {
            self.customMetadata = customMetadata
            self.documentUri = documentUri
            self.fileName = fileName
            self.mediaId = mediaId
            self.pageNumber = pageNumber
            self.source = source
        }
    }
}
