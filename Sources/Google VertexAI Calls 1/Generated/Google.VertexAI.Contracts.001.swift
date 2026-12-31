import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Contracts_7
public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var projects: GoogleVertexAIContracts9.Projects { get }
            var batchPredictionJobs: GoogleVertexAIContracts6.BatchPredictionJobs { get }
            var customJobs: GoogleVertexAIContracts6.CustomJobs { get }
            var dataLabelingJobs: GoogleVertexAIContracts6.DataLabelingJobs { get }
            var datasets: GoogleVertexAIContracts6.Datasets { get }
            var deploymentResourcePools: GoogleVertexAIContracts6.DeploymentResourcePools { get }
            var endpoints: GoogleVertexAIContracts6.Endpoints { get }
            var featureGroups: GoogleVertexAIContracts7.FeatureGroups { get }
            var featureOnlineStores: GoogleVertexAIContracts7.FeatureOnlineStores { get }
            var featurestores: GoogleVertexAIContracts7.Featurestores { get }
            var hyperparameterTuningJobs: GoogleVertexAIContracts7.HyperparameterTuningJobs { get }
            var indexEndpoints: GoogleVertexAIContracts7.IndexEndpoints { get }
            var indexes: GoogleVertexAIContracts7.Indexes { get }
            var interactions: GoogleVertexAIContracts7.Interactions { get }
            var memoryBanks: GoogleVertexAIContracts7.MemoryBanks { get }
            var metadataStores: GoogleVertexAIContracts7.MetadataStores { get }
            var migratableResources: GoogleVertexAIContracts7.MigratableResources { get }
            var modelDeploymentMonitoringJobs: GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs { get }
            var models: GoogleVertexAIContracts7.Models { get }
            var notebookExecutionJobs: GoogleVertexAIContracts7.NotebookExecutionJobs { get }
            var notebookRuntimeTemplates: GoogleVertexAIContracts7.NotebookRuntimeTemplates { get }
            var notebookRuntimes: GoogleVertexAIContracts7.NotebookRuntimes { get }
            var onlineEvaluators: GoogleVertexAIContracts7.OnlineEvaluators { get }
            var operations: GoogleVertexAIContracts7.Operations { get }
            var persistentResources: GoogleVertexAIContracts7.PersistentResources { get }
            var pipelineJobs: GoogleVertexAIContracts7.PipelineJobs { get }
            var publishers: GoogleVertexAIContracts7.Publishers { get }
            var ragCorpora: GoogleVertexAIContracts7.RagCorpora { get }
            var ragEngineConfig: GoogleVertexAIContracts7.RagEngineConfig { get }
            var reasoningEngines: GoogleVertexAIContracts8.ReasoningEngines { get }
            var schedules: GoogleVertexAIContracts8.Schedules { get }
            var semanticGovernancePolicies: GoogleVertexAIContracts8.SemanticGovernancePolicies { get }
            var servingProfiles: GoogleVertexAIContracts8.ServingProfiles { get }
            var skills: GoogleVertexAIContracts8.Skills { get }
            var specialistPools: GoogleVertexAIContracts8.SpecialistPools { get }
            var studies: GoogleVertexAIContracts8.Studies { get }
            var taskStores: GoogleVertexAIContracts8.TaskStores { get }
            var tensorboards: GoogleVertexAIContracts8.Tensorboards { get }
            var trainingPipelines: GoogleVertexAIContracts8.TrainingPipelines { get }
            var tuningJobs: GoogleVertexAIContracts8.TuningJobs { get }
            func evaluateDataset(
                _ query: GoogleVertexAIContracts.API.Request.EvaluateDatasetQuery,
                _ request: GoogleVertexAIContracts.API.Request.EvaluateDataset
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func evaluateInstances(
                _ query: GoogleVertexAIContracts.API.Request.EvaluateInstancesQuery,
                _ request: GoogleVertexAIContracts.API.Request.EvaluateInstances
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluateInstancesResponse
            func generateInstanceRubrics(
                _ query: GoogleVertexAIContracts.API.Request.GenerateInstanceRubricsQuery,
                _ request: GoogleVertexAIContracts.API.Request.GenerateInstanceRubrics
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateInstanceRubricsResponse
        }
    }
}

extension GoogleVertexAIContracts.API: HTTP.Interface {}

extension GoogleVertexAIContracts.API.EvaluateDataset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1:evaluateDataset"
        HTTP.Query.form(GoogleVertexAIContracts.API.Request.EvaluateDatasetQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts.API.Request.EvaluateDataset.self)
    }
}

extension GoogleVertexAIContracts.API.EvaluateInstances: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1:evaluateInstances"
        HTTP.Query.form(GoogleVertexAIContracts.API.Request.EvaluateInstancesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts.API.Request.EvaluateInstances.self)
    }
}

extension GoogleVertexAIContracts.API.GenerateInstanceRubrics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1:generateInstanceRubrics"
        HTTP.Query.form(GoogleVertexAIContracts.API.Request.GenerateInstanceRubricsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts.API.Request.GenerateInstanceRubrics.self)
    }
}

extension GoogleVertexAIContracts.API {
    public enum Request {}
}

extension GoogleVertexAIContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EvaluateDatasetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateDataset: Hashable, Sendable, JSON.Coded {
        public var dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset
        public var location: String
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric]
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig
        @Named("autoraterConfig")
        public var autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig?

        @inline(never)
        public init(
            dataset: Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset,
            location: String,
            metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric],
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1OutputConfig,
            autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig? = nil
        ) {
            self.dataset = dataset
            self.location = location
            self.metrics = metrics
            self.outputConfig = outputConfig
            self.autoraterConfig = autoraterConfig
        }
    }
}

extension GoogleVertexAIContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EvaluateInstancesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvaluateInstances: Hashable, Sendable, JSON.Coded {
        public var location: String
        @Named("allowCrossRegionModel")
        public var allowCrossRegionModel: Bool?
        @Named("autoraterConfig")
        public var autoraterConfig: Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig?
        @Named("bleuInput")
        public var bleuInput: Google.VertexAI.GoogleCloudAiplatformV1BleuInput?
        @Named("coherenceInput")
        public var coherenceInput: Google.VertexAI.GoogleCloudAiplatformV1CoherenceInput?
        @Named("cometInput")
        public var cometInput: Google.VertexAI.GoogleCloudAiplatformV1CometInput?
        @Named("exactMatchInput")
        public var exactMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ExactMatchInput?
        @Named("fluencyInput")
        public var fluencyInput: Google.VertexAI.GoogleCloudAiplatformV1FluencyInput?
        @Named("fulfillmentInput")
        public var fulfillmentInput: Google.VertexAI.GoogleCloudAiplatformV1FulfillmentInput?
        @Named("groundednessInput")
        public var groundednessInput: Google.VertexAI.GoogleCloudAiplatformV1GroundednessInput?
        public var instance: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstance?
        @Named("metricSources")
        public var metricSources: [Google.VertexAI.GoogleCloudAiplatformV1MetricSource]?
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1Metric]?
        @Named("metricxInput")
        public var metricxInput: Google.VertexAI.GoogleCloudAiplatformV1MetricxInput?
        @Named("pairwiseMetricInput")
        public var pairwiseMetricInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInput?
        @Named("pairwiseQuestionAnsweringQualityInput")
        public var pairwiseQuestionAnsweringQualityInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityInput?
        @Named("pairwiseSummarizationQualityInput")
        public var pairwiseSummarizationQualityInput: Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityInput?
        @Named("pointwiseMetricInput")
        public var pointwiseMetricInput: Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricInput?
        @Named("questionAnsweringCorrectnessInput")
        public var questionAnsweringCorrectnessInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessInput?
        @Named("questionAnsweringHelpfulnessInput")
        public var questionAnsweringHelpfulnessInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessInput?
        @Named("questionAnsweringQualityInput")
        public var questionAnsweringQualityInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityInput?
        @Named("questionAnsweringRelevanceInput")
        public var questionAnsweringRelevanceInput: Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceInput?
        @Named("rougeInput")
        public var rougeInput: Google.VertexAI.GoogleCloudAiplatformV1RougeInput?
        @Named("rubricBasedInstructionFollowingInput")
        public var rubricBasedInstructionFollowingInput: Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingInput?
        @Named("safetyInput")
        public var safetyInput: Google.VertexAI.GoogleCloudAiplatformV1SafetyInput?
        @Named("summarizationHelpfulnessInput")
        public var summarizationHelpfulnessInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessInput?
        @Named("summarizationQualityInput")
        public var summarizationQualityInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInput?
        @Named("summarizationVerbosityInput")
        public var summarizationVerbosityInput: Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityInput?
        @Named("toolCallValidInput")
        public var toolCallValidInput: Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidInput?
        @Named("toolNameMatchInput")
        public var toolNameMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchInput?
        @Named("toolParameterKeyMatchInput")
        public var toolParameterKeyMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchInput?
        @Named("toolParameterKvMatchInput")
        public var toolParameterKvMatchInput: Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInput?
        @Named("trajectoryAnyOrderMatchInput")
        public var trajectoryAnyOrderMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInput?
        @Named("trajectoryExactMatchInput")
        public var trajectoryExactMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchInput?
        @Named("trajectoryInOrderMatchInput")
        public var trajectoryInOrderMatchInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchInput?
        @Named("trajectoryPrecisionInput")
        public var trajectoryPrecisionInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionInput?
        @Named("trajectoryRecallInput")
        public var trajectoryRecallInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInput?
        @Named("trajectorySingleToolUseInput")
        public var trajectorySingleToolUseInput: Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInput?

        @inline(never)
        public init(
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
        ) {
            self.location = location
            self.allowCrossRegionModel = allowCrossRegionModel
            self.autoraterConfig = autoraterConfig
            self.bleuInput = bleuInput
            self.coherenceInput = coherenceInput
            self.cometInput = cometInput
            self.exactMatchInput = exactMatchInput
            self.fluencyInput = fluencyInput
            self.fulfillmentInput = fulfillmentInput
            self.groundednessInput = groundednessInput
            self.instance = instance
            self.metricSources = metricSources
            self.metrics = metrics
            self.metricxInput = metricxInput
            self.pairwiseMetricInput = pairwiseMetricInput
            self.pairwiseQuestionAnsweringQualityInput = pairwiseQuestionAnsweringQualityInput
            self.pairwiseSummarizationQualityInput = pairwiseSummarizationQualityInput
            self.pointwiseMetricInput = pointwiseMetricInput
            self.questionAnsweringCorrectnessInput = questionAnsweringCorrectnessInput
            self.questionAnsweringHelpfulnessInput = questionAnsweringHelpfulnessInput
            self.questionAnsweringQualityInput = questionAnsweringQualityInput
            self.questionAnsweringRelevanceInput = questionAnsweringRelevanceInput
            self.rougeInput = rougeInput
            self.rubricBasedInstructionFollowingInput = rubricBasedInstructionFollowingInput
            self.safetyInput = safetyInput
            self.summarizationHelpfulnessInput = summarizationHelpfulnessInput
            self.summarizationQualityInput = summarizationQualityInput
            self.summarizationVerbosityInput = summarizationVerbosityInput
            self.toolCallValidInput = toolCallValidInput
            self.toolNameMatchInput = toolNameMatchInput
            self.toolParameterKeyMatchInput = toolParameterKeyMatchInput
            self.toolParameterKvMatchInput = toolParameterKvMatchInput
            self.trajectoryAnyOrderMatchInput = trajectoryAnyOrderMatchInput
            self.trajectoryExactMatchInput = trajectoryExactMatchInput
            self.trajectoryInOrderMatchInput = trajectoryInOrderMatchInput
            self.trajectoryPrecisionInput = trajectoryPrecisionInput
            self.trajectoryRecallInput = trajectoryRecallInput
            self.trajectorySingleToolUseInput = trajectorySingleToolUseInput
        }
    }
}

extension GoogleVertexAIContracts.API.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateInstanceRubricsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts.API.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateInstanceRubrics: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]
        public var location: String
        @Named("agentConfig")
        public var agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig?
        @Named("allowCrossRegionModel")
        public var allowCrossRegionModel: Bool?
        @Named("metricResourceName")
        public var metricResourceName: String?
        @Named("predefinedRubricGenerationSpec")
        public var predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec?
        @Named("rubricGenerationSpec")
        public var rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec?

        @inline(never)
        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
            location: String,
            agentConfig: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig? = nil,
            allowCrossRegionModel: Bool? = nil,
            metricResourceName: String? = nil,
            predefinedRubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec? = nil,
            rubricGenerationSpec: Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec? = nil
        ) {
            self.contents = contents
            self.location = location
            self.agentConfig = agentConfig
            self.allowCrossRegionModel = allowCrossRegionModel
            self.metricResourceName = metricResourceName
            self.predefinedRubricGenerationSpec = predefinedRubricGenerationSpec
            self.rubricGenerationSpec = rubricGenerationSpec
        }
    }
}

extension GoogleVertexAIContracts.API {
    public typealias Projects = GoogleVertexAIContracts9.Projects
}

extension GoogleVertexAIContracts.API {
    public typealias BatchPredictionJobs = GoogleVertexAIContracts6.BatchPredictionJobs
}

extension GoogleVertexAIContracts.API {
    public typealias CustomJobs = GoogleVertexAIContracts6.CustomJobs
}

extension GoogleVertexAIContracts.API {
    public typealias DataLabelingJobs = GoogleVertexAIContracts6.DataLabelingJobs
}

extension GoogleVertexAIContracts.API {
    public typealias Datasets = GoogleVertexAIContracts6.Datasets
}

extension GoogleVertexAIContracts.API {
    public typealias DeploymentResourcePools = GoogleVertexAIContracts6.DeploymentResourcePools
}

extension GoogleVertexAIContracts.API {
    public typealias Endpoints = GoogleVertexAIContracts6.Endpoints
}

extension GoogleVertexAIContracts.API {
    public typealias FeatureGroups = GoogleVertexAIContracts7.FeatureGroups
}

extension GoogleVertexAIContracts.API {
    public typealias FeatureOnlineStores = GoogleVertexAIContracts7.FeatureOnlineStores
}

extension GoogleVertexAIContracts.API {
    public typealias Featurestores = GoogleVertexAIContracts7.Featurestores
}

extension GoogleVertexAIContracts.API {
    public typealias HyperparameterTuningJobs = GoogleVertexAIContracts7.HyperparameterTuningJobs
}

extension GoogleVertexAIContracts.API {
    public typealias IndexEndpoints = GoogleVertexAIContracts7.IndexEndpoints
}

extension GoogleVertexAIContracts.API {
    public typealias Indexes = GoogleVertexAIContracts7.Indexes
}

extension GoogleVertexAIContracts.API {
    public typealias Interactions = GoogleVertexAIContracts7.Interactions
}

extension GoogleVertexAIContracts.API {
    public typealias MemoryBanks = GoogleVertexAIContracts7.MemoryBanks
}

extension GoogleVertexAIContracts.API {
    public typealias MetadataStores = GoogleVertexAIContracts7.MetadataStores
}

extension GoogleVertexAIContracts.API {
    public typealias MigratableResources = GoogleVertexAIContracts7.MigratableResources
}

extension GoogleVertexAIContracts.API {
    public typealias ModelDeploymentMonitoringJobs = GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs
}

extension GoogleVertexAIContracts.API {
    public typealias Models = GoogleVertexAIContracts7.Models
}

extension GoogleVertexAIContracts.API {
    public typealias NotebookExecutionJobs = GoogleVertexAIContracts7.NotebookExecutionJobs
}

extension GoogleVertexAIContracts.API {
    public typealias NotebookRuntimeTemplates = GoogleVertexAIContracts7.NotebookRuntimeTemplates
}

extension GoogleVertexAIContracts.API {
    public typealias NotebookRuntimes = GoogleVertexAIContracts7.NotebookRuntimes
}

extension GoogleVertexAIContracts.API {
    public typealias OnlineEvaluators = GoogleVertexAIContracts7.OnlineEvaluators
}

extension GoogleVertexAIContracts.API {
    public typealias Operations = GoogleVertexAIContracts7.Operations
}

extension GoogleVertexAIContracts.API {
    public typealias PersistentResources = GoogleVertexAIContracts7.PersistentResources
}

extension GoogleVertexAIContracts.API {
    public typealias PipelineJobs = GoogleVertexAIContracts7.PipelineJobs
}

extension GoogleVertexAIContracts.API {
    public typealias Publishers = GoogleVertexAIContracts7.Publishers
}

extension GoogleVertexAIContracts.API {
    public typealias RagCorpora = GoogleVertexAIContracts7.RagCorpora
}

extension GoogleVertexAIContracts.API {
    public typealias RagEngineConfig = GoogleVertexAIContracts7.RagEngineConfig
}

extension GoogleVertexAIContracts.API {
    public typealias ReasoningEngines = GoogleVertexAIContracts8.ReasoningEngines
}

extension GoogleVertexAIContracts.API {
    public typealias Schedules = GoogleVertexAIContracts8.Schedules
}

extension GoogleVertexAIContracts.API {
    public typealias SemanticGovernancePolicies = GoogleVertexAIContracts8.SemanticGovernancePolicies
}

extension GoogleVertexAIContracts.API {
    public typealias ServingProfiles = GoogleVertexAIContracts8.ServingProfiles
}

extension GoogleVertexAIContracts.API {
    public typealias Skills = GoogleVertexAIContracts8.Skills
}

extension GoogleVertexAIContracts.API {
    public typealias SpecialistPools = GoogleVertexAIContracts8.SpecialistPools
}

extension GoogleVertexAIContracts.API {
    public typealias Studies = GoogleVertexAIContracts8.Studies
}

extension GoogleVertexAIContracts.API {
    public typealias TaskStores = GoogleVertexAIContracts8.TaskStores
}

extension GoogleVertexAIContracts.API {
    public typealias Tensorboards = GoogleVertexAIContracts8.Tensorboards
}

extension GoogleVertexAIContracts.API {
    public typealias TrainingPipelines = GoogleVertexAIContracts8.TrainingPipelines
}

extension GoogleVertexAIContracts.API {
    public typealias TuningJobs = GoogleVertexAIContracts8.TuningJobs
}
