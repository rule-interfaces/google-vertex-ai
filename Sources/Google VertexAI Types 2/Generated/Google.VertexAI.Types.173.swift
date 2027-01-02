import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateUserScenariosResponse: Hashable, Sendable, JSON.Coded {
        @Named("userScenarios")
        public var userScenarios: [Google.VertexAI.GoogleCloudAiplatformV1UserScenario]?

        public init(userScenarios: [Google.VertexAI.GoogleCloudAiplatformV1UserScenario]? = nil) {
            self.userScenarios = userScenarios
        }
    }
}
