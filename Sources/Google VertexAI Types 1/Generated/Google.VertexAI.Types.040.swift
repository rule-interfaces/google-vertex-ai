public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MemoryMetadataValue: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("doubleValue")
        public var doubleValue: Google.ProtocolBuffers.Floating?
        @Named("stringValue")
        public var stringValue: String?
        @Named("timestampValue")
        public var timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(boolValue: Bool? = nil, doubleValue: Google.ProtocolBuffers.Floating? = nil, stringValue: String? = nil, timestampValue: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.boolValue = boolValue
            self.doubleValue = doubleValue
            self.stringValue = stringValue
            self.timestampValue = timestampValue
        }
    }
}
