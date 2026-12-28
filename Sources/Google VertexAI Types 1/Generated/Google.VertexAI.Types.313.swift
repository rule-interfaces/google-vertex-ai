import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1FileSearch: Hashable, Sendable, JSON.Coded {
        @Named("fileSearchStoreNames")
        public var fileSearchStoreNames: [String]?
        @Named("metadataFilter")
        public var metadataFilter: String?
        @Named("topK")
        public var topK: Int32?

        public init(fileSearchStoreNames: [String]? = nil, metadataFilter: String? = nil, topK: Int32? = nil) {
            self.fileSearchStoreNames = fileSearchStoreNames
            self.metadataFilter = metadataFilter
            self.topK = topK
        }
    }
}
