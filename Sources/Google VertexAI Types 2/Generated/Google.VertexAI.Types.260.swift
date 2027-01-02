import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TimestampSplit: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("testFraction")
        public var testFraction: Google.ProtocolBuffers.Floating?
        @Named("trainingFraction")
        public var trainingFraction: Google.ProtocolBuffers.Floating?
        @Named("validationFraction")
        public var validationFraction: Google.ProtocolBuffers.Floating?

        public init(
            key: String? = nil,
            testFraction: Google.ProtocolBuffers.Floating? = nil,
            trainingFraction: Google.ProtocolBuffers.Floating? = nil,
            validationFraction: Google.ProtocolBuffers.Floating? = nil
        ) {
            self.key = key
            self.testFraction = testFraction
            self.trainingFraction = trainingFraction
            self.validationFraction = validationFraction
        }
    }
}
