import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadTensorboardUsageResponse: Hashable, Sendable, JSON.Coded {
        @Named("monthlyUsageData")
        public var monthlyUsageData: [String: Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerMonthUsageData]?

        public init(monthlyUsageData: [String: Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerMonthUsageData]? = nil) {
            self.monthlyUsageData = monthlyUsageData
        }
    }
}
