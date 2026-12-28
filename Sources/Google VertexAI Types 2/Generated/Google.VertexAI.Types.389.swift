public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ThresholdConfig: Hashable, Sendable, JSON.Coded {
        public var value: Double?

        public init(value: Double? = nil) {
            self.value = value
        }
    }
}
