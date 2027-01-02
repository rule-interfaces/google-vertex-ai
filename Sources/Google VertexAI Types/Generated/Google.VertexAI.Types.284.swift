import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec: Hashable, Sendable, JSON.Coded {
        public var frequency: Int32?
        @Named("maxParallelTrialCount")
        public var maxParallelTrialCount: Int32?
        @Named("trainTrialJobSpec")
        public var trainTrialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec?

        public init(frequency: Int32? = nil, maxParallelTrialCount: Int32? = nil, trainTrialJobSpec: Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec? = nil) {
            self.frequency = frequency
            self.maxParallelTrialCount = maxParallelTrialCount
            self.trainTrialJobSpec = trainTrialJobSpec
        }
    }
}
