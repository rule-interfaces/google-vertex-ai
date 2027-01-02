import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportFilterSplit: Hashable, Sendable, JSON.Coded {
        @Named("testFilter")
        public var testFilter: String?
        @Named("trainingFilter")
        public var trainingFilter: String?
        @Named("validationFilter")
        public var validationFilter: String?

        public init(testFilter: String? = nil, trainingFilter: String? = nil, validationFilter: String? = nil) {
            self.testFilter = testFilter
            self.trainingFilter = trainingFilter
            self.validationFilter = validationFilter
        }
    }
}
