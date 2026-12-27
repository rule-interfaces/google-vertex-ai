import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_4
import Google_VertexAI_Contracts_5
public import Google_VertexAI_Contracts_6
public import Google_VertexAI_Contracts_7
public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Contracts_9
public import HTTP
public import HTTP_Router_Interface
public import Interface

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
            var ragEngineConfig: GoogleVertexAIContracts8.RagEngineConfig { get }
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
        }
    }
}

extension GoogleVertexAIContracts.API: HTTP.Interface {}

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
    public typealias RagEngineConfig = GoogleVertexAIContracts8.RagEngineConfig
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
