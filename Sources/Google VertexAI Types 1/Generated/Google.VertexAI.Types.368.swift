public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition: Hashable, Sendable, JSON.Coded {
        public var values: [Double]?

        public init(values: [Double]? = nil) {
            self.values = values
        }
    }
}
