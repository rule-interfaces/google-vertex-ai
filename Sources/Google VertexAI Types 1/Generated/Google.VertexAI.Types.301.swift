import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultValue")
        public var defaultValue: String?
        public var values: [String]?

        public init(defaultValue: String? = nil, values: [String]? = nil) {
            self.defaultValue = defaultValue
            self.values = values
        }
    }
}
