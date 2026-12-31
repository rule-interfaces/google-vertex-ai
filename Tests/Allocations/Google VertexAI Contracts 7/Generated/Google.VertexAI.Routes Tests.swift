#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_7
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Features.Operations.WaitOperationId.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Features.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.FeatureGroups.Operations.WaitOperationId.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureGroups.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.WaitOperationId.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.FeatureOnlineStores.Operations.WaitOperationId.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.FeatureOnlineStores.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.Featurestores.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Featurestores.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Featurestores.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Featurestores.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.Featurestores.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Featurestores.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.Featurestores.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Featurestores.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.Featurestores.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Featurestores.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.IndexEndpoints.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.IndexEndpoints.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.IndexEndpoints.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.IndexEndpoints.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.IndexEndpoints.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.IndexEndpoints.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.IndexEndpoints.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.IndexEndpoints.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.IndexEndpoints.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.IndexEndpoints.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.Indexes.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Indexes.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Indexes.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Indexes.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.Indexes.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Indexes.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.Indexes.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Indexes.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.Indexes.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Indexes.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.Interactions.Cancel.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Interactions.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Interactions.Poll.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Interactions.Poll.route) }
            Self.record("GoogleVertexAIContracts7.Interactions.Stream.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Interactions.Stream.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Cancel.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.MemoryBanks.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MemoryBanks.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Executions.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Executions.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.MetadataStores.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.MetadataStores.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.MigratableResources.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MigratableResources.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.MigratableResources.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MigratableResources.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.MigratableResources.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.MigratableResources.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.MigratableResources.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MigratableResources.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.MigratableResources.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.MigratableResources.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.Models.Evaluations.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.Models.Evaluations.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Models.Evaluations.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.Models.Evaluations.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.Models.Evaluations.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.Models.Evaluations.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.Models.Evaluations.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.Models.Evaluations.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.Models.Evaluations.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.Models.Evaluations.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.Models.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Models.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Models.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Models.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.Models.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Models.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.Models.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Models.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.Models.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Models.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Cancel.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimes.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimes.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimes.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimes.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimes.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimes.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimes.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimes.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.NotebookRuntimes.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.NotebookRuntimes.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.OnlineEvaluators.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.OnlineEvaluators.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.OnlineEvaluators.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.OnlineEvaluators.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.OnlineEvaluators.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.OnlineEvaluators.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.OnlineEvaluators.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.OnlineEvaluators.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.OnlineEvaluators.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.OnlineEvaluators.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.Operations.Cancel.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.Operations.Get.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.Operations.Delete.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.Operations.List.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.Operations.Wait.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.PersistentResources.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.PersistentResources.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.PersistentResources.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.PersistentResources.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.PersistentResources.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.PersistentResources.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts7.PersistentResources.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.PersistentResources.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.PersistentResources.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.PersistentResources.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.PipelineJobs.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.PipelineJobs.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.PipelineJobs.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.PipelineJobs.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.PipelineJobs.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.PipelineJobs.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.PipelineJobs.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.PipelineJobs.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.PipelineJobs.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.PipelineJobs.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.ComputeTokens.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.ComputeTokens.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.CountTokens.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.CountTokens.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.FetchPredictOperation.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.FetchPredictOperation.route)
            }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.GenerateContent.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.GenerateContent.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.Get.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.Predict.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.Predict.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.PredictLongRunning.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.PredictLongRunning.route) }
            Self.record("GoogleVertexAIContracts7.Publishers.Models.StreamGenerateContent.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts7.Publishers.Models.StreamGenerateContent.route)
            }
            Self.record("GoogleVertexAIContracts7.RagCorpora.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Delete.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts7.RagEngineConfig.Operations.Cancel.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.RagEngineConfig.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts7.RagEngineConfig.Operations.Get.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.RagEngineConfig.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts7.RagEngineConfig.Operations.Delete.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.RagEngineConfig.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts7.RagEngineConfig.Operations.List.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.RagEngineConfig.Operations.List.route) }
            Self.record("GoogleVertexAIContracts7.RagEngineConfig.Operations.Wait.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts7.RagEngineConfig.Operations.Wait.route) }
        }
    }
#endif
