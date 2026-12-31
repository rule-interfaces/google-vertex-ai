public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI {
    public struct Path: Sendable {
        package let contract: GoogleVertexAIContracts.API

        public init(_ api: GoogleVertexAIContracts.API) { contract = api }
    }
}

extension Google.VertexAI.Path {
    public func evaluateDataset(
        dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset,
        location: String,
        metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric],
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig,
        fields: String? = nil,
        autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.evaluateDataset(
            GoogleVertexAIContracts.API.Request.EvaluateDatasetQuery(fields: fields),
            GoogleVertexAIContracts.API.Request.EvaluateDataset(dataset: dataset, location: location, metrics: metrics, outputConfig: outputConfig, autoraterConfig: autoraterConfig)
        )
    }

    public func evaluateInstances(
        location: String,
        fields: String? = nil,
        allowCrossRegionModel: Bool? = nil,
        autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil,
        bleuInput: Google.VertexAI.GoogleCloudAiplatformV1BleuInput? = nil,
        coherenceInput: Google.VertexAI.GoogleCloudAiplatformV1CoherenceInput? = nil,
        cometInput: Google.VertexAI.GoogleCloudAiplatformV1CometInput? = nil,
        exactMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchInput? = nil,
        fluencyInput: Google.VertexAI.GoogleCloudAiplatformV1FluencyInput? = nil,
        fulfillmentInput: Google.VertexAI.GoogleCloudAiplatformV1FulfillmentInput? = nil,
        groundednessInput: Google.VertexAI.GoogleCloudAiplatformV1GroundednessInput? = nil,
        instance: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstance? = nil,
        metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]? = nil,
        metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric]? = nil,
        metricxInput: Google.VertexAI.GoogleCloudAiplatformV1MetricxInput? = nil,
        pairwiseMetricInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInput? = nil,
        pairwiseQuestionAnsweringQualityInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityInput? = nil,
        pairwiseSummarizationQualityInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityInput? = nil,
        pointwiseMetricInput: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricInput? = nil,
        questionAnsweringCorrectnessInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessInput? = nil,
        questionAnsweringHelpfulnessInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessInput? = nil,
        questionAnsweringQualityInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityInput? = nil,
        questionAnsweringRelevanceInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceInput? = nil,
        rougeInput: Google.VertexAI.GoogleCloudAiplatformV1RougeInput? = nil,
        rubricBasedInstructionFollowingInput: Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingInput? = nil,
        safetyInput: Google.VertexAI.GoogleCloudAiplatformV1SafetyInput? = nil,
        summarizationHelpfulnessInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessInput? = nil,
        summarizationQualityInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInput? = nil,
        summarizationVerbosityInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityInput? = nil,
        toolCallValidInput: Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidInput? = nil,
        toolNameMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchInput? = nil,
        toolParameterKeyMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchInput? = nil,
        toolParameterKvMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInput? = nil,
        trajectoryAnyOrderMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInput? = nil,
        trajectoryExactMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchInput? = nil,
        trajectoryInOrderMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchInput? = nil,
        trajectoryPrecisionInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionInput? = nil,
        trajectoryRecallInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInput? = nil,
        trajectorySingleToolUseInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInput? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluateInstancesResponse {
        try await self.contract.evaluateInstances(
            GoogleVertexAIContracts.API.Request.EvaluateInstancesQuery(fields: fields),
            GoogleVertexAIContracts.API.Request.EvaluateInstances(
                location: location,
                allowCrossRegionModel: allowCrossRegionModel,
                autoraterConfig: autoraterConfig,
                bleuInput: bleuInput,
                coherenceInput: coherenceInput,
                cometInput: cometInput,
                exactMatchInput: exactMatchInput,
                fluencyInput: fluencyInput,
                fulfillmentInput: fulfillmentInput,
                groundednessInput: groundednessInput,
                instance: instance,
                metricSources: metricSources,
                metrics: metrics,
                metricxInput: metricxInput,
                pairwiseMetricInput: pairwiseMetricInput,
                pairwiseQuestionAnsweringQualityInput: pairwiseQuestionAnsweringQualityInput,
                pairwiseSummarizationQualityInput: pairwiseSummarizationQualityInput,
                pointwiseMetricInput: pointwiseMetricInput,
                questionAnsweringCorrectnessInput: questionAnsweringCorrectnessInput,
                questionAnsweringHelpfulnessInput: questionAnsweringHelpfulnessInput,
                questionAnsweringQualityInput: questionAnsweringQualityInput,
                questionAnsweringRelevanceInput: questionAnsweringRelevanceInput,
                rougeInput: rougeInput,
                rubricBasedInstructionFollowingInput: rubricBasedInstructionFollowingInput,
                safetyInput: safetyInput,
                summarizationHelpfulnessInput: summarizationHelpfulnessInput,
                summarizationQualityInput: summarizationQualityInput,
                summarizationVerbosityInput: summarizationVerbosityInput,
                toolCallValidInput: toolCallValidInput,
                toolNameMatchInput: toolNameMatchInput,
                toolParameterKeyMatchInput: toolParameterKeyMatchInput,
                toolParameterKvMatchInput: toolParameterKvMatchInput,
                trajectoryAnyOrderMatchInput: trajectoryAnyOrderMatchInput,
                trajectoryExactMatchInput: trajectoryExactMatchInput,
                trajectoryInOrderMatchInput: trajectoryInOrderMatchInput,
                trajectoryPrecisionInput: trajectoryPrecisionInput,
                trajectoryRecallInput: trajectoryRecallInput,
                trajectorySingleToolUseInput: trajectorySingleToolUseInput
            )
        )
    }

    public func generateInstanceRubrics(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        location: String,
        fields: String? = nil,
        agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig? = nil,
        allowCrossRegionModel: Bool? = nil,
        metricResourceName: String? = nil,
        predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
        rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateInstanceRubricsResponse {
        try await self.contract.generateInstanceRubrics(
            GoogleVertexAIContracts.API.Request.GenerateInstanceRubricsQuery(fields: fields),
            GoogleVertexAIContracts.API.Request.GenerateInstanceRubrics(
                contents: contents,
                location: location,
                agentConfig: agentConfig,
                allowCrossRegionModel: allowCrossRegionModel,
                metricResourceName: metricResourceName,
                predefinedRubricGenerationSpec: predefinedRubricGenerationSpec,
                rubricGenerationSpec: rubricGenerationSpec
            )
        )
    }
}
