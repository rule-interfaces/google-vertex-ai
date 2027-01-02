import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecValue: Hashable, Sendable, JSON.Coded {
        @Named("floatValue")
        public var floatValue: Google.ProtocolBuffers.Floating?
        @Named("stringValue")
        public var stringValue: String?

        public init(floatValue: Google.ProtocolBuffers.Floating? = nil, stringValue: String? = nil) {
            self.floatValue = floatValue
            self.stringValue = stringValue
        }
    }
}
