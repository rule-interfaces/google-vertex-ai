import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecValue: Hashable, Sendable, JSON.Coded {
        @Named("floatValue")
        public var floatValue: Double?
        @Named("stringValue")
        public var stringValue: String?

        public init(floatValue: Double? = nil, stringValue: String? = nil) {
            self.floatValue = floatValue
            self.stringValue = stringValue
        }
    }
}
