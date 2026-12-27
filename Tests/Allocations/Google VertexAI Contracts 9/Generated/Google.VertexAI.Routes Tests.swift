#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_9
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts9.Projects.Locations.AskContexts.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.AskContexts.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.AsyncRetrieveContexts.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.AsyncRetrieveContexts.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.AugmentPrompt.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.AugmentPrompt.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.CorroborateContent.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.CorroborateContent.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.Deploy.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.Deploy.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.EvaluateDataset.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.EvaluateDataset.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.EvaluateInstances.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.EvaluateInstances.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.GenerateInstanceRubrics.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.GenerateInstanceRubrics.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.GenerateLossClusters.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.GenerateLossClusters.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.GenerateSyntheticData.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.GenerateSyntheticData.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.GenerateUserScenarios.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.GenerateUserScenarios.route)
            }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.Get.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.List.route) }
            Self.record("GoogleVertexAIContracts9.Projects.Locations.RetrieveContexts.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.Locations.RetrieveContexts.route) }
            Self.record("GoogleVertexAIContracts9.Projects.CacheConfig.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.CacheConfig.Get.route) }
            Self.record("GoogleVertexAIContracts9.Projects.CacheConfig.Update.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts9.Projects.CacheConfig.Update.route) }
        }
    }
#endif
