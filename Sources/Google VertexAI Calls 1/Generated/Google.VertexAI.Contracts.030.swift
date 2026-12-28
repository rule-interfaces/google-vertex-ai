import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project {
    public struct Location: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project {
    public func location(_ locationId: String) -> Google.VertexAI.Path.Project.Location { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location {
    public func askContexts(
        query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AskContextsResponse {
        try await self.contract.projects.locations.askContexts(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.AskContexts(query: query, tools: tools)
        )
    }

    public func asyncRetrieveContexts(
        query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.asyncRetrieveContexts(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContexts(query: query, tools: tools)
        )
    }

    public func augmentPrompt(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        model: Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptRequestModel? = nil,
        vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptResponse {
        try await self.contract.projects.locations.augmentPrompt(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPrompt(contents: contents, model: model, vertexRagStore: vertexRagStore)
        )
    }

    public func corroborateContent(
        content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        facts: [Google.VertexAI.GoogleCloudAiplatformV1Fact]? = nil,
        parameters: Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentRequestParameters? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentResponse {
        try await self.contract.projects.locations.corroborateContent(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContent(content: content, facts: facts, parameters: parameters)
        )
    }

    public func deploy(
        deployConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestDeployConfig? = nil,
        endpointConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestEndpointConfig? = nil,
        huggingFaceModelId: String? = nil,
        modelConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestModelConfig? = nil,
        publisherModelName: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.deploy(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.deployRequest(deployConfig: deployConfig, endpointConfig: endpointConfig, huggingFaceModelId: huggingFaceModelId, modelConfig: modelConfig, publisherModelName: publisherModelName)
        )
    }

    @inline(never)
    private static func deployRequest(
        deployConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestDeployConfig? = nil,
        endpointConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestEndpointConfig? = nil,
        huggingFaceModelId: String? = nil,
        modelConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestModelConfig? = nil,
        publisherModelName: String? = nil
    ) -> GoogleVertexAIContracts9.Projects.Locations.Request.Deploy {
        GoogleVertexAIContracts9.Projects.Locations.Request.Deploy(
            deployConfig: deployConfig,
            endpointConfig: endpointConfig,
            huggingFaceModelId: huggingFaceModelId,
            modelConfig: modelConfig,
            publisherModelName: publisherModelName
        )
    }

    public func evaluateDataset(
        dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset,
        location: String,
        metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric],
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig,
        autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.evaluateDataset(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.evaluateDatasetRequest(dataset: dataset, location: location, metrics: metrics, outputConfig: outputConfig, autoraterConfig: autoraterConfig)
        )
    }

    @inline(never)
    private static func evaluateDatasetRequest(
        dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset,
        location: String,
        metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric],
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig,
        autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil
    ) -> GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDataset {
        GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDataset(dataset: dataset, location: location, metrics: metrics, outputConfig: outputConfig, autoraterConfig: autoraterConfig)
    }

    public func evaluateInstances(
        location: String,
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
        try await self.contract.projects.locations.evaluateInstances(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.evaluateInstancesRequest(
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

    @inline(never)
    private static func evaluateInstancesRequest(
        location: String,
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
    ) -> GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstances {
        GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstances(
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
    }

    public func generateInstanceRubrics(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        location: String,
        agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig? = nil,
        allowCrossRegionModel: Bool? = nil,
        metricResourceName: String? = nil,
        predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
        rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateInstanceRubricsResponse {
        try await self.contract.projects.locations.generateInstanceRubrics(
            projectId: self.projectId,
            locationId: self.locationId,
            Self.generateInstanceRubricsRequest(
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

    @inline(never)
    private static func generateInstanceRubricsRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        location: String,
        agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig? = nil,
        allowCrossRegionModel: Bool? = nil,
        metricResourceName: String? = nil,
        predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
        rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec? = nil
    ) -> GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubrics {
        GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubrics(
            contents: contents,
            location: location,
            agentConfig: agentConfig,
            allowCrossRegionModel: allowCrossRegionModel,
            metricResourceName: metricResourceName,
            predefinedRubricGenerationSpec: predefinedRubricGenerationSpec,
            rubricGenerationSpec: rubricGenerationSpec
        )
    }

    public func generateLossClusters(
        configs: [Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig],
        evaluationSet: String? = nil,
        inlineResults: Google.VertexAI.GoogleCloudAiplatformV1GenerateLossClustersRequestEvaluationResultList? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.generateLossClusters(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClusters(configs: configs, evaluationSet: evaluationSet, inlineResults: inlineResults)
        )
    }

    public func generateSyntheticData(
        count: Int32,
        outputFieldSpecs: [Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec],
        examples: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample]? = nil,
        taskDescription: Google.VertexAI.GoogleCloudAiplatformV1TaskDescriptionStrategy? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateSyntheticDataResponse {
        try await self.contract.projects.locations.generateSyntheticData(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticData(count: count, outputFieldSpecs: outputFieldSpecs, examples: examples, taskDescription: taskDescription)
        )
    }

    public func generateUserScenarios(
        userScenarioGenerationConfig: Google.VertexAI.GoogleCloudAiplatformV1UserScenarioGenerationConfig,
        agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
        allowCrossRegionModel: Bool? = nil,
        geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig? = nil,
        rootAgentId: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateUserScenariosResponse {
        try await self.contract.projects.locations.generateUserScenarios(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenarios(
                userScenarioGenerationConfig: userScenarioGenerationConfig,
                agents: agents,
                allowCrossRegionModel: allowCrossRegionModel,
                geminiAgentConfig: geminiAgentConfig,
                rootAgentId: rootAgentId
            )
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudLocationLocation {
        try await self.contract.projects.locations.get(projectId: self.projectId, locationId: self.locationId)
    }

    public func retrieveContexts(
        query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery,
        vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsResponse {
        try await self.contract.projects.locations.retrieveContexts(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContexts(query: query, vertexRagStore: vertexRagStore)
        )
    }
}
