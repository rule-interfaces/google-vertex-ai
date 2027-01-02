public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition: Hashable, Sendable, JSON.Coded {
        public var values: [String]?

        public init(values: [String]? = nil) {
            self.values = values
        }
    }
}
