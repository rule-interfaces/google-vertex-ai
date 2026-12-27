#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Decisions.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Decisions.Create.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.QueryDeployedModels.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.QueryDeployedModels.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.List.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Create.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Get.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Update.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Update.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Delete.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Disable.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Disable.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.Enable.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.Enable.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Detectors.ListRevisions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Detectors.ListRevisions.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Create.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.ComputeTokens.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.ComputeTokens.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.CountTokens.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.CountTokens.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.List.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Create.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Get.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.UpdateProjectIdLocationIdEndpointIdQuery.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.UpdateProjectIdLocationIdEndpointIdQuery.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Delete.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployModel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployModel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectPredict.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectPredict.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectRawPredict.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectRawPredict.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Explain.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Explain.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.FetchPredictOperation.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.FetchPredictOperation.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.GenerateContent.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.GenerateContent.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.MutateDeployedModel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.MutateDeployedModel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.Predict.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Predict.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.PredictLongRunning.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.PredictLongRunning.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.RawPredict.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.RawPredict.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.ServerStreamingPredict.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.ServerStreamingPredict.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamGenerateContent.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamGenerateContent.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamRawPredict.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamRawPredict.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.UndeployModel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.UndeployModel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.Endpoints.UpdateProjectIdLocationIdEndpointIdRequest.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.Endpoints.UpdateProjectIdLocationIdEndpointIdRequest.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Import.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Import.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.WaitOperationId.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.BatchCreate.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.BatchCreate.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.WaitOperationId.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Get.route) }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.WaitOperationId.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.DirectWrite.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.DirectWrite.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FetchFeatureValues.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FetchFeatureValues.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GenerateFetchAccessToken.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GenerateFetchAccessToken.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SearchNearestEntities.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SearchNearestEntities.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SetIamPolicy.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Sync.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Sync.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.TestIamPermissions.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.TestIamPermissions.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.WaitOperationId.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.WaitOperationId.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.List.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Create.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Get.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Update.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Delete.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.GetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.GetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.SetIamPolicy.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.SetIamPolicy.route)
            }
            Self.record("GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.TestIamPermissions.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.TestIamPermissions.route)
            }
        }
    }
#endif
