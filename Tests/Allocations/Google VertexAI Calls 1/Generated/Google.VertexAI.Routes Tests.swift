#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts.API.EvaluateDataset.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts.API.EvaluateDataset.route) }
            Self.record("GoogleVertexAIContracts.API.EvaluateInstances.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts.API.EvaluateInstances.route) }
            Self.record("GoogleVertexAIContracts.API.GenerateInstanceRubrics.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts.API.GenerateInstanceRubrics.route) }
        }
    }
#endif
