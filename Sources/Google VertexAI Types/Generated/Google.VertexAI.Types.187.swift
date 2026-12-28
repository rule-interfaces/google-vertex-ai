import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SharePointSources: Hashable, Sendable, JSON.Coded {
        @Named("sharePointSources")
        public var sharePointSources: [Google.VertexAI.GoogleCloudAiplatformV1SharePointSourcesSharePointSource]?

        public init(sharePointSources: [Google.VertexAI.GoogleCloudAiplatformV1SharePointSourcesSharePointSource]? = nil) {
            self.sharePointSources = sharePointSources
        }
    }
}
