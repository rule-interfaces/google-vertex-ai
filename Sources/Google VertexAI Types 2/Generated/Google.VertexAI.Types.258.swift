import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TimestampSplit: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("testFraction")
        public var testFraction: Double?
        @Named("trainingFraction")
        public var trainingFraction: Double?
        @Named("validationFraction")
        public var validationFraction: Double?

        public init(key: String? = nil, testFraction: Double? = nil, trainingFraction: Double? = nil, validationFraction: Double? = nil) {
            self.key = key
            self.testFraction = testFraction
            self.trainingFraction = trainingFraction
            self.validationFraction = validationFraction
        }
    }
}
