public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateContentResponse: Hashable, Sendable, JSON.Coded {
        public var candidates: [Google.VertexAI.GoogleCloudAiplatformV1Candidate]?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("modelVersion")
        public var modelVersion: String?
        @Named("promptFeedback")
        public var promptFeedback: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback?
        @Named("responseId")
        public var responseId: String?
        @Named("usageMetadata")
        public var usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata?

        public init(
            candidates: [Google.VertexAI.GoogleCloudAiplatformV1Candidate]? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modelVersion: String? = nil,
            promptFeedback: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback? = nil,
            responseId: String? = nil,
            usageMetadata: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata? = nil
        ) {
            self.candidates = candidates
            self.createTime = createTime
            self.modelVersion = modelVersion
            self.promptFeedback = promptFeedback
            self.responseId = responseId
            self.usageMetadata = usageMetadata
        }
    }
}
