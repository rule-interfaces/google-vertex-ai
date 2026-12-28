import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluateInstancesResponse: Hashable, Sendable, JSON.Coded {
        @Named("bleuResults")
        public var bleuResults: Google.VertexAI.GoogleCloudAiplatformV1BleuResults?
        @Named("coherenceResult")
        public var coherenceResult: Google.VertexAI.GoogleCloudAiplatformV1CoherenceResult?
        @Named("cometResult")
        public var cometResult: Google.VertexAI.GoogleCloudAiplatformV1CometResult?
        @Named("exactMatchResults")
        public var exactMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchResults?
        @Named("fluencyResult")
        public var fluencyResult: Google.VertexAI.GoogleCloudAiplatformV1FluencyResult?
        @Named("fulfillmentResult")
        public var fulfillmentResult: Google.VertexAI.GoogleCloudAiplatformV1FulfillmentResult?
        @Named("groundednessResult")
        public var groundednessResult: Google.VertexAI.GoogleCloudAiplatformV1GroundednessResult?
        @Named("metricResults")
        public var metricResults: [Google.VertexAI.GoogleCloudAiplatformV1MetricResult]?
        @Named("metricxResult")
        public var metricxResult: Google.VertexAI.GoogleCloudAiplatformV1MetricxResult?
        @Named("pairwiseMetricResult")
        public var pairwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult?
        @Named("pairwiseQuestionAnsweringQualityResult")
        public var pairwiseQuestionAnsweringQualityResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult?
        @Named("pairwiseSummarizationQualityResult")
        public var pairwiseSummarizationQualityResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityResult?
        @Named("pointwiseMetricResult")
        public var pointwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricResult?
        @Named("questionAnsweringCorrectnessResult")
        public var questionAnsweringCorrectnessResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessResult?
        @Named("questionAnsweringHelpfulnessResult")
        public var questionAnsweringHelpfulnessResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessResult?
        @Named("questionAnsweringQualityResult")
        public var questionAnsweringQualityResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityResult?
        @Named("questionAnsweringRelevanceResult")
        public var questionAnsweringRelevanceResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceResult?
        @Named("rougeResults")
        public var rougeResults: Google.VertexAI.GoogleCloudAiplatformV1RougeResults?
        @Named("rubricBasedInstructionFollowingResult")
        public var rubricBasedInstructionFollowingResult: Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingResult?
        @Named("safetyResult")
        public var safetyResult: Google.VertexAI.GoogleCloudAiplatformV1SafetyResult?
        @Named("summarizationHelpfulnessResult")
        public var summarizationHelpfulnessResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessResult?
        @Named("summarizationQualityResult")
        public var summarizationQualityResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityResult?
        @Named("summarizationVerbosityResult")
        public var summarizationVerbosityResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityResult?
        @Named("toolCallValidResults")
        public var toolCallValidResults: Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidResults?
        @Named("toolNameMatchResults")
        public var toolNameMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchResults?
        @Named("toolParameterKeyMatchResults")
        public var toolParameterKeyMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchResults?
        @Named("toolParameterKvMatchResults")
        public var toolParameterKvMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchResults?
        @Named("trajectoryAnyOrderMatchResults")
        public var trajectoryAnyOrderMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchResults?
        @Named("trajectoryExactMatchResults")
        public var trajectoryExactMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchResults?
        @Named("trajectoryInOrderMatchResults")
        public var trajectoryInOrderMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchResults?
        @Named("trajectoryPrecisionResults")
        public var trajectoryPrecisionResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionResults?
        @Named("trajectoryRecallResults")
        public var trajectoryRecallResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallResults?
        @Named("trajectorySingleToolUseResults")
        public var trajectorySingleToolUseResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseResults?

        @inline(never)
        public init(
            bleuResults: Google.VertexAI.GoogleCloudAiplatformV1BleuResults? = nil,
            coherenceResult: Google.VertexAI.GoogleCloudAiplatformV1CoherenceResult? = nil,
            cometResult: Google.VertexAI.GoogleCloudAiplatformV1CometResult? = nil,
            exactMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchResults? = nil,
            fluencyResult: Google.VertexAI.GoogleCloudAiplatformV1FluencyResult? = nil,
            fulfillmentResult: Google.VertexAI.GoogleCloudAiplatformV1FulfillmentResult? = nil,
            groundednessResult: Google.VertexAI.GoogleCloudAiplatformV1GroundednessResult? = nil,
            metricResults: [Google.VertexAI.GoogleCloudAiplatformV1MetricResult]? = nil,
            metricxResult: Google.VertexAI.GoogleCloudAiplatformV1MetricxResult? = nil,
            pairwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult? = nil,
            pairwiseQuestionAnsweringQualityResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult? = nil,
            pairwiseSummarizationQualityResult: Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityResult? = nil,
            pointwiseMetricResult: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricResult? = nil,
            questionAnsweringCorrectnessResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessResult? = nil,
            questionAnsweringHelpfulnessResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessResult? = nil,
            questionAnsweringQualityResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityResult? = nil,
            questionAnsweringRelevanceResult: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceResult? = nil,
            rougeResults: Google.VertexAI.GoogleCloudAiplatformV1RougeResults? = nil,
            rubricBasedInstructionFollowingResult: Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingResult? = nil,
            safetyResult: Google.VertexAI.GoogleCloudAiplatformV1SafetyResult? = nil,
            summarizationHelpfulnessResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessResult? = nil,
            summarizationQualityResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityResult? = nil,
            summarizationVerbosityResult: Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityResult? = nil,
            toolCallValidResults: Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidResults? = nil,
            toolNameMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchResults? = nil,
            toolParameterKeyMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchResults? = nil,
            toolParameterKvMatchResults: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchResults? = nil,
            trajectoryAnyOrderMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchResults? = nil,
            trajectoryExactMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchResults? = nil,
            trajectoryInOrderMatchResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchResults? = nil,
            trajectoryPrecisionResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionResults? = nil,
            trajectoryRecallResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallResults? = nil,
            trajectorySingleToolUseResults: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseResults? = nil
        ) {
            self.bleuResults = bleuResults
            self.coherenceResult = coherenceResult
            self.cometResult = cometResult
            self.exactMatchResults = exactMatchResults
            self.fluencyResult = fluencyResult
            self.fulfillmentResult = fulfillmentResult
            self.groundednessResult = groundednessResult
            self.metricResults = metricResults
            self.metricxResult = metricxResult
            self.pairwiseMetricResult = pairwiseMetricResult
            self.pairwiseQuestionAnsweringQualityResult = pairwiseQuestionAnsweringQualityResult
            self.pairwiseSummarizationQualityResult = pairwiseSummarizationQualityResult
            self.pointwiseMetricResult = pointwiseMetricResult
            self.questionAnsweringCorrectnessResult = questionAnsweringCorrectnessResult
            self.questionAnsweringHelpfulnessResult = questionAnsweringHelpfulnessResult
            self.questionAnsweringQualityResult = questionAnsweringQualityResult
            self.questionAnsweringRelevanceResult = questionAnsweringRelevanceResult
            self.rougeResults = rougeResults
            self.rubricBasedInstructionFollowingResult = rubricBasedInstructionFollowingResult
            self.safetyResult = safetyResult
            self.summarizationHelpfulnessResult = summarizationHelpfulnessResult
            self.summarizationQualityResult = summarizationQualityResult
            self.summarizationVerbosityResult = summarizationVerbosityResult
            self.toolCallValidResults = toolCallValidResults
            self.toolNameMatchResults = toolNameMatchResults
            self.toolParameterKeyMatchResults = toolParameterKeyMatchResults
            self.toolParameterKvMatchResults = toolParameterKvMatchResults
            self.trajectoryAnyOrderMatchResults = trajectoryAnyOrderMatchResults
            self.trajectoryExactMatchResults = trajectoryExactMatchResults
            self.trajectoryInOrderMatchResults = trajectoryInOrderMatchResults
            self.trajectoryPrecisionResults = trajectoryPrecisionResults
            self.trajectoryRecallResults = trajectoryRecallResults
            self.trajectorySingleToolUseResults = trajectorySingleToolUseResults
        }
    }
}
