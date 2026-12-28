import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerMonthUsageData: Hashable, Sendable, JSON.Coded {
        @Named("userUsageData")
        public var userUsageData: [Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerUserUsageData]?

        public init(userUsageData: [Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerUserUsageData]? = nil) {
            self.userUsageData = userUsageData
        }
    }
}
