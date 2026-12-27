import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig: Hashable, Sendable, JSON.Coded {
        @Named("explanationConfig")
        public var explanationConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfig?
        @Named("predictionDriftDetectionConfig")
        public var predictionDriftDetectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfig?
        @Named("trainingDataset")
        public var trainingDataset: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingDataset?
        @Named("trainingPredictionSkewDetectionConfig")
        public var trainingPredictionSkewDetectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfig?

        public init(
            explanationConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfig? = nil,
            predictionDriftDetectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfig? = nil,
            trainingDataset: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingDataset? = nil,
            trainingPredictionSkewDetectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfig? = nil
        ) {
            self.explanationConfig = explanationConfig
            self.predictionDriftDetectionConfig = predictionDriftDetectionConfig
            self.trainingDataset = trainingDataset
            self.trainingPredictionSkewDetectionConfig = trainingPredictionSkewDetectionConfig
        }
    }
}
