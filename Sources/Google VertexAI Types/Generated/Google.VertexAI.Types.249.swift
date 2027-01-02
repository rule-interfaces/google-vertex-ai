import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInstance: Hashable, Sendable, JSON.Coded {
        @Named("predictedTrajectory")
        public var predictedTrajectory: Google.VertexAI.GoogleCloudAiplatformV1Trajectory?
        @Named("referenceTrajectory")
        public var referenceTrajectory: Google.VertexAI.GoogleCloudAiplatformV1Trajectory?

        public init(predictedTrajectory: Google.VertexAI.GoogleCloudAiplatformV1Trajectory? = nil, referenceTrajectory: Google.VertexAI.GoogleCloudAiplatformV1Trajectory? = nil) {
            self.predictedTrajectory = predictedTrajectory
            self.referenceTrajectory = referenceTrajectory
        }
    }
}
