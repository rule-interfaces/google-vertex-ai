public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Value: Hashable, Sendable, JSON.Coded {
        @Named("doubleValue")
        public var doubleValue: Google.ProtocolBuffers.Floating?
        @Named("intValue")
        public var intValue: Coder::Coder.Text<Int64>?
        @Named("stringValue")
        public var stringValue: String?

        public init(doubleValue: Google.ProtocolBuffers.Floating? = nil, intValue: Coder::Coder.Text<Int64>? = nil, stringValue: String? = nil) {
            self.doubleValue = doubleValue
            self.intValue = intValue
            self.stringValue = stringValue
        }
    }
}
