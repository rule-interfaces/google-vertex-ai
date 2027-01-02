public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureValue: Hashable, Sendable, JSON.Coded {
        @Named("boolArrayValue")
        public var boolArrayValue: Google.VertexAI.GoogleCloudAiplatformV1BoolArray?
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("bytesValue")
        public var bytesValue: IETF.RFC.`4648`.Base64.Bytes?
        @Named("doubleArrayValue")
        public var doubleArrayValue: Google.VertexAI.GoogleCloudAiplatformV1DoubleArray?
        @Named("doubleValue")
        public var doubleValue: Google.ProtocolBuffers.Floating?
        @Named("int64ArrayValue")
        public var int64ArrayValue: Google.VertexAI.GoogleCloudAiplatformV1Int64Array?
        @Named("int64Value")
        public var int64Value: Coder::Coder.Text<Int64>?
        public var metadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueMetadata?
        @Named("stringArrayValue")
        public var stringArrayValue: Google.VertexAI.GoogleCloudAiplatformV1StringArray?
        @Named("stringValue")
        public var stringValue: String?
        @Named("structValue")
        public var structValue: Google.VertexAI.GoogleCloudAiplatformV1StructValue?

        public init(
            boolArrayValue: Google.VertexAI.GoogleCloudAiplatformV1BoolArray? = nil,
            boolValue: Bool? = nil,
            bytesValue: IETF.RFC.`4648`.Base64.Bytes? = nil,
            doubleArrayValue: Google.VertexAI.GoogleCloudAiplatformV1DoubleArray? = nil,
            doubleValue: Google.ProtocolBuffers.Floating? = nil,
            int64ArrayValue: Google.VertexAI.GoogleCloudAiplatformV1Int64Array? = nil,
            int64Value: Coder::Coder.Text<Int64>? = nil,
            metadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureValueMetadata? = nil,
            stringArrayValue: Google.VertexAI.GoogleCloudAiplatformV1StringArray? = nil,
            stringValue: String? = nil,
            structValue: Google.VertexAI.GoogleCloudAiplatformV1StructValue? = nil
        ) {
            self.boolArrayValue = boolArrayValue
            self.boolValue = boolValue
            self.bytesValue = bytesValue
            self.doubleArrayValue = doubleArrayValue
            self.doubleValue = doubleValue
            self.int64ArrayValue = int64ArrayValue
            self.int64Value = int64Value
            self.metadata = metadata
            self.stringArrayValue = stringArrayValue
            self.stringValue = stringValue
            self.structValue = structValue
        }
    }
}
