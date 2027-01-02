import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingChunkMaps: Hashable, Sendable, JSON.Coded {
        @Named("placeAnswerSources")
        public var placeAnswerSources: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSources?
        @Named("placeId")
        public var placeId: String?
        public var route: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsRoute?
        public var text: String?
        public var title: String?
        public var uri: String?

        public init(
            placeAnswerSources: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSources? = nil,
            placeId: String? = nil,
            route: Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsRoute? = nil,
            text: String? = nil,
            title: String? = nil,
            uri: String? = nil
        ) {
            self.placeAnswerSources = placeAnswerSources
            self.placeId = placeId
            self.route = route
            self.text = text
            self.title = title
            self.uri = uri
        }
    }
}
