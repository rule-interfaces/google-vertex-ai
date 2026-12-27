import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ResponseFormat: Hashable, Sendable, JSON.Coded {
        public var audio: Google.VertexAI.GenaiVertexV1AudioResponseFormat?
        public var image: Google.VertexAI.GenaiVertexV1ImageResponseFormat?
        @Named("structValue")
        public var structValue: Google.VertexAI.GenaiVertexV1Struct?
        public var text: Google.VertexAI.GenaiVertexV1TextResponseFormat?
        public var video: Google.VertexAI.GenaiVertexV1VideoResponseFormat?

        public init(
            audio: Google.VertexAI.GenaiVertexV1AudioResponseFormat? = nil,
            image: Google.VertexAI.GenaiVertexV1ImageResponseFormat? = nil,
            structValue: Google.VertexAI.GenaiVertexV1Struct? = nil,
            text: Google.VertexAI.GenaiVertexV1TextResponseFormat? = nil,
            video: Google.VertexAI.GenaiVertexV1VideoResponseFormat? = nil
        ) {
            self.audio = audio
            self.image = image
            self.structValue = structValue
            self.text = text
            self.video = video
        }
    }
}
