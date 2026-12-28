import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: Double?
        public var values: [Double]?

        public init(defaultValue: Double? = nil, values: [Double]? = nil) {
            self.defaultValue = defaultValue
            self.values = values
        }
    }
}
