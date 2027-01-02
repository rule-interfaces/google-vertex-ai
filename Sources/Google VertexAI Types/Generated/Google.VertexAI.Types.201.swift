import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricGroup: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("groupId")
        public var groupId: String?
        public var rubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]?

        public init(displayName: String? = nil, groupId: String? = nil, rubrics: [Google.VertexAI.GoogleCloudAiplatformV1Rubric]? = nil) {
            self.displayName = displayName
            self.groupId = groupId
            self.rubrics = rubrics
        }
    }
}
