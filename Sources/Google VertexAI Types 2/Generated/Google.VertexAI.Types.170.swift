public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UserScenarioGenerationConfig: Hashable, Sendable, JSON.Coded {
        @Named("environmentData")
        public var environmentData: String?
        @Named("modelName")
        public var modelName: String?
        @Named("simulationInstruction")
        public var simulationInstruction: String?
        @Named("userScenarioCount")
        public var userScenarioCount: Coder::Coder.Text<Int64>?

        public init(environmentData: String? = nil, modelName: String? = nil, simulationInstruction: String? = nil, userScenarioCount: Coder::Coder.Text<Int64>? = nil) {
            self.environmentData = environmentData
            self.modelName = modelName
            self.simulationInstruction = simulationInstruction
            self.userScenarioCount = userScenarioCount
        }
    }
}
