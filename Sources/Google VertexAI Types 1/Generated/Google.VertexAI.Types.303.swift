import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: Double?
        @Named("maxValue")
        public var maxValue: Double?
        @Named("minValue")
        public var minValue: Double?

        public init(defaultValue: Double? = nil, maxValue: Double? = nil, minValue: Double? = nil) {
            self.defaultValue = defaultValue
            self.maxValue = maxValue
            self.minValue = minValue
        }
    }
}
