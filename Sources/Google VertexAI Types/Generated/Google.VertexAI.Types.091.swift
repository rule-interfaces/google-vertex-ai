import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String?
        @Named("objectiveConfig")
        public var objectiveConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig?

        public init(deployedModelId: String? = nil, objectiveConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig? = nil) {
            self.deployedModelId = deployedModelId
            self.objectiveConfig = objectiveConfig
        }
    }
}
