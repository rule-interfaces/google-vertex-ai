#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_VertexAI_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.List.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Cancel.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.List.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Wait.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.List.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Create.route", expected: 3) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Create.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Update.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Update.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ExportTensorboardTimeSeries.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ExportTensorboardTimeSeries.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Read.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Read.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ReadBlobData.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.ReadBlobData.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.BatchCreate.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.BatchCreate.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.List.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Create.route", expected: 6) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Create.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Get.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Update.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Update.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Delete.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Write.route", expected: 2) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Write.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.BatchCreate.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.BatchCreate.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Create.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Create.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Update.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Update.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Write.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Write.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.BatchRead.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.BatchRead.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.List.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Get.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Update.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Update.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadSize.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadSize.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadUsage.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Tensorboards.ReadUsage.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Create.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Create.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.List.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Create.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Get.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.TuningJobs.RebaseTunedModel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.TuningJobs.RebaseTunedModel.route)
            }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Voices.Create.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Voices.Create.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Voices.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Voices.Delete.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Voices.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Voices.Get.route) }
            Self.record("GoogleVertexAIContracts6.Projects.Locations.Voices.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Projects.Locations.Voices.List.route) }
            Self.record("GoogleVertexAIContracts6.BatchPredictionJobs.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.BatchPredictionJobs.List.route) }
            Self.record("GoogleVertexAIContracts6.BatchPredictionJobs.Create.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.BatchPredictionJobs.Create.route) }
            Self.record("GoogleVertexAIContracts6.BatchPredictionJobs.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.BatchPredictionJobs.Get.route) }
            Self.record("GoogleVertexAIContracts6.CustomJobs.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.CustomJobs.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.CustomJobs.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.CustomJobs.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.CustomJobs.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.CustomJobs.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts6.CustomJobs.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.CustomJobs.Operations.List.route) }
            Self.record("GoogleVertexAIContracts6.CustomJobs.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.CustomJobs.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts6.DataLabelingJobs.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.DataLabelingJobs.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.DataLabelingJobs.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts6.DataLabelingJobs.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.DataLabelingJobs.Operations.List.route) }
            Self.record("GoogleVertexAIContracts6.DataLabelingJobs.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.DataLabelingJobs.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Cancel.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Get.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Delete.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Delete.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.List.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Wait.route", expected: 5) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Operations.Cancel.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Operations.Delete.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Operations.List.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Operations.List.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DataItems.Operations.Wait.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DataItems.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.List.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.Create.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.Create.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.Get.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.Update.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.Update.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.Delete.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.DatasetVersions.Restore.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.DatasetVersions.Restore.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Operations.List.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Get.route", expected: 4) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Datasets.List.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.List.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Create.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Create.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Get.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Get.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Update.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Update.route) }
            Self.record("GoogleVertexAIContracts6.Datasets.Delete.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Datasets.Delete.route) }
            Self.record("GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Cancel.route)
            }
            Self.record("GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Get.route)
            }
            Self.record("GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Delete.route)
            }
            Self.record("GoogleVertexAIContracts6.DeploymentResourcePools.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.List.route)
            }
            Self.record("GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Wait.route", expected: 4) {
                Benchmark.consume(GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Wait.route)
            }
            Self.record("GoogleVertexAIContracts6.Endpoints.Chat.Completions.Create.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Chat.Completions.Create.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Operations.Cancel.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Operations.Cancel.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Operations.Get.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Operations.Get.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Operations.Delete.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Operations.Delete.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Operations.List.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Operations.List.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Operations.Wait.route", expected: 3) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Operations.Wait.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.ComputeTokens.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.ComputeTokens.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.CountTokens.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.CountTokens.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.FetchPredictOperation.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.FetchPredictOperation.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.GenerateContent.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.GenerateContent.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.Predict.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.Predict.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.PredictLongRunning.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.PredictLongRunning.route) }
            Self.record("GoogleVertexAIContracts6.Endpoints.StreamGenerateContent.route", expected: 2) { Benchmark.consume(GoogleVertexAIContracts6.Endpoints.StreamGenerateContent.route) }
        }
    }
#endif
