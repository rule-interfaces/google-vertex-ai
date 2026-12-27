#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.BatchMigrate.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.BatchMigrate.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Search.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Search.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Update.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Pause.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Pause.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Resume.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Resume.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.SearchModelDeploymentMonitoringStatsAnomalies.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.SearchModelDeploymentMonitoringStatsAnomalies.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.BatchImport.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.BatchImport.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Import.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Import.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Copy.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Copy.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Get.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Update.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Delete.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.DeleteVersion.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.DeleteVersion.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Export.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Export.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.List.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.ListCheckpoints.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.ListCheckpoints.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.ListVersions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.ListVersions.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.MergeVersionAliases.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.MergeVersionAliases.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.UpdateExplanationDataset.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.UpdateExplanationDataset.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Models.Upload.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Models.Upload.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Aggregate.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Aggregate.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.ClearTrainingData.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.ClearTrainingData.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Disable.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Disable.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Enable.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Enable.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.Cancel.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.List.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.Create.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.Get.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NasJobs.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NasJobs.Delete.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Update.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetDefault.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetDefault.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Assign.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Assign.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.List.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Start.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Start.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Stop.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Stop.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Upgrade.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Upgrade.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Activate.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Activate.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Update.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Suspend.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Suspend.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Operations.List.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Update.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Reboot.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Reboot.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchCancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchCancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchDelete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.BatchDelete.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.List.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Get.route) }
            Self.record("GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Delete.route)
            }
        }
    }
#endif
