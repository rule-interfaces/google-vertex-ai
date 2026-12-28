import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Citation: Hashable, Sendable, JSON.Coded {
        @Named("endIndex")
        public var endIndex: Int32?
        public var license: String?
        @Named("publicationDate")
        public var publicationDate: Google.VertexAI.GoogleTypeDate?
        @Named("startIndex")
        public var startIndex: Int32?
        public var title: String?
        public var uri: String?

        public init(endIndex: Int32? = nil, license: String? = nil, publicationDate: Google.VertexAI.GoogleTypeDate? = nil, startIndex: Int32? = nil, title: String? = nil, uri: String? = nil) {
            self.endIndex = endIndex
            self.license = license
            self.publicationDate = publicationDate
            self.startIndex = startIndex
            self.title = title
            self.uri = uri
        }
    }
}
