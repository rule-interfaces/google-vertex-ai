import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: Google.ProtocolBuffers.Floating?
        @Named("maxValue")
        public var maxValue: Google.ProtocolBuffers.Floating?
        @Named("minValue")
        public var minValue: Google.ProtocolBuffers.Floating?

        public init(defaultValue: Google.ProtocolBuffers.Floating? = nil, maxValue: Google.ProtocolBuffers.Floating? = nil, minValue: Google.ProtocolBuffers.Floating? = nil) {
            self.defaultValue = defaultValue
            self.maxValue = maxValue
            self.minValue = minValue
        }
    }
}
