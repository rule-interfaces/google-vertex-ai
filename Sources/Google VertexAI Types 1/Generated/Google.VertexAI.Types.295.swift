import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationRunInferenceConfigSessionInput: Hashable, Sendable, JSON.Coded {
        public var parameters: [String: String]?
        @Named("sessionState")
        public var sessionState: [String: JSON]?
        @Named("userId")
        public var userId: String?

        public init(parameters: [String: String]? = nil, sessionState: [String: JSON]? = nil, userId: String? = nil) {
            self.parameters = parameters
            self.sessionState = sessionState
            self.userId = userId
        }
    }
}
