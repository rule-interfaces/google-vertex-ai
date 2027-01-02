import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1Value: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("contentValue")
        public var contentValue: Google.VertexAI.GenaiVertexV1Content?
        @Named("listValue")
        public var listValue: Google.VertexAI.GenaiVertexV1ListValue?
        @Named("nullValue")
        public var nullValue: String?
        @Named("numberValue")
        public var numberValue: Google.ProtocolBuffers.Floating?
        @Named("stringValue")
        public var stringValue: String?
        @Named("structValue")
        public var structValue: Google.VertexAI.GenaiVertexV1Struct?

        @inline(never)
        public init(
            boolValue: Bool? = nil,
            contentValue: Google.VertexAI.GenaiVertexV1Content? = nil,
            listValue: Google.VertexAI.GenaiVertexV1ListValue? = nil,
            nullValue: String? = nil,
            numberValue: Google.ProtocolBuffers.Floating? = nil,
            stringValue: String? = nil,
            structValue: Google.VertexAI.GenaiVertexV1Struct? = nil
        ) {
            self.boolValue = boolValue
            self.contentValue = contentValue
            self.listValue = listValue
            self.nullValue = nullValue
            self.numberValue = numberValue
            self.stringValue = stringValue
            self.structValue = structValue
        }
    }
}
