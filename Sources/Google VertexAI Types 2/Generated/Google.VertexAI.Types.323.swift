import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfig: Hashable, Sendable, JSON.Coded {
        @Named("enableFeatureAttributes")
        public var enableFeatureAttributes: Bool?
        @Named("explanationBaseline")
        public var explanationBaseline: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline?

        public init(enableFeatureAttributes: Bool? = nil, explanationBaseline: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline? = nil) {
            self.enableFeatureAttributes = enableFeatureAttributes
            self.explanationBaseline = explanationBaseline
        }
    }
}
