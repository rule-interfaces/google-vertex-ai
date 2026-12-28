public import Coder
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition: Hashable, Sendable, JSON.Coded {
        public var values: [Coder::Coder.Text<Int64>]?

        public init(values: [Coder::Coder.Text<Int64>]? = nil) {
            self.values = values
        }
    }
}
