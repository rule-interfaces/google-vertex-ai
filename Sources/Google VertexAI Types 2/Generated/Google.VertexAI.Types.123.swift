import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrialParameter: Hashable, Sendable, JSON.Coded {
        @Named("parameterId")
        public var parameterId: String?
        public var value: JSON?

        public init(parameterId: String? = nil, value: JSON? = nil) {
            self.parameterId = parameterId
            self.value = value
        }
    }
}
