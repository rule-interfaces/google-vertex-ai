#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_8
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts8.RagEngineConfig.Operations.Cancel.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts8.RagEngineConfig.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.RagEngineConfig.Operations.Get.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts8.RagEngineConfig.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.RagEngineConfig.Operations.Delete.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts8.RagEngineConfig.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.RagEngineConfig.Operations.List.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts8.RagEngineConfig.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.RagEngineConfig.Operations.Wait.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts8.RagEngineConfig.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Query.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Query.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.StreamQuery.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.StreamQuery.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.List.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.List.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Create.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.AuthorizeAccess.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.AuthorizeAccess.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.List.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Create.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Execute.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Execute.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Pause.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Pause.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Resume.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Resume.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Snapshot.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Snapshot.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Wait.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.AsyncQuery.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.AsyncQuery.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.CancelAsyncQuery.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.CancelAsyncQuery.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.List.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Create.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Create.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Get.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Update.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Update.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Delete.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.ExecuteCode.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.ExecuteCode.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.Query.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.Query.route) }
            Self.record("GoogleVertexAIContracts8.ReasoningEngines.StreamQuery.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ReasoningEngines.StreamQuery.route) }
            Self.record("GoogleVertexAIContracts8.Schedules.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Schedules.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.Schedules.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Schedules.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.Schedules.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Schedules.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.Schedules.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Schedules.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.Schedules.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Schedules.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.ServingProfiles.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ServingProfiles.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.ServingProfiles.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ServingProfiles.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.ServingProfiles.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ServingProfiles.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.ServingProfiles.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ServingProfiles.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.ServingProfiles.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.ServingProfiles.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.Skills.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Skills.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.Skills.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Skills.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.Skills.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Skills.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.Skills.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Skills.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.Skills.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Skills.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.SpecialistPools.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.SpecialistPools.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.SpecialistPools.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.SpecialistPools.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.SpecialistPools.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.SpecialistPools.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.SpecialistPools.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.SpecialistPools.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.SpecialistPools.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.SpecialistPools.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Trials.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Trials.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Trials.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Trials.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Trials.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Trials.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Trials.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Trials.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.Studies.Trials.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.Studies.Trials.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.TaskStores.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TaskStores.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.TaskStores.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TaskStores.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.TaskStores.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TaskStores.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.TaskStores.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TaskStores.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.TaskStores.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TaskStores.Operations.Wait.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.Tensorboards.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.Tensorboards.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.TrainingPipelines.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.TrainingPipelines.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.TrainingPipelines.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.TrainingPipelines.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.TrainingPipelines.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.TrainingPipelines.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.TrainingPipelines.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.TrainingPipelines.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.TrainingPipelines.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts8.TrainingPipelines.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts8.TuningJobs.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TuningJobs.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts8.TuningJobs.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TuningJobs.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts8.TuningJobs.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TuningJobs.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts8.TuningJobs.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TuningJobs.Operations.List.route) }
            Self.record("GoogleVertexAIContracts8.TuningJobs.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts8.TuningJobs.Operations.Wait.route) }
        }
    }
#endif
