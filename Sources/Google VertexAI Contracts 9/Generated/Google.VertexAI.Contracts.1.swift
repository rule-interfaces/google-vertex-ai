import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Contracts_1
public import Google_VertexAI_Contracts_2
public import Google_VertexAI_Contracts_3
public import Google_VertexAI_Contracts_4
public import Google_VertexAI_Contracts_5
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts9.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var ragCorpora: GoogleVertexAIContracts1.Projects.Locations.RagCorpora { get }
            var publishers: GoogleVertexAIContracts1.Projects.Locations.Publishers { get }
            var ragEngineConfig: GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig { get }
            var semanticGovernancePolicyEngine: GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine { get }
            var agentAnomalyDetectionScopes: GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes { get }
            var agents: GoogleVertexAIContracts1.Projects.Locations.Agents { get }
            var batchPredictionJobs: GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs { get }
            var cachedContents: GoogleVertexAIContracts1.Projects.Locations.CachedContents { get }
            var customJobs: GoogleVertexAIContracts1.Projects.Locations.CustomJobs { get }
            var dataLabelingJobs: GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs { get }
            var datasets: GoogleVertexAIContracts1.Projects.Locations.Datasets { get }
            var decisions: GoogleVertexAIContracts2.Projects.Locations.Decisions { get }
            var deploymentResourcePools: GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools { get }
            var detectors: GoogleVertexAIContracts2.Projects.Locations.Detectors { get }
            var endpoints: GoogleVertexAIContracts2.Projects.Locations.Endpoints { get }
            var evaluationItems: GoogleVertexAIContracts2.Projects.Locations.EvaluationItems { get }
            var evaluationMetrics: GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics { get }
            var evaluationRuns: GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns { get }
            var evaluationSets: GoogleVertexAIContracts2.Projects.Locations.EvaluationSets { get }
            var featureGroups: GoogleVertexAIContracts2.Projects.Locations.FeatureGroups { get }
            var featureOnlineStores: GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores { get }
            var featurestores: GoogleVertexAIContracts3.Projects.Locations.Featurestores { get }
            var hyperparameterTuningJobs: GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs { get }
            var indexEndpoints: GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints { get }
            var indexes: GoogleVertexAIContracts3.Projects.Locations.Indexes { get }
            var interactions: GoogleVertexAIContracts3.Projects.Locations.Interactions { get }
            var interactionsHttp: GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp { get }
            var memoryBanks: GoogleVertexAIContracts3.Projects.Locations.MemoryBanks { get }
            var metadataStores: GoogleVertexAIContracts3.Projects.Locations.MetadataStores { get }
            var migratableResources: GoogleVertexAIContracts4.Projects.Locations.MigratableResources { get }
            var modelDeploymentMonitoringJobs: GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs { get }
            var models: GoogleVertexAIContracts4.Projects.Locations.Models { get }
            var monitoredAgents: GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents { get }
            var nasJobs: GoogleVertexAIContracts4.Projects.Locations.NasJobs { get }
            var notebookExecutionJobs: GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs { get }
            var notebookRuntimeTemplates: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates { get }
            var notebookRuntimes: GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes { get }
            var onlineEvaluators: GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators { get }
            var operations: GoogleVertexAIContracts4.Projects.Locations.Operations { get }
            var persistentResources: GoogleVertexAIContracts4.Projects.Locations.PersistentResources { get }
            var pipelineJobs: GoogleVertexAIContracts4.Projects.Locations.PipelineJobs { get }
            var reasoningEngines: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines { get }
            var schedules: GoogleVertexAIContracts5.Projects.Locations.Schedules { get }
            var semanticGovernancePolicies: GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies { get }
            var servingProfiles: GoogleVertexAIContracts5.Projects.Locations.ServingProfiles { get }
            var skills: GoogleVertexAIContracts5.Projects.Locations.Skills { get }
            var specialistPools: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools { get }
            var studies: GoogleVertexAIContracts5.Projects.Locations.Studies { get }
            var taskStores: GoogleVertexAIContracts6.Projects.Locations.TaskStores { get }
            var tensorboards: GoogleVertexAIContracts6.Projects.Locations.Tensorboards { get }
            var trainingPipelines: GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines { get }
            var tuningJobs: GoogleVertexAIContracts6.Projects.Locations.TuningJobs { get }
            var voices: GoogleVertexAIContracts6.Projects.Locations.Voices { get }
            func askContexts(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.AskContextsQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.AskContexts
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AskContextsResponse
            func asyncRetrieveContexts(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContextsQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContexts
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func augmentPrompt(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPromptQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPrompt
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptResponse
            func corroborateContent(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContentQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentResponse
            func deploy(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.DeployQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.Deploy
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func evaluateDataset(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDatasetQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDataset
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func evaluateInstances(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstancesQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstances
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EvaluateInstancesResponse
            func generateInstanceRubrics(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubricsQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubrics
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateInstanceRubricsResponse
            func generateLossClusters(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClustersQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClusters
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func generateSyntheticData(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticDataQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticData
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateSyntheticDataResponse
            func generateUserScenarios(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenariosQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenarios
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateUserScenariosResponse
            func retrieveContexts(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContextsQuery,
                _ request: GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContexts
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsResponse
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudLocationLocation
            func list(
                projectId: String,
                _ query: GoogleVertexAIContracts9.Projects.Locations.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudLocationListLocationsResponse
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations: HTTP.Interface {}

extension GoogleVertexAIContracts9.Projects.Locations.AskContexts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":askContexts")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.AskContextsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.AskContexts.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.AsyncRetrieveContexts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":asyncRetrieveContexts")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContextsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContexts.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.AugmentPrompt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":augmentPrompt")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPromptQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPrompt.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.CorroborateContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":corroborateContent")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContent.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Deploy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":deploy")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.DeployQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.Deploy.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.EvaluateDataset: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":evaluateDataset")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDatasetQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDataset.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.EvaluateInstances: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":evaluateInstances")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstancesQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstances.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.GenerateInstanceRubrics: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":generateInstanceRubrics")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubricsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubrics.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.GenerateLossClusters: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":generateLossClusters")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClustersQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClusters.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.GenerateSyntheticData: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":generateSyntheticData")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticDataQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticData.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.GenerateUserScenarios: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":generateUserScenarios")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenariosQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenarios.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.RetrieveContexts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        HTTP.Segment.Value<String>(ending: ":retrieveContexts")
        HTTP.Query.form(GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContextsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContexts.self)
    }
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public enum Request {}
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AskContextsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AskContexts: Hashable, Sendable, JSON.Coded {
        public var query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        public init(query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery, tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil) {
            self.query = query
            self.tools = tools
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AsyncRetrieveContextsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncRetrieveContexts: Hashable, Sendable, JSON.Coded {
        public var query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        public init(query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery, tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil) {
            self.query = query
            self.tools = tools
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AugmentPromptQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AugmentPrompt: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        public var model: Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptRequestModel?
        @Named("vertexRagStore")
        public var vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore?

        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            model: Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptRequestModel? = nil,
            vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore? = nil
        ) {
            self.contents = contents
            self.model = model
            self.vertexRagStore = vertexRagStore
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CorroborateContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CorroborateContent: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        public var facts: [Google.VertexAI.GoogleCloudAiplatformV1Fact]?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentRequestParameters?

        public init(
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            facts: [Google.VertexAI.GoogleCloudAiplatformV1Fact]? = nil,
            parameters: Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentRequestParameters? = nil
        ) {
            self.content = content
            self.facts = facts
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeployQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deploy: Hashable, Sendable, JSON.Coded {
        @Named("deployConfig")
        public var deployConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestDeployConfig?
        @Named("endpointConfig")
        public var endpointConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestEndpointConfig?
        @Named("huggingFaceModelId")
        public var huggingFaceModelId: String?
        @Named("modelConfig")
        public var modelConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestModelConfig?
        @Named("publisherModelName")
        public var publisherModelName: String?

        @inline(never)
        public init(
            deployConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestDeployConfig? = nil,
            endpointConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestEndpointConfig? = nil,
            huggingFaceModelId: String? = nil,
            modelConfig: Google.VertexAI.GoogleCloudAiplatformV1DeployRequestModelConfig? = nil,
            publisherModelName: String? = nil
        ) {
            self.deployConfig = deployConfig
            self.endpointConfig = endpointConfig
            self.huggingFaceModelId = huggingFaceModelId
            self.modelConfig = modelConfig
            self.publisherModelName = publisherModelName
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EvaluateDatasetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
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

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EvaluateInstancesQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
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

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateInstanceRubricsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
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

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateLossClustersQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateLossClusters: Hashable, Sendable, JSON.Coded {
        public var configs: [Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig]
        @Named("evaluationSet")
        public var evaluationSet: String?
        @Named("inlineResults")
        public var inlineResults: Google.VertexAI.GoogleCloudAiplatformV1GenerateLossClustersRequestEvaluationResultList?

        public init(
            configs: [Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig],
            evaluationSet: String? = nil,
            inlineResults: Google.VertexAI.GoogleCloudAiplatformV1GenerateLossClustersRequestEvaluationResultList? = nil
        ) {
            self.configs = configs
            self.evaluationSet = evaluationSet
            self.inlineResults = inlineResults
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateSyntheticDataQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateSyntheticData: Hashable, Sendable, JSON.Coded {
        public var count: Int32
        @Named("outputFieldSpecs")
        public var outputFieldSpecs: [Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec]
        public var examples: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample]?
        @Named("taskDescription")
        public var taskDescription: Google.VertexAI.GoogleCloudAiplatformV1TaskDescriptionStrategy?

        public init(
            count: Int32,
            outputFieldSpecs: [Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec],
            examples: [Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample]? = nil,
            taskDescription: Google.VertexAI.GoogleCloudAiplatformV1TaskDescriptionStrategy? = nil
        ) {
            self.count = count
            self.outputFieldSpecs = outputFieldSpecs
            self.examples = examples
            self.taskDescription = taskDescription
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateUserScenariosQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateUserScenarios: Hashable, Sendable, JSON.Coded {
        @Named("userScenarioGenerationConfig")
        public var userScenarioGenerationConfig: Google.VertexAI.GoogleCloudAiplatformV1UserScenarioGenerationConfig
        public var agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]?
        @Named("allowCrossRegionModel")
        public var allowCrossRegionModel: Bool?
        @Named("geminiAgentConfig")
        public var geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig?
        @Named("rootAgentId")
        public var rootAgentId: String?

        public init(
            userScenarioGenerationConfig: Google.VertexAI.GoogleCloudAiplatformV1UserScenarioGenerationConfig,
            agents: [String: Google.VertexAI.GoogleCloudAiplatformV1AgentConfig]? = nil,
            allowCrossRegionModel: Bool? = nil,
            geminiAgentConfig: Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig? = nil,
            rootAgentId: String? = nil
        ) {
            self.userScenarioGenerationConfig = userScenarioGenerationConfig
            self.agents = agents
            self.allowCrossRegionModel = allowCrossRegionModel
            self.geminiAgentConfig = geminiAgentConfig
            self.rootAgentId = rootAgentId
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("extraLocationTypes")
        public var extraLocationTypes: [String]?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(extraLocationTypes: [String]? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.extraLocationTypes = extraLocationTypes
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RetrieveContextsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetrieveContexts: Hashable, Sendable, JSON.Coded {
        public var query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery
        @Named("vertexRagStore")
        public var vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore?

        public init(query: Google.VertexAI.GoogleCloudAiplatformV1RagQuery, vertexRagStore: Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore? = nil) {
            self.query = query
            self.vertexRagStore = vertexRagStore
        }
    }
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias RagCorpora = GoogleVertexAIContracts1.Projects.Locations.RagCorpora
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Publishers = GoogleVertexAIContracts1.Projects.Locations.Publishers
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias RagEngineConfig = GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias SemanticGovernancePolicyEngine = GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias AgentAnomalyDetectionScopes = GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Agents = GoogleVertexAIContracts1.Projects.Locations.Agents
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias BatchPredictionJobs = GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias CachedContents = GoogleVertexAIContracts1.Projects.Locations.CachedContents
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias CustomJobs = GoogleVertexAIContracts1.Projects.Locations.CustomJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias DataLabelingJobs = GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Datasets = GoogleVertexAIContracts1.Projects.Locations.Datasets
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Decisions = GoogleVertexAIContracts2.Projects.Locations.Decisions
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias DeploymentResourcePools = GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Detectors = GoogleVertexAIContracts2.Projects.Locations.Detectors
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Endpoints = GoogleVertexAIContracts2.Projects.Locations.Endpoints
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias EvaluationItems = GoogleVertexAIContracts2.Projects.Locations.EvaluationItems
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias EvaluationMetrics = GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias EvaluationRuns = GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias EvaluationSets = GoogleVertexAIContracts2.Projects.Locations.EvaluationSets
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias FeatureGroups = GoogleVertexAIContracts2.Projects.Locations.FeatureGroups
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias FeatureOnlineStores = GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Featurestores = GoogleVertexAIContracts3.Projects.Locations.Featurestores
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias HyperparameterTuningJobs = GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias IndexEndpoints = GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Indexes = GoogleVertexAIContracts3.Projects.Locations.Indexes
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Interactions = GoogleVertexAIContracts3.Projects.Locations.Interactions
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias InteractionsHttp = GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias MemoryBanks = GoogleVertexAIContracts3.Projects.Locations.MemoryBanks
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias MetadataStores = GoogleVertexAIContracts3.Projects.Locations.MetadataStores
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias MigratableResources = GoogleVertexAIContracts4.Projects.Locations.MigratableResources
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias ModelDeploymentMonitoringJobs = GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Models = GoogleVertexAIContracts4.Projects.Locations.Models
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias MonitoredAgents = GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias NasJobs = GoogleVertexAIContracts4.Projects.Locations.NasJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias NotebookExecutionJobs = GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias NotebookRuntimeTemplates = GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias NotebookRuntimes = GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias OnlineEvaluators = GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Operations = GoogleVertexAIContracts4.Projects.Locations.Operations
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias PersistentResources = GoogleVertexAIContracts4.Projects.Locations.PersistentResources
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias PipelineJobs = GoogleVertexAIContracts4.Projects.Locations.PipelineJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias ReasoningEngines = GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Schedules = GoogleVertexAIContracts5.Projects.Locations.Schedules
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias SemanticGovernancePolicies = GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias ServingProfiles = GoogleVertexAIContracts5.Projects.Locations.ServingProfiles
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Skills = GoogleVertexAIContracts5.Projects.Locations.Skills
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias SpecialistPools = GoogleVertexAIContracts5.Projects.Locations.SpecialistPools
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Studies = GoogleVertexAIContracts5.Projects.Locations.Studies
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias TaskStores = GoogleVertexAIContracts6.Projects.Locations.TaskStores
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Tensorboards = GoogleVertexAIContracts6.Projects.Locations.Tensorboards
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias TrainingPipelines = GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias TuningJobs = GoogleVertexAIContracts6.Projects.Locations.TuningJobs
}

extension GoogleVertexAIContracts9.Projects.Locations {
    public typealias Voices = GoogleVertexAIContracts6.Projects.Locations.Voices
}
