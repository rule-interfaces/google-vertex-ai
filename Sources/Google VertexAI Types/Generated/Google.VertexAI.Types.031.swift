public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Content: Hashable, Sendable, JSON.Coded {
        public var audio: Google.VertexAI.GenaiVertexV1AudioContent?
        public var document: Google.VertexAI.GenaiVertexV1DocumentContent?
        public var image: Google.VertexAI.GenaiVertexV1ImageContent?
        public var text: Google.VertexAI.GenaiVertexV1TextContent?
        public var video: Google.VertexAI.GenaiVertexV1VideoContent?

        public init(
            audio: Google.VertexAI.GenaiVertexV1AudioContent? = nil,
            document: Google.VertexAI.GenaiVertexV1DocumentContent? = nil,
            image: Google.VertexAI.GenaiVertexV1ImageContent? = nil,
            text: Google.VertexAI.GenaiVertexV1TextContent? = nil,
            video: Google.VertexAI.GenaiVertexV1VideoContent? = nil
        ) {
            self.audio = audio
            self.document = document
            self.image = image
            self.text = text
            self.video = video
        }
    }
}
