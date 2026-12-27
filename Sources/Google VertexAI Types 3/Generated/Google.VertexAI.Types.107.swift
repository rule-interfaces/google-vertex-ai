import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NasJobOutput: Hashable, Sendable, JSON.Coded {
        @Named("multiTrialJobOutput")
        public var multiTrialJobOutput: Google.VertexAI.GoogleCloudAiplatformV1NasJobOutputMultiTrialJobOutput?

        public init(multiTrialJobOutput: Google.VertexAI.GoogleCloudAiplatformV1NasJobOutputMultiTrialJobOutput? = nil) {
            self.multiTrialJobOutput = multiTrialJobOutput
        }
    }
}
