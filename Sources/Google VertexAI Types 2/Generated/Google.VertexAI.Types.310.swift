public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1AudioContentAudioMediaProcessing: Hashable, Sendable, JSON.Coded {
        public var `static`: Google.VertexAI.GenaiVertexV1AudioContentAudioStaticMediaProcessing?

        public init(static: Google.VertexAI.GenaiVertexV1AudioContentAudioStaticMediaProcessing? = nil) {
            self.`static` = `static`
        }
    }
}
