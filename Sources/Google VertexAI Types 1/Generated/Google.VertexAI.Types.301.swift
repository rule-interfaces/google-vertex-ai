import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: Google.ProtocolBuffers.Floating?
        public var values: [Google.ProtocolBuffers.Floating]?

        public init(defaultValue: Google.ProtocolBuffers.Floating? = nil, values: [Google.ProtocolBuffers.Floating]? = nil) {
            self.defaultValue = defaultValue
            self.values = values
        }
    }
}
