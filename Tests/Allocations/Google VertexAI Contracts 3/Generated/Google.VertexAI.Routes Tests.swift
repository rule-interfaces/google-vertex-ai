#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.List.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.BatchCreate.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.BatchCreate.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Create.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Update.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.DeleteFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.DeleteFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ExportFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ExportFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ImportFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ImportFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ReadFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.ReadFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.SetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.StreamingReadFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.StreamingReadFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.WriteFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.WriteFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.BatchReadFeatureValues.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.BatchReadFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Get.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.SearchFeatures.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.SearchFeatures.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Featurestores.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Featurestores.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Wait.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.DeployIndex.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.DeployIndex.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.FindNeighbors.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.FindNeighbors.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.MutateDeployedIndex.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.MutateDeployedIndex.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.ReadIndexDatapoints.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.ReadIndexDatapoints.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.UndeployIndex.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.UndeployIndex.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.List.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Create.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Get.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Update.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.Delete.route) }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.RemoveDatapoints.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.RemoveDatapoints.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Indexes.UpsertDatapoints.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Indexes.UpsertDatapoints.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Interactions.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Interactions.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Interactions.CreateStream.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Interactions.CreateStream.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.Interactions.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.Interactions.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Delete.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Generate.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Generate.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Purge.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Purge.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Retrieve.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Retrieve.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Rollback.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Rollback.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.IngestEvents.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.IngestEvents.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Purge.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Purge.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.QueryArtifactLineageSubgraph.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.QueryArtifactLineageSubgraph.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextArtifactsAndExecutions.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextArtifactsAndExecutions.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextChildren.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.AddContextChildren.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Purge.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Purge.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.QueryContextLineageSubgraph.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.QueryContextLineageSubgraph.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.RemoveContextChildren.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.RemoveContextChildren.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.AddExecutionEvents.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.AddExecutionEvents.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Update.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Purge.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Purge.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.QueryExecutionInputsAndOutputs.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.QueryExecutionInputsAndOutputs.route)
            }
        }

        @Test
        func `Routes 4`() {
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.List.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Create.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Get.route)
            }
            Self.record("GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Delete.route)
            }
        }
    }
#endif
