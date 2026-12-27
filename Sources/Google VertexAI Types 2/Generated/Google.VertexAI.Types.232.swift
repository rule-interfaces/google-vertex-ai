public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecStudyStoppingConfig: Hashable, Sendable, JSON.Coded {
        @Named("maxDurationNoProgress")
        public var maxDurationNoProgress: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("maxNumTrials")
        public var maxNumTrials: Int32?
        @Named("maxNumTrialsNoProgress")
        public var maxNumTrialsNoProgress: Int32?
        @Named("maximumRuntimeConstraint")
        public var maximumRuntimeConstraint: Google.VertexAI.GoogleCloudAiplatformV1StudyTimeConstraint?
        @Named("minNumTrials")
        public var minNumTrials: Int32?
        @Named("minimumRuntimeConstraint")
        public var minimumRuntimeConstraint: Google.VertexAI.GoogleCloudAiplatformV1StudyTimeConstraint?
        @Named("shouldStopAsap")
        public var shouldStopAsap: Bool?

        public init(
            maxDurationNoProgress: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            maxNumTrials: Int32? = nil,
            maxNumTrialsNoProgress: Int32? = nil,
            maximumRuntimeConstraint: Google.VertexAI.GoogleCloudAiplatformV1StudyTimeConstraint? = nil,
            minNumTrials: Int32? = nil,
            minimumRuntimeConstraint: Google.VertexAI.GoogleCloudAiplatformV1StudyTimeConstraint? = nil,
            shouldStopAsap: Bool? = nil
        ) {
            self.maxDurationNoProgress = maxDurationNoProgress
            self.maxNumTrials = maxNumTrials
            self.maxNumTrialsNoProgress = maxNumTrialsNoProgress
            self.maximumRuntimeConstraint = maximumRuntimeConstraint
            self.minNumTrials = minNumTrials
            self.minimumRuntimeConstraint = minimumRuntimeConstraint
            self.shouldStopAsap = shouldStopAsap
        }
    }
}
