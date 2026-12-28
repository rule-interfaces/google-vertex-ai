#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Multipart.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Multipart.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Run.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Run.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Upload.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Upload.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Import.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Import.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.List.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Create.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Get.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Update.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Delete.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Media.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Media.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Get.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Create.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.BatchEmbedContents.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.BatchEmbedContents.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ComputeTokens.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ComputeTokens.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.CountTokens.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.CountTokens.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.DetectContent.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.DetectContent.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.EmbedContent.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.EmbedContent.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.FetchPredictOperation.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.FetchPredictOperation.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.GenerateContent.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.GenerateContent.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Predict.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Predict.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.PredictLongRunning.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.PredictLongRunning.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.RawPredict.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.RawPredict.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ServerStreamingPredict.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ServerStreamingPredict.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamGenerateContent.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamGenerateContent.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamRawPredict.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamRawPredict.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Update.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Update.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Deprovision.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Deprovision.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.List.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Create.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Get.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Update.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Delete.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.Search.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.Search.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Agents.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Agents.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CachedContents.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CachedContents.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CachedContents.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CachedContents.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CachedContents.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Update.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CachedContents.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CachedContents.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Cancel.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.List.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Create.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Get.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Delete.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.List.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Create.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Update.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Restore.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Restore.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Delete.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.List.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.List.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Create.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Get.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Update.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Delete.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Export.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Export.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.Import.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.Import.route) }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SearchDataItems.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SearchDataItems.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts1.Projects.Locations.Datasets.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts1.Projects.Locations.Datasets.TestIamPermissions.route)
            }
        }
    }
#endif
