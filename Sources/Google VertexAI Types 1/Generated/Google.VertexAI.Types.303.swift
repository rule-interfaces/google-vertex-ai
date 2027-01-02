public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: Coder::Coder.Text<Int64>?
        @Named("maxValue")
        public var maxValue: Coder::Coder.Text<Int64>?
        @Named("minValue")
        public var minValue: Coder::Coder.Text<Int64>?

        public init(defaultValue: Coder::Coder.Text<Int64>? = nil, maxValue: Coder::Coder.Text<Int64>? = nil, minValue: Coder::Coder.Text<Int64>? = nil) {
            self.defaultValue = defaultValue
            self.maxValue = maxValue
            self.minValue = minValue
        }
    }
}
