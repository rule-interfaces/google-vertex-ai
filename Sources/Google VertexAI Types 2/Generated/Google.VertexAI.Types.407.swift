import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItemGoogleMapsResultPlaces: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("placeId")
        public var placeId: String?
        @Named("reviewSnippets")
        public var reviewSnippets: [Google.VertexAI.GenaiVertexV1ReviewSnippet]?
        public var url: String?

        public init(name: String? = nil, placeId: String? = nil, reviewSnippets: [Google.VertexAI.GenaiVertexV1ReviewSnippet]? = nil, url: String? = nil) {
            self.name = name
            self.placeId = placeId
            self.reviewSnippets = reviewSnippets
            self.url = url
        }
    }
}
