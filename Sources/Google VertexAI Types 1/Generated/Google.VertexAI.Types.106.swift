import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportFractionSplit: Hashable, Sendable, JSON.Coded {
        @Named("testFraction")
        public var testFraction: Double?
        @Named("trainingFraction")
        public var trainingFraction: Double?
        @Named("validationFraction")
        public var validationFraction: Double?

        public init(testFraction: Double? = nil, trainingFraction: Double? = nil, validationFraction: Double? = nil) {
            self.testFraction = testFraction
            self.trainingFraction = trainingFraction
            self.validationFraction = validationFraction
        }
    }
}
