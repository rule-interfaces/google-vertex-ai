import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig: Hashable, Sendable, JSON.Coded {
        @Named("excludedFields")
        public var excludedFields: [String]?
        @Named("includedFields")
        public var includedFields: [String]?
        @Named("instanceType")
        public var instanceType: String?
        @Named("keyField")
        public var keyField: String?

        public init(excludedFields: [String]? = nil, includedFields: [String]? = nil, instanceType: String? = nil, keyField: String? = nil) {
            self.excludedFields = excludedFields
            self.includedFields = includedFields
            self.instanceType = instanceType
            self.keyField = keyField
        }
    }
}
