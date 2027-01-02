import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportFractionSplit: Hashable, Sendable, JSON.Coded {
        @Named("testFraction")
        public var testFraction: Google.ProtocolBuffers.Floating?
        @Named("trainingFraction")
        public var trainingFraction: Google.ProtocolBuffers.Floating?
        @Named("validationFraction")
        public var validationFraction: Google.ProtocolBuffers.Floating?

        public init(testFraction: Google.ProtocolBuffers.Floating? = nil, trainingFraction: Google.ProtocolBuffers.Floating? = nil, validationFraction: Google.ProtocolBuffers.Floating? = nil) {
            self.testFraction = testFraction
            self.trainingFraction = trainingFraction
            self.validationFraction = validationFraction
        }
    }
}
