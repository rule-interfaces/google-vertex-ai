public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResponseFormat: Hashable, Sendable, JSON.Coded {
        public var audio: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat?
        public var image: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat?
        public var text: Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat?
        public var video: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat?

        public init(
            audio: Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat? = nil,
            image: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat? = nil,
            text: Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat? = nil,
            video: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat? = nil
        ) {
            self.audio = audio
            self.image = image
            self.text = text
            self.video = video
        }
    }
}
