#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Generate.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Generate.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.IngestEvents.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.IngestEvents.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Purge.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Purge.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Retrieve.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Retrieve.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Rollback.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Rollback.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Query.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Query.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.StreamQuery.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.StreamQuery.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.AuthorizeAccess.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.AuthorizeAccess.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Execute.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Execute.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Pause.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Pause.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Resume.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Resume.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Snapshot.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Snapshot.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.AppendEvent.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.AppendEvent.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Compact.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Compact.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.AsyncQuery.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.AsyncQuery.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.CancelAsyncQuery.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.CancelAsyncQuery.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.ExecuteCode.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.ExecuteCode.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Query.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Query.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.StreamQuery.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.StreamQuery.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.List.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Create.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Get.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Update.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Delete.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Pause.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Pause.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Schedules.Resume.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Schedules.Resume.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Delete.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Update.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.AddTrialMeasurement.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.AddTrialMeasurement.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.CheckTrialEarlyStoppingState.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.CheckTrialEarlyStoppingState.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Complete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Complete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.List.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Create.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Get.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Delete.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.ListOptimalTrials.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.ListOptimalTrials.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Stop.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Stop.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Suggest.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Suggest.route)
            }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.List.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Create.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Get.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Delete.route) }
            Self.record("GoogleVertexAIContracts5.Projects.Locations.Studies.Lookup.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts5.Projects.Locations.Studies.Lookup.route) }
        }
    }
#endif
