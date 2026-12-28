import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ModelInteraction: Hashable, Sendable, JSON.Coded {
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GenaiVertexV1GenerationConfig?
        public var model: String?

        public init(generationConfig: Google.VertexAI.GenaiVertexV1GenerationConfig? = nil, model: String? = nil) {
            self.generationConfig = generationConfig
            self.model = model
        }
    }
}
