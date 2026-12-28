import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ToolGoogleSearchSearchTypes: Hashable, Sendable, JSON.Coded {
        @Named("imageSearch")
        public var imageSearch: JSON?
        @Named("webSearch")
        public var webSearch: JSON?

        public init(imageSearch: JSON? = nil, webSearch: JSON? = nil) {
            self.imageSearch = imageSearch
            self.webSearch = webSearch
        }
    }
}
