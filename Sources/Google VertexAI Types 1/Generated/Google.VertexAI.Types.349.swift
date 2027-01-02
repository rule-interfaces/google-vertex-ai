import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PartialArg: Hashable, Sendable, JSON.Coded {
        @Named("boolValue")
        public var boolValue: Bool?
        @Named("jsonPath")
        public var jsonPath: String?
        @Named("nullValue")
        public var nullValue: String?
        @Named("numberValue")
        public var numberValue: Google.ProtocolBuffers.Floating?
        @Named("stringValue")
        public var stringValue: String?
        @Named("willContinue")
        public var willContinue: Bool?

        public init(
            boolValue: Bool? = nil,
            jsonPath: String? = nil,
            nullValue: String? = nil,
            numberValue: Google.ProtocolBuffers.Floating? = nil,
            stringValue: String? = nil,
            willContinue: Bool? = nil
        ) {
            self.boolValue = boolValue
            self.jsonPath = jsonPath
            self.nullValue = nullValue
            self.numberValue = numberValue
            self.stringValue = stringValue
            self.willContinue = willContinue
        }
    }
}
