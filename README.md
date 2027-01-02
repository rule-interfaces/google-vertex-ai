# google-vertex-ai

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole API of Google's Vertex AI (aiplatform.v1), generated as typed Swift.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-vertex-ai", branch: "main")`
- `.product(name: "Google VertexAI", package: "google-vertex-ai")`
- `.product(name: "Google VertexAI HTTP Client", package: "google-vertex-ai")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google VertexAI Test Support", package: "google-vertex-ai")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

An API key asks Google's models without a project, in Google's express mode, which is a preview. `http` is an `HTTP.Client`:

```swift
let client = Google.VertexAI.client(key: try Google.VertexAI.Key(key), over: http)
let gemini = Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("gemini-2.5-flash")
for try await part in try await gemini.streamGenerateContent(contents: [.init(parts: [.init(text: "Hello")], role: "user")]) {
    print(part.candidates?.first?.content?.parts?.first?.text ?? "")
}
```

With a project, sign with an access token and send the calls to the address of the location:

```swift
let client = try Google.VertexAI.client(access: token, origin: Google.VertexAI.origin(location: "europe-west4")!, over: http)
let models = Google.VertexAI.Path(Google.VertexAI.API(over: client)).project("my-project").location("europe-west4").publisher("google")
```

`swift run --traits Generator "Google VertexAI Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.

## Products

- `Google VertexAI` (library)
- `Google VertexAI HTTP Client` (library)
- `Google VertexAI Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Google_VertexAI

- `Google.VertexAI.Key` (struct)
- `Google.VertexAI.Path.BatchPredictionJob` (struct)
- `Google.VertexAI.Path.CustomJob` (struct)
- `Google.VertexAI.Path.CustomJob.Operation` (struct)
- `Google.VertexAI.Path.CustomJob.Operations` (struct)
- `Google.VertexAI.Path.DataLabelingJob` (struct)
- `Google.VertexAI.Path.DataLabelingJob.Operation` (struct)
- `Google.VertexAI.Path.DataLabelingJob.Operations` (struct)
- `Google.VertexAI.Path.Dataset` (struct)
- `Google.VertexAI.Path.Dataset.AnnotationSpec` (struct)
- `Google.VertexAI.Path.Dataset.AnnotationSpec.Operation` (struct)
- `Google.VertexAI.Path.Dataset.AnnotationSpec.Operations` (struct)
- `Google.VertexAI.Path.Dataset.AnnotationSpecs` (struct)
- `Google.VertexAI.Path.Dataset.DataItem` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Annotation` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Annotation.Operation` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Annotation.Operations` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Annotations` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Operation` (struct)
- `Google.VertexAI.Path.Dataset.DataItem.Operations` (struct)
- `Google.VertexAI.Path.Dataset.DataItems` (struct)
- `Google.VertexAI.Path.Dataset.DatasetVersion` (struct)
- `Google.VertexAI.Path.Dataset.DatasetVersions` (struct)
- `Google.VertexAI.Path.Dataset.Operation` (struct)
- `Google.VertexAI.Path.Dataset.Operations` (struct)
- `Google.VertexAI.Path.Dataset.SavedQueries` (struct)
- `Google.VertexAI.Path.Dataset.SavedQuery` (struct)
- `Google.VertexAI.Path.Dataset.SavedQuery.Operation` (struct)
- `Google.VertexAI.Path.Dataset.SavedQuery.Operations` (struct)
- `Google.VertexAI.Path.DeploymentResourcePool` (struct)
- `Google.VertexAI.Path.DeploymentResourcePool.Operation` (struct)
- `Google.VertexAI.Path.DeploymentResourcePool.Operations` (struct)
- `Google.VertexAI.Path.Endpoint` (struct)
- `Google.VertexAI.Path.Endpoint.Chat` (struct)
- `Google.VertexAI.Path.Endpoint.Chat.Completions` (struct)
- `Google.VertexAI.Path.Endpoint.Operation` (struct)
- `Google.VertexAI.Path.Endpoint.Operations` (struct)
- `Google.VertexAI.Path.FeatureGroup` (struct)
- `Google.VertexAI.Path.FeatureGroup.Feature` (struct)
- `Google.VertexAI.Path.FeatureGroup.Feature.Operation` (struct)
- `Google.VertexAI.Path.FeatureGroup.Feature.Operations` (struct)
- `Google.VertexAI.Path.FeatureGroup.Features` (struct)
- `Google.VertexAI.Path.FeatureGroup.Operation` (struct)
- `Google.VertexAI.Path.FeatureGroup.Operations` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.FeatureView` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.FeatureView.Operation` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.FeatureView.Operations` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.FeatureViews` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.Operation` (struct)
- `Google.VertexAI.Path.FeatureOnlineStore.Operations` (struct)
- `Google.VertexAI.Path.Featurestore` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Feature` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Feature.Operation` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Feature.Operations` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Features` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Operation` (struct)
- `Google.VertexAI.Path.Featurestore.EntityType.Operations` (struct)
- `Google.VertexAI.Path.Featurestore.EntityTypes` (struct)
- `Google.VertexAI.Path.Featurestore.Operation` (struct)
- `Google.VertexAI.Path.Featurestore.Operations` (struct)
- `Google.VertexAI.Path.HyperparameterTuningJob` (struct)
- `Google.VertexAI.Path.HyperparameterTuningJob.Operation` (struct)
- `Google.VertexAI.Path.HyperparameterTuningJob.Operations` (struct)
- `Google.VertexAI.Path.Index` (struct)
- `Google.VertexAI.Path.Index.Operation` (struct)
- `Google.VertexAI.Path.Index.Operations` (struct)
- `Google.VertexAI.Path.IndexEndpoint` (struct)
- `Google.VertexAI.Path.IndexEndpoint.Operation` (struct)
- `Google.VertexAI.Path.IndexEndpoint.Operations` (struct)
- `Google.VertexAI.Path.Interaction` (struct)
- `Google.VertexAI.Path.MemoryBank` (struct)
- `Google.VertexAI.Path.MemoryBank.Memories` (struct)
- `Google.VertexAI.Path.MemoryBank.Memory` (struct)
- `Google.VertexAI.Path.MemoryBank.Memory.Operation` (struct)
- `Google.VertexAI.Path.MemoryBank.Memory.Operations` (struct)
- `Google.VertexAI.Path.MemoryBank.Operation` (struct)
- `Google.VertexAI.Path.MemoryBank.Operations` (struct)
- `Google.VertexAI.Path.MetadataStore` (struct)
- `Google.VertexAI.Path.MetadataStore.Artifact` (struct)
- `Google.VertexAI.Path.MetadataStore.Artifact.Operation` (struct)
- `Google.VertexAI.Path.MetadataStore.Artifact.Operations` (struct)
- `Google.VertexAI.Path.MetadataStore.Artifacts` (struct)
- `Google.VertexAI.Path.MetadataStore.Context` (struct)
- `Google.VertexAI.Path.MetadataStore.Context.Operation` (struct)
- `Google.VertexAI.Path.MetadataStore.Context.Operations` (struct)
- `Google.VertexAI.Path.MetadataStore.Contexts` (struct)
- `Google.VertexAI.Path.MetadataStore.Execution` (struct)
- `Google.VertexAI.Path.MetadataStore.Execution.Operation` (struct)
- `Google.VertexAI.Path.MetadataStore.Execution.Operations` (struct)
- `Google.VertexAI.Path.MetadataStore.Executions` (struct)
- `Google.VertexAI.Path.MetadataStore.Operation` (struct)
- `Google.VertexAI.Path.MetadataStore.Operations` (struct)
- `Google.VertexAI.Path.MigratableResource` (struct)
- `Google.VertexAI.Path.MigratableResource.Operation` (struct)
- `Google.VertexAI.Path.MigratableResource.Operations` (struct)
- `Google.VertexAI.Path.Model` (struct)
- `Google.VertexAI.Path.Model.Evaluation` (struct)
- `Google.VertexAI.Path.Model.Evaluation.Operation` (struct)
- `Google.VertexAI.Path.Model.Evaluation.Operations` (struct)
- `Google.VertexAI.Path.Model.Evaluations` (struct)
- `Google.VertexAI.Path.Model.Operation` (struct)
- `Google.VertexAI.Path.Model.Operations` (struct)
- `Google.VertexAI.Path.ModelDeploymentMonitoringJob` (struct)
- `Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operation` (struct)
- `Google.VertexAI.Path.ModelDeploymentMonitoringJob.Operations` (struct)
- `Google.VertexAI.Path.NotebookExecutionJob` (struct)
- `Google.VertexAI.Path.NotebookExecutionJob.Operation` (struct)
- `Google.VertexAI.Path.NotebookExecutionJob.Operations` (struct)
- `Google.VertexAI.Path.NotebookRuntime` (struct)
- `Google.VertexAI.Path.NotebookRuntime.Operation` (struct)
- `Google.VertexAI.Path.NotebookRuntime.Operations` (struct)
- `Google.VertexAI.Path.NotebookRuntimeTemplate` (struct)
- `Google.VertexAI.Path.NotebookRuntimeTemplate.Operation` (struct)
- `Google.VertexAI.Path.NotebookRuntimeTemplate.Operations` (struct)
- `Google.VertexAI.Path.OnlineEvaluator` (struct)
- `Google.VertexAI.Path.OnlineEvaluator.Operation` (struct)
- `Google.VertexAI.Path.OnlineEvaluator.Operations` (struct)
- `Google.VertexAI.Path.Operation` (struct)
- `Google.VertexAI.Path.PersistentResource` (struct)
- `Google.VertexAI.Path.PersistentResource.Operation` (struct)
- `Google.VertexAI.Path.PersistentResource.Operations` (struct)
- `Google.VertexAI.Path.PipelineJob` (struct)
- `Google.VertexAI.Path.PipelineJob.Operation` (struct)
- `Google.VertexAI.Path.PipelineJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.SpecialistPool` (struct)
- `Google.VertexAI.Path.Project.Location.SpecialistPool.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.SpecialistPool.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Study` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Trial` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Trial.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Trial.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Study.Trials` (struct)
- `Google.VertexAI.Path.Project.Location.TaskStore` (struct)
- `Google.VertexAI.Path.Project.Location.TaskStore.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.TaskStore.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeries` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeriesStep` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeriesStep.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Run.TimeSeriesStep.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiment.Runs` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Experiments` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboard.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.TrainingPipeline` (struct)
- `Google.VertexAI.Path.Project.Location.TrainingPipeline.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.TrainingPipeline.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.TuningJob` (struct)
- `Google.VertexAI.Path.Project.Location.TuningJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.TuningJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Voice` (struct)
- `Google.VertexAI.Path.Publisher` (struct)
- `Google.VertexAI.Path.Publisher.Model` (struct)
- `Google.VertexAI.Path.Publisher.Models` (struct)
- `Google.VertexAI.Path.RagCorpus` (struct)
- `Google.VertexAI.Path.RagCorpus.Operation` (struct)
- `Google.VertexAI.Path.RagCorpus.Operations` (struct)
- `Google.VertexAI.Path.RagCorpus.RagFile` (struct)
- `Google.VertexAI.Path.RagCorpus.RagFile.Operation` (struct)
- `Google.VertexAI.Path.RagCorpus.RagFile.Operations` (struct)
- `Google.VertexAI.Path.RagCorpus.RagFiles` (struct)
- `Google.VertexAI.Path.ReasoningEngine` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Memories` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Memory` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Memory.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Memory.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.RuntimeRevision` (struct)
- `Google.VertexAI.Path.ReasoningEngine.RuntimeRevisions` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshot.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentSnapshots` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplate.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironmentTemplates` (struct)
- `Google.VertexAI.Path.ReasoningEngine.SandboxEnvironments` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Session` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Session.Operation` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Session.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngine.Sessions` (struct)
- `Google.VertexAI.Path.Schedule` (struct)
- `Google.VertexAI.Path.Schedule.Operation` (struct)
- `Google.VertexAI.Path.Schedule.Operations` (struct)
- `Google.VertexAI.Path.SemanticGovernancePolicy` (struct)
- `Google.VertexAI.Path.SemanticGovernancePolicy.Operation` (struct)
- `Google.VertexAI.Path.SemanticGovernancePolicy.Operations` (struct)
- `Google.VertexAI.Path.ServingProfile` (struct)
- `Google.VertexAI.Path.ServingProfile.Operation` (struct)
- `Google.VertexAI.Path.ServingProfile.Operations` (struct)
- `Google.VertexAI.Path.Skill` (struct)
- `Google.VertexAI.Path.Skill.Operation` (struct)
- `Google.VertexAI.Path.Skill.Operations` (struct)
- `Google.VertexAI.Path.SpecialistPool` (struct)
- `Google.VertexAI.Path.SpecialistPool.Operation` (struct)
- `Google.VertexAI.Path.SpecialistPool.Operations` (struct)
- `Google.VertexAI.Path.Study` (struct)
- `Google.VertexAI.Path.Study.Operation` (struct)
- `Google.VertexAI.Path.Study.Operations` (struct)
- `Google.VertexAI.Path.Study.Trial` (struct)
- `Google.VertexAI.Path.Study.Trial.Operation` (struct)
- `Google.VertexAI.Path.Study.Trial.Operations` (struct)
- `Google.VertexAI.Path.Study.Trials` (struct)
- `Google.VertexAI.Path.TaskStore` (struct)
- `Google.VertexAI.Path.TaskStore.Operation` (struct)
- `Google.VertexAI.Path.TaskStore.Operations` (struct)
- `Google.VertexAI.Path.Tensorboard` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Operation` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Operations` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.Operation` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.Operations` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeries` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operation` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Run.TimeSeriesStep.Operations` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiment.Runs` (struct)
- `Google.VertexAI.Path.Tensorboard.Experiments` (struct)
- `Google.VertexAI.Path.Tensorboard.Operation` (struct)
- `Google.VertexAI.Path.Tensorboard.Operations` (struct)
- `Google.VertexAI.Path.TrainingPipeline` (struct)
- `Google.VertexAI.Path.TrainingPipeline.Operation` (struct)
- `Google.VertexAI.Path.TrainingPipeline.Operations` (struct)
- `Google.VertexAI.Path.TuningJob` (struct)
- `Google.VertexAI.Path.TuningJob.Operation` (struct)
- `Google.VertexAI.Path.TuningJob.Operations` (struct)

### Google_VertexAI_Calls_1

- `Google.VertexAI.API` (typealias)
- `Google.VertexAI.Path` (struct)
- `Google.VertexAI.Path.BatchPredictionJobs` (struct)
- `Google.VertexAI.Path.CustomJobs` (struct)
- `Google.VertexAI.Path.DataLabelingJobs` (struct)
- `Google.VertexAI.Path.Datasets` (struct)
- `Google.VertexAI.Path.DeploymentResourcePools` (struct)
- `Google.VertexAI.Path.Endpoints` (struct)
- `Google.VertexAI.Path.FeatureGroups` (struct)
- `Google.VertexAI.Path.FeatureOnlineStores` (struct)
- `Google.VertexAI.Path.Featurestores` (struct)
- `Google.VertexAI.Path.HyperparameterTuningJobs` (struct)
- `Google.VertexAI.Path.IndexEndpoints` (struct)
- `Google.VertexAI.Path.Indexes` (struct)
- `Google.VertexAI.Path.Interactions` (struct)
- `Google.VertexAI.Path.MemoryBanks` (struct)
- `Google.VertexAI.Path.MetadataStores` (struct)
- `Google.VertexAI.Path.MigratableResources` (struct)
- `Google.VertexAI.Path.ModelDeploymentMonitoringJobs` (struct)
- `Google.VertexAI.Path.Models` (struct)
- `Google.VertexAI.Path.NotebookExecutionJobs` (struct)
- `Google.VertexAI.Path.NotebookRuntimeTemplates` (struct)
- `Google.VertexAI.Path.NotebookRuntimes` (struct)
- `Google.VertexAI.Path.OnlineEvaluators` (struct)
- `Google.VertexAI.Path.Operations` (struct)
- `Google.VertexAI.Path.PersistentResources` (struct)
- `Google.VertexAI.Path.PipelineJobs` (struct)
- `Google.VertexAI.Path.Project` (struct)
- `Google.VertexAI.Path.Project.CacheConfig` (struct)
- `Google.VertexAI.Path.Project.Location` (struct)
- `Google.VertexAI.Path.Project.Location.Agent` (struct)
- `Google.VertexAI.Path.Project.Location.Agent.Interaction` (struct)
- `Google.VertexAI.Path.Project.Location.Agent.Interactions` (struct)
- `Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScope` (struct)
- `Google.VertexAI.Path.Project.Location.AgentAnomalyDetectionScopes` (struct)
- `Google.VertexAI.Path.Project.Location.Agents` (struct)
- `Google.VertexAI.Path.Project.Location.BatchPredictionJob` (struct)
- `Google.VertexAI.Path.Project.Location.BatchPredictionJobs` (struct)
- `Google.VertexAI.Path.Project.Location.CachedContent` (struct)
- `Google.VertexAI.Path.Project.Location.CachedContents` (struct)
- `Google.VertexAI.Path.Project.Location.CustomJob` (struct)
- `Google.VertexAI.Path.Project.Location.CustomJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.CustomJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.CustomJobs` (struct)
- `Google.VertexAI.Path.Project.Location.DataLabelingJob` (struct)
- `Google.VertexAI.Path.Project.Location.DataLabelingJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.DataLabelingJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.DataLabelingJobs` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpec.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.AnnotationSpecs` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotation.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Annotations` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItem.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DataItems` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DatasetVersion` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.DatasetVersions` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.SavedQueries` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.SavedQuery` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Dataset.SavedQuery.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Datasets` (struct)
- `Google.VertexAI.Path.Project.Location.Decisions` (struct)
- `Google.VertexAI.Path.Project.Location.DeploymentResourcePool` (struct)
- `Google.VertexAI.Path.Project.Location.DeploymentResourcePool.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.DeploymentResourcePool.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.DeploymentResourcePools` (struct)
- `Google.VertexAI.Path.Project.Location.Detector` (struct)
- `Google.VertexAI.Path.Project.Location.Detectors` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Chat` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Chat.Completions` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel.Invoke` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.DeployedModel.InvokeStep` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.DeployedModels` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Invoke` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.InvokeStep` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Response` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoint.Responses` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.GoogleStep.Science.Inference` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.Openapi` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Completions` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Embeddings` (struct)
- `Google.VertexAI.Path.Project.Location.Endpoints.Openapi.Responses` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationItem` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationItems` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationMetric` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationMetrics` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationRun` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationRuns` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationSet` (struct)
- `Google.VertexAI.Path.Project.Location.EvaluationSets` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup.Feature` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup.Features` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroups` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStores` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestores` (struct)
- `Google.VertexAI.Path.Project.Location.HyperparameterTuningJobs` (struct)
- `Google.VertexAI.Path.Project.Location.IndexEndpoints` (struct)
- `Google.VertexAI.Path.Project.Location.Indexes` (struct)
- `Google.VertexAI.Path.Project.Location.Interactions` (struct)
- `Google.VertexAI.Path.Project.Location.InteractionsHttp` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBanks` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStores` (struct)
- `Google.VertexAI.Path.Project.Location.MigratableResources` (struct)
- `Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJobs` (struct)
- `Google.VertexAI.Path.Project.Location.Models` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgents` (struct)
- `Google.VertexAI.Path.Project.Location.NasJobs` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookExecutionJobs` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplates` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntimes` (struct)
- `Google.VertexAI.Path.Project.Location.OnlineEvaluators` (struct)
- `Google.VertexAI.Path.Project.Location.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.PersistentResources` (struct)
- `Google.VertexAI.Path.Project.Location.PipelineJobs` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.File` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.File.Content` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.File.Content.Download` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.Files` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.Model` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.Model.Invoke` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.Model.InvokeStep` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.Models` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.V1` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.V1.Decisions` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.V1.Response` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.V1.Responses` (struct)
- `Google.VertexAI.Path.Project.Location.Publisher.V1.Responses.Compact` (struct)
- `Google.VertexAI.Path.Project.Location.Publishers` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpora` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.RagFile` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.RagFile.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.RagFile.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles` (struct)
- `Google.VertexAI.Path.Project.Location.RagCorpus.RagFiles.Upload` (struct)
- `Google.VertexAI.Path.Project.Location.RagEngineConfig` (struct)
- `Google.VertexAI.Path.Project.Location.RagEngineConfig.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.RagEngineConfig.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngines` (struct)
- `Google.VertexAI.Path.Project.Location.Schedules` (struct)
- `Google.VertexAI.Path.Project.Location.SemanticGovernancePolicies` (struct)
- `Google.VertexAI.Path.Project.Location.SemanticGovernancePolicyEngine` (struct)
- `Google.VertexAI.Path.Project.Location.ServingProfiles` (struct)
- `Google.VertexAI.Path.Project.Location.Skills` (struct)
- `Google.VertexAI.Path.Project.Location.SpecialistPools` (struct)
- `Google.VertexAI.Path.Project.Location.Studies` (struct)
- `Google.VertexAI.Path.Project.Location.TaskStores` (struct)
- `Google.VertexAI.Path.Project.Location.Tensorboards` (struct)
- `Google.VertexAI.Path.Project.Location.TrainingPipelines` (struct)
- `Google.VertexAI.Path.Project.Location.TuningJobs` (struct)
- `Google.VertexAI.Path.Project.Location.Voices` (struct)
- `Google.VertexAI.Path.Project.Locations` (struct)
- `Google.VertexAI.Path.Projects` (struct)
- `Google.VertexAI.Path.Publishers` (struct)
- `Google.VertexAI.Path.RagCorpora` (struct)
- `Google.VertexAI.Path.RagEngineConfig` (struct)
- `Google.VertexAI.Path.RagEngineConfig.Operation` (struct)
- `Google.VertexAI.Path.RagEngineConfig.Operations` (struct)
- `Google.VertexAI.Path.ReasoningEngines` (struct)
- `Google.VertexAI.Path.Schedules` (struct)
- `Google.VertexAI.Path.SemanticGovernancePolicies` (struct)
- `Google.VertexAI.Path.ServingProfiles` (struct)
- `Google.VertexAI.Path.Skills` (struct)
- `Google.VertexAI.Path.SpecialistPools` (struct)
- `Google.VertexAI.Path.Studies` (struct)
- `Google.VertexAI.Path.TaskStores` (struct)
- `Google.VertexAI.Path.Tensorboards` (struct)
- `Google.VertexAI.Path.TrainingPipelines` (struct)
- `Google.VertexAI.Path.TuningJobs` (struct)
- `GoogleVertexAIContracts` (enum)
- `GoogleVertexAIContracts.API` (struct)
- `GoogleVertexAIContracts.API.BatchPredictionJobs` (typealias)
- `GoogleVertexAIContracts.API.CustomJobs` (typealias)
- `GoogleVertexAIContracts.API.DataLabelingJobs` (typealias)
- `GoogleVertexAIContracts.API.Datasets` (typealias)
- `GoogleVertexAIContracts.API.DeploymentResourcePools` (typealias)
- `GoogleVertexAIContracts.API.Endpoints` (typealias)
- `GoogleVertexAIContracts.API.FeatureGroups` (typealias)
- `GoogleVertexAIContracts.API.FeatureOnlineStores` (typealias)
- `GoogleVertexAIContracts.API.Featurestores` (typealias)
- `GoogleVertexAIContracts.API.HyperparameterTuningJobs` (typealias)
- `GoogleVertexAIContracts.API.IndexEndpoints` (typealias)
- `GoogleVertexAIContracts.API.Indexes` (typealias)
- `GoogleVertexAIContracts.API.Interactions` (typealias)
- `GoogleVertexAIContracts.API.Interface` (protocol)
- `GoogleVertexAIContracts.API.MemoryBanks` (typealias)
- `GoogleVertexAIContracts.API.MetadataStores` (typealias)
- `GoogleVertexAIContracts.API.MigratableResources` (typealias)
- `GoogleVertexAIContracts.API.ModelDeploymentMonitoringJobs` (typealias)
- `GoogleVertexAIContracts.API.Models` (typealias)
- `GoogleVertexAIContracts.API.NotebookExecutionJobs` (typealias)
- `GoogleVertexAIContracts.API.NotebookRuntimeTemplates` (typealias)
- `GoogleVertexAIContracts.API.NotebookRuntimes` (typealias)
- `GoogleVertexAIContracts.API.OnlineEvaluators` (typealias)
- `GoogleVertexAIContracts.API.Operations` (typealias)
- `GoogleVertexAIContracts.API.PersistentResources` (typealias)
- `GoogleVertexAIContracts.API.PipelineJobs` (typealias)
- `GoogleVertexAIContracts.API.Projects` (typealias)
- `GoogleVertexAIContracts.API.Publishers` (typealias)
- `GoogleVertexAIContracts.API.RagCorpora` (typealias)
- `GoogleVertexAIContracts.API.RagEngineConfig` (typealias)
- `GoogleVertexAIContracts.API.ReasoningEngines` (typealias)
- `GoogleVertexAIContracts.API.Request` (enum)
- `GoogleVertexAIContracts.API.Request.EvaluateDataset` (struct)
- `GoogleVertexAIContracts.API.Request.EvaluateInstances` (struct)
- `GoogleVertexAIContracts.API.Request.GenerateInstanceRubrics` (struct)
- `GoogleVertexAIContracts.API.Schedules` (typealias)
- `GoogleVertexAIContracts.API.SemanticGovernancePolicies` (typealias)
- `GoogleVertexAIContracts.API.ServingProfiles` (typealias)
- `GoogleVertexAIContracts.API.Skills` (typealias)
- `GoogleVertexAIContracts.API.SpecialistPools` (typealias)
- `GoogleVertexAIContracts.API.Studies` (typealias)
- `GoogleVertexAIContracts.API.TaskStores` (typealias)
- `GoogleVertexAIContracts.API.Tensorboards` (typealias)
- `GoogleVertexAIContracts.API.TrainingPipelines` (typealias)
- `GoogleVertexAIContracts.API.TuningJobs` (typealias)

### Google_VertexAI_Calls_2

- `Google.VertexAI.Path.Project.Location.FeatureGroup.Feature.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup.Feature.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureGroup.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.FeatureViewSync` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.FeatureViewSyncs` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureView.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.FeatureViews` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.FeatureOnlineStore.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Feature.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Features` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityType.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.EntityTypes` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Featurestore.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.HyperparameterTuningJob` (struct)
- `Google.VertexAI.Path.Project.Location.HyperparameterTuningJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.HyperparameterTuningJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Index` (struct)
- `Google.VertexAI.Path.Project.Location.Index.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Index.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.IndexEndpoint` (struct)
- `Google.VertexAI.Path.Project.Location.IndexEndpoint.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.IndexEndpoint.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Interaction` (struct)
- `Google.VertexAI.Path.Project.Location.InteractionsHttpStep` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memories` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memory` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revision` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Memory.Revisions` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MemoryBank.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Artifact` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Artifact.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Artifact.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Artifacts` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Context` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Context.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Context.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Contexts` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Execution` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Execution.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Execution.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Executions` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchema` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.MetadataSchemas` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MetadataStore.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MigratableResource` (struct)
- `Google.VertexAI.Path.Project.Location.MigratableResource.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.MigratableResource.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Model` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluation` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluation.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluation.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluation.Slice` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluation.Slices` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Evaluations` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Model.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob` (struct)
- `Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ModelDeploymentMonitoringJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgent` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocation` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSession.AnalyzedInvocations` (struct)
- `Google.VertexAI.Path.Project.Location.MonitoredAgent.AnalyzedSessions` (struct)
- `Google.VertexAI.Path.Project.Location.NasJob` (struct)
- `Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetail` (struct)
- `Google.VertexAI.Path.Project.Location.NasJob.NasTrialDetails` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookExecutionJob` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookExecutionJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookExecutionJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntime` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntime.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntime.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.NotebookRuntimeTemplate.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.OnlineEvaluator` (struct)
- `Google.VertexAI.Path.Project.Location.OnlineEvaluator.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.OnlineEvaluator.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.PersistentResource` (struct)
- `Google.VertexAI.Path.Project.Location.PersistentResource.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.PersistentResource.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.PipelineJob` (struct)
- `Google.VertexAI.Path.Project.Location.PipelineJob.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.PipelineJob.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memories` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revision` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Memory.Revisions` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.RuntimeRevision` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.RuntimeRevisions` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironment` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironment.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironment.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshots` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplate.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentTemplates` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironments` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Session` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Session.Events` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Session.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Session.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ReasoningEngine.Sessions` (struct)
- `Google.VertexAI.Path.Project.Location.Schedule` (struct)
- `Google.VertexAI.Path.Project.Location.Schedule.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Schedule.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy` (struct)
- `Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.SemanticGovernancePolicy.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.ServingProfile` (struct)
- `Google.VertexAI.Path.Project.Location.ServingProfile.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.ServingProfile.Operations` (struct)
- `Google.VertexAI.Path.Project.Location.Skill` (struct)
- `Google.VertexAI.Path.Project.Location.Skill.Operation` (struct)
- `Google.VertexAI.Path.Project.Location.Skill.Operations` (struct)

### Google_VertexAI_Contracts_1

- `GoogleVertexAIContracts1` (enum)
- `GoogleVertexAIContracts1.Projects` (enum)
- `GoogleVertexAIContracts1.Projects.Locations` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.Create.State` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SearchQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Agents.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CachedContents.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Request.GetQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.GetQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Export` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Import` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SearchDataItemsQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download.Request.MediaHeaders.Values` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContents` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokens` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokens` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContent` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.TaskType` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperation` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContent` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.Predict` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunning` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredict` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.StreamGenerateContent` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamGenerateContent.Part` (typealias)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.Import` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload.RequestValues.CallAsFunction` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Create` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Interface` (protocol)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Deprovision` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update` (struct)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.Update.State` (enum)
- `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine.Request.UpdateQuery` (struct)

### Google_VertexAI_Contracts_2

- `GoogleVertexAIContracts2` (enum)
- `GoogleVertexAIContracts2.Projects` (enum)
- `GoogleVertexAIContracts2.Projects.Locations` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Decisions` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Decisions.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Decisions.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.QueryDeployedModelsQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.State` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Enable` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.GetQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListRevisionsQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update.State` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokens` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokens` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModel` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredict` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredict` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Explain` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperation` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContent` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModel` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Predict` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunning` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredict` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.StreamGenerateContent` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModel` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateProjectIdLocationIdEndpointIdQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateProjectIdLocationIdEndpointIdQuery2` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateProjectIdLocationIdEndpointIdRequest` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamGenerateContent.Part` (typealias)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.Create.EvaluationItemType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.Create.State` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Import` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.BatchCreate` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Create.ValueType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.Update.ValueType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Create.ServiceAgentType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.Update.ServiceAgentType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Create.ServiceAgentType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.DirectWrite` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.FetchFeatureValues.DataFormat` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SearchNearestEntities` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.Update.ServiceAgentType` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Create.State` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.ListQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update` (struct)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.Update.State` (enum)
- `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Request.UpdateQuery` (struct)

### Google_VertexAI_Contracts_3

- `GoogleVertexAIContracts3` (enum)
- `GoogleVertexAIContracts3.Projects` (enum)
- `GoogleVertexAIContracts3.Projects.Locations` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.BatchCreate` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Create.ValueType` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.Update.ValueType` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ExportFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ImportFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.ReadFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.StreamingReadFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Request.WriteFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.BatchReadFeatureValues` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Create.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SearchFeaturesQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.Update.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.DeployIndex` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.FindNeighbors` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndex.DeploymentTier` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.MutateDeployedIndexQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.ReadIndexDatapoints` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UndeployIndex` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Create.IndexUpdateMethod` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapoints` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update.IndexUpdateMethod` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapoints` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Interactions` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Interactions.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.Interactions.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.Interactions.Request.CreateStream` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp.Request.GetQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Generate` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Generate.MetadataMergeStrategy` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Purge` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Retrieve` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Retrieve.MemoryTypes` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Rollback` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Request.IngestEvents.MetadataMergeStrategy` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Create.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Purge` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.QueryArtifactLineageSubgraphQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.Update.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextArtifactsAndExecutions` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.AddContextChildren` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Purge` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.RemoveContextChildren` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.AddExecutionEvents` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Create.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Purge` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.Update.State` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.Create.SchemaType` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request` (enum)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.Create` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Request.ListQuery` (struct)

### Google_VertexAI_Contracts_4

- `GoogleVertexAIContracts4` (enum)
- `GoogleVertexAIContracts4.Projects` (enum)
- `GoogleVertexAIContracts4.Projects.Locations` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.BatchMigrate` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.Search` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.ScheduleState` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.SearchModelDeploymentMonitoringStatsAnomalies` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.ScheduleState` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.Update.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.Import` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.BatchImport` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.Copy` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.Export` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListCheckpointsQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.ListVersionsQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.MergeVersionAliases` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.Update.SupportedDeploymentResourcesTypes` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateExplanationDataset` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Models.Request.Upload` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.AggregateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.GetQuery.View` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.Request.ListQuery.View` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NasJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.Create.JobState` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.GetQuery.View` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Request.ListQuery.View` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Create.NotebookRuntimeType` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetDefault` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.Update.NotebookRuntimeType` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.Assign` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Create.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.Update.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Create.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.Update.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchCancel` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.BatchDelete` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Request.ListQuery` (struct)

### Google_VertexAI_Contracts_5

- `GoogleVertexAIContracts5` (enum)
- `GoogleVertexAIContracts5.Projects` (enum)
- `GoogleVertexAIContracts5.Projects.Locations` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Generate.MetadataMergeStrategy` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.IngestEvents.MetadataMergeStrategy` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Purge` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Retrieve.MemoryTypes` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Rollback` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCode` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetIamPolicyQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicy` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.StreamQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.TestIamPermissionsQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.StreamQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Create.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Execute` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.AppendEvent` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Compact` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Create.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Resume` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.Update.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Schedules.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Create.Scope` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.Update.Scope` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Skills` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Update` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Create.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Request.Lookup` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Interface` (protocol)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurement` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Complete` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.State` (enum)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListQuery` (struct)
- `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Suggest` (struct)

### Google_VertexAI_Contracts_6

- `GoogleVertexAIContracts6` (enum)
- `GoogleVertexAIContracts6.BatchPredictionJobs` (struct)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Interface` (protocol)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Request` (enum)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Request.Create` (struct)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts6.BatchPredictionJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.CustomJobs` (struct)
- `GoogleVertexAIContracts6.CustomJobs.Interface` (protocol)
- `GoogleVertexAIContracts6.CustomJobs.Operations` (struct)
- `GoogleVertexAIContracts6.CustomJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.CustomJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts6.CustomJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.CustomJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.DataLabelingJobs` (struct)
- `GoogleVertexAIContracts6.DataLabelingJobs.Interface` (protocol)
- `GoogleVertexAIContracts6.DataLabelingJobs.Operations` (struct)
- `GoogleVertexAIContracts6.DataLabelingJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.DataLabelingJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Datasets` (struct)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs` (struct)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations` (struct)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.DataItems.Operations` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.DataItems.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.DataItems.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DataItems.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.Create` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.GetQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.Update` (struct)
- `GoogleVertexAIContracts6.Datasets.DatasetVersions.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.Operations` (struct)
- `GoogleVertexAIContracts6.Datasets.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.Request.Create` (struct)
- `GoogleVertexAIContracts6.Datasets.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Request.GetQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.Request.Update` (struct)
- `GoogleVertexAIContracts6.Datasets.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.SavedQueries` (struct)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations` (struct)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.DeploymentResourcePools` (struct)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Interface` (protocol)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Operations` (struct)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request` (enum)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.DeploymentResourcePools.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Endpoints` (struct)
- `GoogleVertexAIContracts6.Endpoints.Chat` (struct)
- `GoogleVertexAIContracts6.Endpoints.Chat.Completions` (struct)
- `GoogleVertexAIContracts6.Endpoints.Chat.Completions.Interface` (protocol)
- `GoogleVertexAIContracts6.Endpoints.Chat.Interface` (protocol)
- `GoogleVertexAIContracts6.Endpoints.Interface` (protocol)
- `GoogleVertexAIContracts6.Endpoints.Operations` (struct)
- `GoogleVertexAIContracts6.Endpoints.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Endpoints.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Endpoints.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Endpoints.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request` (enum)
- `GoogleVertexAIContracts6.Endpoints.Request.ComputeTokens` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.CountTokens` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.FetchPredictOperation` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.GenerateContent` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.Predict` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.PredictLongRunning` (struct)
- `GoogleVertexAIContracts6.Endpoints.Request.StreamGenerateContent` (struct)
- `GoogleVertexAIContracts6.Endpoints.StreamGenerateContent.Part` (typealias)
- `GoogleVertexAIContracts6.Projects` (enum)
- `GoogleVertexAIContracts6.Projects.Locations` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.BatchCreate` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Update` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Request.Write` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.BatchCreate` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Update` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Request.Write` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Create.ValueType` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ExportTensorboardTimeSeries` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadBlobDataQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.ReadQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.Update.ValueType` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.BatchReadQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.Update` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.Create.State` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.Create.State` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.ListQuery` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Request.RebaseTunedModel` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Voices` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Voices.Interface` (protocol)
- `GoogleVertexAIContracts6.Projects.Locations.Voices.Request` (enum)
- `GoogleVertexAIContracts6.Projects.Locations.Voices.Request.Create` (struct)
- `GoogleVertexAIContracts6.Projects.Locations.Voices.Request.ListQuery` (struct)

### Google_VertexAI_Contracts_7

- `GoogleVertexAIContracts7` (enum)
- `GoogleVertexAIContracts7.FeatureGroups` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Features` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Operations` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request` (enum)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Features.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureGroups.Operations` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureGroups.Operations.Request` (enum)
- `GoogleVertexAIContracts7.FeatureGroups.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts7.FeatureGroups.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request` (enum)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Operations` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Request` (enum)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Request.WaitOperationIdQuery` (struct)
- `GoogleVertexAIContracts7.FeatureOnlineStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.Operations` (struct)
- `GoogleVertexAIContracts7.Featurestores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Featurestores.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Featurestores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Featurestores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs` (struct)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Interface` (protocol)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations` (struct)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.IndexEndpoints` (struct)
- `GoogleVertexAIContracts7.IndexEndpoints.Interface` (protocol)
- `GoogleVertexAIContracts7.IndexEndpoints.Operations` (struct)
- `GoogleVertexAIContracts7.IndexEndpoints.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.IndexEndpoints.Operations.Request` (enum)
- `GoogleVertexAIContracts7.IndexEndpoints.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.IndexEndpoints.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Indexes` (struct)
- `GoogleVertexAIContracts7.Indexes.Interface` (protocol)
- `GoogleVertexAIContracts7.Indexes.Operations` (struct)
- `GoogleVertexAIContracts7.Indexes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Indexes.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Indexes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Indexes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Interactions` (struct)
- `GoogleVertexAIContracts7.Interactions.Interface` (protocol)
- `GoogleVertexAIContracts7.Interactions.Request` (enum)
- `GoogleVertexAIContracts7.Interactions.Request.PollQuery` (struct)
- `GoogleVertexAIContracts7.Interactions.Request.StreamQuery` (struct)
- `GoogleVertexAIContracts7.MemoryBanks` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Interface` (protocol)
- `GoogleVertexAIContracts7.MemoryBanks.Memories` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Interface` (protocol)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Operations` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MemoryBanks.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MemoryBanks.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MemoryBanks.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Contexts` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Executions` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Operations` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Executions.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Operations` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MetadataStores.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MetadataStores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MetadataStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.MigratableResources` (struct)
- `GoogleVertexAIContracts7.MigratableResources.Interface` (protocol)
- `GoogleVertexAIContracts7.MigratableResources.Operations` (struct)
- `GoogleVertexAIContracts7.MigratableResources.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.MigratableResources.Operations.Request` (enum)
- `GoogleVertexAIContracts7.MigratableResources.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.MigratableResources.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs` (struct)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Interface` (protocol)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations` (struct)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Models` (struct)
- `GoogleVertexAIContracts7.Models.Evaluations` (struct)
- `GoogleVertexAIContracts7.Models.Evaluations.Interface` (protocol)
- `GoogleVertexAIContracts7.Models.Evaluations.Operations` (struct)
- `GoogleVertexAIContracts7.Models.Evaluations.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Models.Evaluations.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Models.Evaluations.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Models.Evaluations.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Models.Interface` (protocol)
- `GoogleVertexAIContracts7.Models.Operations` (struct)
- `GoogleVertexAIContracts7.Models.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Models.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Models.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Models.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.NotebookExecutionJobs` (struct)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations` (struct)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Request` (enum)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimes` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimes.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookRuntimes.Operations` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimes.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request` (enum)
- `GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.NotebookRuntimes.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.OnlineEvaluators` (struct)
- `GoogleVertexAIContracts7.OnlineEvaluators.Interface` (protocol)
- `GoogleVertexAIContracts7.OnlineEvaluators.Operations` (struct)
- `GoogleVertexAIContracts7.OnlineEvaluators.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request` (enum)
- `GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.OnlineEvaluators.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Operations` (struct)
- `GoogleVertexAIContracts7.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.Operations.Request` (enum)
- `GoogleVertexAIContracts7.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.PersistentResources` (struct)
- `GoogleVertexAIContracts7.PersistentResources.Interface` (protocol)
- `GoogleVertexAIContracts7.PersistentResources.Operations` (struct)
- `GoogleVertexAIContracts7.PersistentResources.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.PersistentResources.Operations.Request` (enum)
- `GoogleVertexAIContracts7.PersistentResources.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.PersistentResources.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.PipelineJobs` (struct)
- `GoogleVertexAIContracts7.PipelineJobs.Interface` (protocol)
- `GoogleVertexAIContracts7.PipelineJobs.Operations` (struct)
- `GoogleVertexAIContracts7.PipelineJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.PipelineJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts7.PipelineJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.PipelineJobs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.Publishers` (struct)
- `GoogleVertexAIContracts7.Publishers.Interface` (protocol)
- `GoogleVertexAIContracts7.Publishers.Models` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Interface` (protocol)
- `GoogleVertexAIContracts7.Publishers.Models.Request` (enum)
- `GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokens` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.CountTokens` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperation` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContent` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.View` (enum)
- `GoogleVertexAIContracts7.Publishers.Models.Request.Predict` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunning` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.Request.StreamGenerateContent` (struct)
- `GoogleVertexAIContracts7.Publishers.Models.StreamGenerateContent.Part` (typealias)
- `GoogleVertexAIContracts7.RagCorpora` (struct)
- `GoogleVertexAIContracts7.RagCorpora.Interface` (protocol)
- `GoogleVertexAIContracts7.RagCorpora.Operations` (struct)
- `GoogleVertexAIContracts7.RagCorpora.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.RagCorpora.Operations.Request` (enum)
- `GoogleVertexAIContracts7.RagCorpora.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.RagCorpora.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles` (struct)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Interface` (protocol)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations` (struct)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Interface` (protocol)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request` (enum)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request.WaitQuery` (struct)

### Google_VertexAI_Contracts_8

- `GoogleVertexAIContracts8` (enum)
- `GoogleVertexAIContracts8.RagEngineConfig` (struct)
- `GoogleVertexAIContracts8.RagEngineConfig.Interface` (protocol)
- `GoogleVertexAIContracts8.RagEngineConfig.Operations` (struct)
- `GoogleVertexAIContracts8.RagEngineConfig.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.RagEngineConfig.Operations.Request` (enum)
- `GoogleVertexAIContracts8.RagEngineConfig.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.RagEngineConfig.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.Create` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.CreateQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.DeleteQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCode` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.Query` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.StreamQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.Update` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.StreamQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.Create.State` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Create` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Create.State` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Execute` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Snapshot` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Schedules` (struct)
- `GoogleVertexAIContracts8.Schedules.Interface` (protocol)
- `GoogleVertexAIContracts8.Schedules.Operations` (struct)
- `GoogleVertexAIContracts8.Schedules.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Schedules.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Schedules.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Schedules.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies` (struct)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Interface` (protocol)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations` (struct)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request` (enum)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.ServingProfiles` (struct)
- `GoogleVertexAIContracts8.ServingProfiles.Interface` (protocol)
- `GoogleVertexAIContracts8.ServingProfiles.Operations` (struct)
- `GoogleVertexAIContracts8.ServingProfiles.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.ServingProfiles.Operations.Request` (enum)
- `GoogleVertexAIContracts8.ServingProfiles.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.ServingProfiles.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Skills` (struct)
- `GoogleVertexAIContracts8.Skills.Interface` (protocol)
- `GoogleVertexAIContracts8.Skills.Operations` (struct)
- `GoogleVertexAIContracts8.Skills.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Skills.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Skills.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Skills.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.SpecialistPools` (struct)
- `GoogleVertexAIContracts8.SpecialistPools.Interface` (protocol)
- `GoogleVertexAIContracts8.SpecialistPools.Operations` (struct)
- `GoogleVertexAIContracts8.SpecialistPools.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.SpecialistPools.Operations.Request` (enum)
- `GoogleVertexAIContracts8.SpecialistPools.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.SpecialistPools.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Studies` (struct)
- `GoogleVertexAIContracts8.Studies.Interface` (protocol)
- `GoogleVertexAIContracts8.Studies.Operations` (struct)
- `GoogleVertexAIContracts8.Studies.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Studies.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Studies.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Studies.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Studies.Trials` (struct)
- `GoogleVertexAIContracts8.Studies.Trials.Interface` (protocol)
- `GoogleVertexAIContracts8.Studies.Trials.Operations` (struct)
- `GoogleVertexAIContracts8.Studies.Trials.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Studies.Trials.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Studies.Trials.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Studies.Trials.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.TaskStores` (struct)
- `GoogleVertexAIContracts8.TaskStores.Interface` (protocol)
- `GoogleVertexAIContracts8.TaskStores.Operations` (struct)
- `GoogleVertexAIContracts8.TaskStores.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.TaskStores.Operations.Request` (enum)
- `GoogleVertexAIContracts8.TaskStores.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.TaskStores.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Operations` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.Tensorboards.Operations.Request` (enum)
- `GoogleVertexAIContracts8.Tensorboards.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.Tensorboards.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.TrainingPipelines` (struct)
- `GoogleVertexAIContracts8.TrainingPipelines.Interface` (protocol)
- `GoogleVertexAIContracts8.TrainingPipelines.Operations` (struct)
- `GoogleVertexAIContracts8.TrainingPipelines.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.TrainingPipelines.Operations.Request` (enum)
- `GoogleVertexAIContracts8.TrainingPipelines.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.TrainingPipelines.Operations.Request.WaitQuery` (struct)
- `GoogleVertexAIContracts8.TuningJobs` (struct)
- `GoogleVertexAIContracts8.TuningJobs.Interface` (protocol)
- `GoogleVertexAIContracts8.TuningJobs.Operations` (struct)
- `GoogleVertexAIContracts8.TuningJobs.Operations.Interface` (protocol)
- `GoogleVertexAIContracts8.TuningJobs.Operations.Request` (enum)
- `GoogleVertexAIContracts8.TuningJobs.Operations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts8.TuningJobs.Operations.Request.WaitQuery` (struct)

### Google_VertexAI_Contracts_9

- `GoogleVertexAIContracts9` (enum)
- `GoogleVertexAIContracts9.Projects` (struct)
- `GoogleVertexAIContracts9.Projects.CacheConfig` (struct)
- `GoogleVertexAIContracts9.Projects.CacheConfig.Interface` (protocol)
- `GoogleVertexAIContracts9.Projects.CacheConfig.Request` (enum)
- `GoogleVertexAIContracts9.Projects.CacheConfig.Request.Update` (struct)
- `GoogleVertexAIContracts9.Projects.CacheConfig.Request.UpdateQuery` (struct)
- `GoogleVertexAIContracts9.Projects.Interface` (protocol)
- `GoogleVertexAIContracts9.Projects.Locations` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.AgentAnomalyDetectionScopes` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Agents` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.BatchPredictionJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.CachedContents` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.CustomJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.DataLabelingJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Datasets` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Decisions` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.DeploymentResourcePools` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Detectors` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Endpoints` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.EvaluationItems` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.EvaluationMetrics` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.EvaluationRuns` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.EvaluationSets` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.FeatureGroups` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.FeatureOnlineStores` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Featurestores` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.HyperparameterTuningJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.IndexEndpoints` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Indexes` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Interactions` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.InteractionsHttp` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Interface` (protocol)
- `GoogleVertexAIContracts9.Projects.Locations.MemoryBanks` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.MetadataStores` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.MigratableResources` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.ModelDeploymentMonitoringJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Models` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.MonitoredAgents` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.NasJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.NotebookExecutionJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.NotebookRuntimeTemplates` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.NotebookRuntimes` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.OnlineEvaluators` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Operations` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.PersistentResources` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.PipelineJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Publishers` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.RagCorpora` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.RagEngineConfig` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.ReasoningEngines` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Request` (enum)
- `GoogleVertexAIContracts9.Projects.Locations.Request.AskContexts` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.AsyncRetrieveContexts` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.AugmentPrompt` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.CorroborateContent` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.Deploy` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateDataset` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.EvaluateInstances` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.GenerateInstanceRubrics` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.GenerateLossClusters` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.GenerateSyntheticData` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.GenerateUserScenarios` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.ListQuery` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Request.RetrieveContexts` (struct)
- `GoogleVertexAIContracts9.Projects.Locations.Schedules` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.SemanticGovernancePolicies` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.SemanticGovernancePolicyEngine` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.ServingProfiles` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Skills` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.SpecialistPools` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Studies` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.TaskStores` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Tensorboards` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.TrainingPipelines` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.TuningJobs` (typealias)
- `GoogleVertexAIContracts9.Projects.Locations.Voices` (typealias)

### Google_VertexAI_Test_Support

- `GoogleVertexAIContracts.API.Laws` (enum)

### Google_VertexAI_Types

- `Google.VertexAI.Failure` (enum)
- `Google.VertexAI.Failure.Explanation` (struct)
- `Google.VertexAI.Failure.Refusal` (struct)
- `Google.VertexAI.Failure.Refusal.Body` (typealias)
- `Google.VertexAI.Failure.Refusal.Buffer` (typealias)
- `Google.VertexAI.Failure.Refusal.Failure` (typealias)
- `Google.VertexAI.Failure.Refusal.Input` (typealias)
- `Google.VertexAI.Failure.Refusal.Output` (typealias)
- `Google.VertexAI.GenaiVertexV1AgentInteraction` (struct)
- `Google.VertexAI.GenaiVertexV1CodeExecutionResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1Content` (struct)
- `Google.VertexAI.GenaiVertexV1ContentList` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionRequestQuestion` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContent` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContent.ProcessingType` (enum)
- `Google.VertexAI.GenaiVertexV1DocumentContent.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1DynamicAgentConfig` (struct)
- `Google.VertexAI.GenaiVertexV1Field` (struct)
- `Google.VertexAI.GenaiVertexV1Function` (struct)
- `Google.VertexAI.GenaiVertexV1FunctionCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1FunctionResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1FunctionResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1GenerationConfig` (struct)
- `Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingLevel` (enum)
- `Google.VertexAI.GenaiVertexV1GenerationConfig.ThinkingSummaries` (enum)
- `Google.VertexAI.GenaiVertexV1GenerationConfig.ToolChoiceMode` (enum)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1Interaction` (struct)
- `Google.VertexAI.GenaiVertexV1Interaction.ServiceTier` (enum)
- `Google.VertexAI.GenaiVertexV1Interaction.Status` (enum)
- `Google.VertexAI.GenaiVertexV1InteractionCompletedSseEvent` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionCreatedSseEvent` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionStreamingEvent` (struct)
- `Google.VertexAI.GenaiVertexV1ListValue` (struct)
- `Google.VertexAI.GenaiVertexV1ModelInteraction` (struct)
- `Google.VertexAI.GenaiVertexV1ModelOutputStep` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfig` (struct)
- `Google.VertexAI.GenaiVertexV1ResponseFormat` (struct)
- `Google.VertexAI.GenaiVertexV1ResponseFormatList` (struct)
- `Google.VertexAI.GenaiVertexV1Retrieval` (struct)
- `Google.VertexAI.GenaiVertexV1Retrieval.RetrievalTypes` (enum)
- `Google.VertexAI.GenaiVertexV1ServerToolResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1Step` (struct)
- `Google.VertexAI.GenaiVertexV1StepDelta` (struct)
- `Google.VertexAI.GenaiVertexV1StepDeltaData` (struct)
- `Google.VertexAI.GenaiVertexV1StepList` (struct)
- `Google.VertexAI.GenaiVertexV1StepStart` (struct)
- `Google.VertexAI.GenaiVertexV1Struct` (struct)
- `Google.VertexAI.GenaiVertexV1TextAnnotationDelta` (struct)
- `Google.VertexAI.GenaiVertexV1TextContent` (struct)
- `Google.VertexAI.GenaiVertexV1TextResponseFormat` (struct)
- `Google.VertexAI.GenaiVertexV1TextResponseFormat.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1ThoughtStep` (struct)
- `Google.VertexAI.GenaiVertexV1ThoughtSummaryDelta` (struct)
- `Google.VertexAI.GenaiVertexV1Tool` (struct)
- `Google.VertexAI.GenaiVertexV1ToolCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1ToolResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1UserInputStep` (struct)
- `Google.VertexAI.GenaiVertexV1Value` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregationOutput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregationResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregationResult.AggregationMetric` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AskContextsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AutoraterConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchReadTensorboardTimeSeriesDataResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CachedContent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Candidate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Candidate.FinishReason` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CandidateResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CandidateResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Content` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ContentMap` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ContentMapContents` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ConversationTurn` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CreateFeatureRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CreateNotebookExecutionJobRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CreatePipelineJobRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomJobSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectEntity` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployRequestDeployConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployRequestModelConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedIndex.DeploymentTier` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeploymentResourcePool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Detector` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Detector.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest.TaskType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Endpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluateDatasetRun` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluateInstancesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentConfigTools` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataAgentEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataConversationTurn` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataEvents` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceDeprecatedAgentDataTools` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceDataContents` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceMapInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem.EvaluationItemType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationMetric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationPrompt` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptPromptTemplateData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRubricConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRun.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigAutoraterConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigAgentRunConfigUserSimulatorConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricLLMBasedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricBasedMetricSpecRepeatedRubrics` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricRubricGenerationSpec.RubricContentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationSet` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EventMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpecOverride` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportTensorboardTimeSeriesDataResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStore.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValues` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponseFeatureNameValuePairList` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNearestNeighbors` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExample` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GeminiPreferenceExampleCompletion` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateInstanceRubricsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateLossClustersRequestEvaluationResultList` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectContentsSourceEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateSyntheticDataResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.MediaResolution` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig.ResponseModalities` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunk` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1HyperparameterTuningJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportRagFilesConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexEndpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IngestionDirectContentsSourceEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IntegratedGradientsAttribution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LLMBasedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAgentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedInvocationsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListBatchPredictionJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListCachedContentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListCustomJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDataLabelingJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDeploymentResourcePoolsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDetectorRevisionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDetectorsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEndpointsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEntityTypesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationItemsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationMetricsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationRunsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEvaluationSetsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListEventsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeatureGroupsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeatureOnlineStoresResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeatureViewsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeaturesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeaturestoresResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListHyperparameterTuningJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListIndexEndpointsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelDeploymentMonitoringJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationSlicesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelEvaluationsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListNasJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListNasTrialDetailsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListNotebookExecutionJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimeTemplatesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListNotebookRuntimesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListOnlineEvaluatorsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListOptimalTrialsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListPersistentResourcesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListPipelineJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListRagCorporaResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListRagFilesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentTemplatesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSchedulesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSemanticGovernancePoliciesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListServingProfilesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListStudiesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTrainingPipelinesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTrialsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTuningJobsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExample` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleConversationSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleConversationSourceEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Metric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Metric.AggregationMetrics` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Model` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Model.SupportedDeploymentResourcesTypes` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob.ScheduleState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringObjectiveConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationModelEvaluationExplanationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSlice` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSlice` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MultiSpeakerVoiceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobOutput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobOutputMultiTrialJobOutput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpec.MultiTrialAlgorithm` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecSearchTrialSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecTrainTrialSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasTrialDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighbors` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborsNeighbor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJob.JobState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluator.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservability` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Part` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Part.MediaProcessing` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PersistentResource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PersistentResource.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJobDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationDataStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.LaunchStage` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.OpenSourceCategory` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.VersionState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToAction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeploy` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployVertex` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QueryDeployedModelsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagContexts` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagCorpus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFile` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagQuery` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityView` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityViewData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadIndexDatapointsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardTimeSeriesDataResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigGenerationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec.IdentityType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ResourcePool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntimeSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Retrieval` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesResponseRetrievedMemory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Rubric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Rubric.Importance` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricGenerationSpec.RubricContentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricGroup` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricVerdict` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplate.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Schedule` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Schedule.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchAgentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchDataItemsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchFeaturesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchMigratableResourcesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchNearestEntitiesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicy` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ServingProfile` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ServingProfile.Scope` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SessionEvent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SetDefaultNotebookRuntimeTemplateResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SharePointSources` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SlackSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SmoothGradConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeakerVoiceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeechConfig.TextNormalization` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Study` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Study.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpec.Algorithm` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpec.MeasurementSelectionType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpec.ObservationNoise` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDataStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SyntheticExample` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SyntheticField` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesData.ValueType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1TimeSeriesDataPoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Tool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrainingPipeline.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Trial` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Trial.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1TuningDataStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TuningJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TuningJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1UnmanagedContainerModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UploadRagFileResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexRagStore` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1WorkerPoolSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1WriteFeatureValuesPayload` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1WriteTensorboardRunDataRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1XraiAttribution` (struct)
- `Google.VertexAI.GoogleIamV1Policy` (struct)
- `Google.VertexAI.GoogleLearningVertexApiInteractionsV1ListVoicesResponse` (struct)
- `Google.VertexAI.GoogleLongrunningListOperationsResponse` (struct)

### Google_VertexAI_Types_1

- `Google.VertexAI` (enum)
- `Google.VertexAI.GenaiVertexV1AllowedTools` (struct)
- `Google.VertexAI.GenaiVertexV1AllowedTools.Mode` (enum)
- `Google.VertexAI.GenaiVertexV1AntigravityAgentConfig` (struct)
- `Google.VertexAI.GenaiVertexV1ArgumentsDelta` (struct)
- `Google.VertexAI.GenaiVertexV1AudioContentAudioStaticMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1AudioData` (struct)
- `Google.VertexAI.GenaiVertexV1AudioDelta` (struct)
- `Google.VertexAI.GenaiVertexV1AudioDelta.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1AudioResponseFormat` (struct)
- `Google.VertexAI.GenaiVertexV1AudioResponseFormat.Delivery` (enum)
- `Google.VertexAI.GenaiVertexV1AudioResponseFormat.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallContentCodeExecutionCallArguments` (struct)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallContentCodeExecutionCallArguments.Language` (enum)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments` (struct)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallStepCodeExecutionCallStepArguments.Language` (enum)
- `Google.VertexAI.GenaiVertexV1CodeExecutionResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFileContent` (struct)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigSessionConfig` (struct)
- `Google.VertexAI.GenaiVertexV1ComputerUse` (struct)
- `Google.VertexAI.GenaiVertexV1ComputerUse.DisabledSafetyPolicies` (enum)
- `Google.VertexAI.GenaiVertexV1ComputerUse.Environment` (enum)
- `Google.VertexAI.GenaiVertexV1CreateDecisionRequestChoiceQuestion` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestionCriteria` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionRequestScoreQuestion` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponseChoiceAnswer` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponseNoulAnswer` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponsePromptFeedback.BlockReason` (enum)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponseScoreAnswer` (struct)
- `Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig` (struct)
- `Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.ThinkingSummaries` (enum)
- `Google.VertexAI.GenaiVertexV1DeepResearchAgentConfig.Visualization` (enum)
- `Google.VertexAI.GenaiVertexV1DocumentContentPageProcessingOptions` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContentPageProcessingOptions.ContentLayers` (enum)
- `Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions.ContentLayers` (enum)
- `Google.VertexAI.GenaiVertexV1DocumentDelta` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentDelta.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1Error` (struct)
- `Google.VertexAI.GenaiVertexV1ExaAISearchConfig` (struct)
- `Google.VertexAI.GenaiVertexV1FileCitation` (struct)
- `Google.VertexAI.GenaiVertexV1FileSearch` (struct)
- `Google.VertexAI.GenaiVertexV1FileSearchResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMaps` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsCallContentGoogleMapsCallArguments` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsCallStepGoogleMapsCallStepArguments` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearch` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearch.SearchTypes` (enum)
- `Google.VertexAI.GenaiVertexV1GoogleSearchCallContentGoogleSearchCallArguments` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchCallStepGoogleSearchCallStepArguments` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchResultContentGoogleSearchResult` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchResultStepGoogleSearchResultItem` (struct)
- `Google.VertexAI.GenaiVertexV1ImageContent` (struct)
- `Google.VertexAI.GenaiVertexV1ImageContent.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1ImageDelta` (struct)
- `Google.VertexAI.GenaiVertexV1ImageDelta.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1ImageDelta.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1ImageResponseFormat` (struct)
- `Google.VertexAI.GenaiVertexV1ImageResponseFormat.AspectRatio` (enum)
- `Google.VertexAI.GenaiVertexV1ImageResponseFormat.Delivery` (enum)
- `Google.VertexAI.GenaiVertexV1ImageResponseFormat.ImageSize` (enum)
- `Google.VertexAI.GenaiVertexV1ImageResponseFormat.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionUsageGroundingToolCount.TypeValue` (enum)
- `Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionUsageModalityTokens.Modality` (enum)
- `Google.VertexAI.GenaiVertexV1ParallelAISearchConfig` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagResource` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigFilter` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigHybridSearch` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRankingRankService` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalCallStepRetrievalStepArguments` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1ReviewSnippet` (struct)
- `Google.VertexAI.GenaiVertexV1SafetySetting` (struct)
- `Google.VertexAI.GenaiVertexV1SafetySetting.Method` (enum)
- `Google.VertexAI.GenaiVertexV1SafetySetting.Threshold` (enum)
- `Google.VertexAI.GenaiVertexV1SafetySetting.TypeValue` (enum)
- `Google.VertexAI.GenaiVertexV1SmartTranscriptionMode` (struct)
- `Google.VertexAI.GenaiVertexV1SpeechAnnotation` (struct)
- `Google.VertexAI.GenaiVertexV1SpeechConfig` (struct)
- `Google.VertexAI.GenaiVertexV1TextDelta` (struct)
- `Google.VertexAI.GenaiVertexV1ThoughtSignatureDelta` (struct)
- `Google.VertexAI.GenaiVertexV1UrlCitation` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextCallContentUrlContextCallArguments` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextCallStepUrlContextCallStepArguments` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextResultContentUrlContextResult` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextResultContentUrlContextResult.Status` (enum)
- `Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem.Status` (enum)
- `Google.VertexAI.GenaiVertexV1VerbatimTranscriptionMode` (struct)
- `Google.VertexAI.GenaiVertexV1VertexAISearchConfig` (struct)
- `Google.VertexAI.GenaiVertexV1VideoConfig` (struct)
- `Google.VertexAI.GenaiVertexV1VideoConfig.Task` (enum)
- `Google.VertexAI.GenaiVertexV1VideoContentStaticMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1VideoContentStaticMediaProcessing.ContentLayers` (enum)
- `Google.VertexAI.GenaiVertexV1VideoDelta` (struct)
- `Google.VertexAI.GenaiVertexV1VideoDelta.MimeType` (enum)
- `Google.VertexAI.GenaiVertexV1VideoDelta.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1VideoResponseFormat` (struct)
- `Google.VertexAI.GenaiVertexV1VideoResponseFormat.AspectRatio` (enum)
- `Google.VertexAI.GenaiVertexV1VideoResponseFormat.Delivery` (enum)
- `Google.VertexAI.GenaiVertexV1VideoResponseFormat.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1VoicePromptedVoice` (struct)
- `Google.VertexAI.GenaiVertexV1WordInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentMemoryConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentModelConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentResource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentFramework` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentResource.AgentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentResponseCustomization` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentStatusSuspensionReason.Reason` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentTool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSessionSeveritySummary.SeverityLevel` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AnnotationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Artifact` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Artifact.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AssessmentDetectorFinding.Severity` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Attribution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.Delivery` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioResponseFormat.MimeType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfigLanguageHints` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionWordInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AugmentPromptRequestModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig.HttpElementLocation` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigGoogleServiceAccountConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigHttpBasicAuthConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOauthConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOidcConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AutoscalingMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponseEmbedding` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchImportEvaluatedAnnotationsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInstanceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig.SamplingMethod` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1BigQuerySource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BleuInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BleuMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BleuSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Blob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BlurBaselineConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BoolArray` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig.RetentionType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CachedContentUsageMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Checkpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Claim` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ClaudeFile` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfigTracingContext` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult.Outcome` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CoherenceInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CoherenceResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CoherenceSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ColabImage` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CometInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CometResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CometSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CometSpec.Version` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigEventEditingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigEventEditingConfig.Mode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CompactionConfigLlmSummarizationConfig.Mode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CompletionStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ComputationBasedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ComputationBasedMetricSpec.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ContainerRegistryDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Context` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CorpusStatus.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentRequestParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomCodeExecutionSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigAnomalyAnalysis` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterFieldQualifiers` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterOperation.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomOutputFormatConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DataAgentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DataItem` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DatasetCustomMetric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DatasetDistributionDistributionBucket` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DatasetVersion` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeleteFileResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfigAuthProvider` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexRef` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedModelRef` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedModelStatus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DestinationFeatureSetting` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.Actions` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.CreationTypes` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DirectRawPredictResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DiskSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DnsPeeringConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata.ContentLayers` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DoubleArray` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DynamicRetrievalConfig.Mode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig.TaskType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponseEmbedding` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EnterpriseWebSearch.BlockingConfidence` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EnvVar` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotationAttributedItem` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfigCustomCodeParserConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationPromptUserScenario` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigPromptTemplate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunInferenceConfigSessionInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricComputationBasedMetricSpec.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunMetricPredefinedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Event` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Event.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EventActions` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExactMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExactMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExamplesRestrictionsNamespace` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode.Language` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Execution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Execution.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataFeatureValueDomain` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.ColorMap` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.OverlayType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.Polarity` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOutputMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverrideInputMetadataOverride` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestFullExport` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportFeatureValuesRequestSnapshotExport` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportFilterSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportFractionSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExternalApiElasticSearchParams` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FasterDeploymentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQueryTimeSeries` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigmaNoiseSigmaForFeature` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableBigtableMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureStatsAnomaly` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureValueMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigQuerySource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewBigtableMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKeyCompositeKey` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySourceFeatureGroup` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfigTreeAHConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSyncSyncSummary` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewVertexRagSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.AnomalyDetectionBaseline` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigImportFeaturesAnalysis.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigSnapshotAnalysis` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfigThresholdConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfigScaling` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FileData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FileStatus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FileStatus.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FilterSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQueryRRF` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FluencyInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FluencyResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FluencySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FractionSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FulfillmentInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FulfillmentResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FulfillmentSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionCallingConfig.Mode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseBlob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseFileData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution.Level` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata.ContentLayers` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GatewayConfig.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GcsDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GcsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GdcConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GeminiAgentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfigRagConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateFetchAccessTokenResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestVertexSessionSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigAutoRoutingMode.ModelRoutingPreference` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfigManualRoutingMode` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigThinkingConfig.ThinkingLevel` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenieSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId.ResourceType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleMapsGroundingTypes` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundednessInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundednessResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundednessSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkImage` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSourcesReviewSnippet` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsRoute` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkWeb` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingMetadataSourceFlaggingUri` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IdMatcher` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfigImageOutputOptions` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata.ReferenceType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.AspectRatio` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.Delivery` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.ImageSize` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.MimeType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestAgentEngineSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestCloudTraceSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig.DataFormat` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportFeatureValuesRequestFeatureSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointCrowdingTag` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointNumericRestriction.Op` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointRestriction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapointSparseEmbedding` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Int64Array` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IntermediateExtractedMemory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbeHttpGet` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LargeModelReference` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultCandidate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LossAnalysisConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LustreMount` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ManualBatchTuningParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MeasurementMetric` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigConsolidationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicCustomMemoryTopic` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopicManagedMemoryTopic.ManagedTopicEnum` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfigGenerationTriggerRule` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryMetadataValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryTopicId.ManagedMemoryTopic` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Metadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetadataSchema.SchemaType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreDataplexConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetadataStoreMetadataStoreState` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricMetadataScoreRange` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricxInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricxResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec.Version` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlDataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceAutomlModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDatasetDataLabelingAnnotatedDataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceMlEngineModelVersion` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlDatasetConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateAutomlModelConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfigMigrateDataLabelingAnnotatedDatasetConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateMlEngineModelVersionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount.Modality` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDataStats` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogSource` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringBigQueryTable.LogType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringScheduleConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecRange` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat.ExportableContents` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelGardenSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfigEmailAlertConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelOriginalModelInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelSourceInfo.SourceType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelVersionCheckpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasJobSpecMultiTrialAlgorithmSpecMetricSpec.Goal` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryEmbedding` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryNumericFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryNumericFilter.Op` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQueryStringFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Neighbor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NfsMount` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpecShieldedInstanceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDataformRepositorySource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobDirectNotebookSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobGcsNotebookSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeContainerImage` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeVmImage` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity.ConsumeReservationType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplateRef` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ObservabilityConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityNumericPredicate.ComparisonOperator` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityOpenTelemetry` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopeInactivityTrigger` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityStringPredicate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfigRandomSampling` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorStateDetails` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OutputFieldSpec.FieldType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1OutputInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PSCAutomationConfig.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityResult.PairwiseChoice` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualitySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityResult.PairwiseChoice` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualitySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PartMediaResolution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PartMediaResolution.Level` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PartToolCall` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PartToolCall.ToolType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PartToolResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PartToolResponse.ToolType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PartialArg` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Persona` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfigInputArtifact` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailContainerDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetailCustomJobDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTemplateMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Port` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PostStartupScriptConfig.PostStartupScriptBehavior` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PreTunedModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PrebuiltVoiceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PredefinedMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PredefinedSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PredictResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters.AdapterSize` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Presets` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Presets.Modality` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Presets.Query` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Principal` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Principal.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PrivateEndpoints` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ProbeExecAction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ProbeGrpcAction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpHeader` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ProbeTcpSocketAction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PscAutomatedEndpoints` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployDeployMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployGke` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelDocumentation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelResourceReference` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualitySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagChunkPageSpan` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfigVertexPredictionEndpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfigFixedLengthChunking` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLayoutParser` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfigLlmParser` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfigSpanner` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingLlmRanker` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRankingRankService` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigPinecone` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDbANN` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigVertexVectorSearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RawOutput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RayClusterAutoscalingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RayLogsSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RayMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseFeatureDescriptor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardSizeResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerUserUsageData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigSimilaritySearchConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecBuildSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecContainerSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigAgentToAnywhereConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfigClientToAgentConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecPackageSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSourceAdkConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecDeveloperConnectConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecGitSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecImageSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecPythonSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReplicatedVoiceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity.ReservationAffinityType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ResourcePoolAutoscalingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ResourceRuntime` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ResourcesConsumed` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrievalMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStoreRagResource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimilaritySearchParams` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveMemoriesRequestSimpleRetrievalParams` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RougeInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RougeMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RougeSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricContentProperty` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricCritiqueResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyRating` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Category` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.OverwrittenThreshold` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Probability` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyRating.Severity` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetySetting` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Category` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Method` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Threshold` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SampleConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SampleConfig.SampleStrategy` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SampledShapleyAttribution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategyRandomSampleConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentConnectionInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSnapshot.PostSnapshotAction` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.CodeLanguage` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.MachineConfig` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfigDnsPeeringConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateNetworkPort.ProtocolValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateResourceRequirements` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SavedQuery` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Scalar` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ScheduleRunResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Scheduling` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Scheduling.Strategy` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Schema` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Schema.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchEntryPoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SearchModelDeploymentMonitoringStatsAnomaliesRequestStatsAnomaliesObjective.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SecretRef` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Segment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyMcpTool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ServiceAccountSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Session` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SlackSourceSlackChannelsSlackChannel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecDraftModelSpeculation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpecNgramSpeculation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeechMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata.ContentLayers` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StratifiedSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StringArray` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpecSafetyMetricConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecCategoricalValueCondition` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecDiscreteValueCondition` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpecIntValueCondition` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudyTimeConstraint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualitySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbositySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummaryMetrics` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedHyperParameters` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedHyperParameters.AdapterSize` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistributionDatasetBucket` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SyncFeatureViewResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TaskDescriptionStrategy` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Teammate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Teammate.ExpansionMode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Tenant` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Tenant.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Tensor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Tensor.Dtype` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardExperiment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardRun` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardTensor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeriesMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TextResponseFormat.MimeType` (enum)
- `Google.VertexAI.Indirect` (struct)
- `Google.VertexAI.Indirect.Codec` (struct)
- `Google.VertexAI.Indirect.Codec.Buffer` (typealias)
- `Google.VertexAI.Indirect.Codec.Failure` (typealias)
- `Google.VertexAI.Indirect.Codec.Input` (typealias)
- `Google.VertexAI.Indirect.Codec.Output` (typealias)

### Google_VertexAI_Types_2

- `Google.VertexAI.GenaiVertexV1AudioContent` (struct)
- `Google.VertexAI.GenaiVertexV1AudioContent.ProcessingType` (enum)
- `Google.VertexAI.GenaiVertexV1AudioContentAudioMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1CodeExecutionCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfig` (struct)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest` (struct)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFindRequest.Mode` (enum)
- `Google.VertexAI.GenaiVertexV1CodeMenderAgentConfigFixRequest` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionRequestNoulQuestion` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponse` (struct)
- `Google.VertexAI.GenaiVertexV1CreateDecisionResponseAnswer` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContentDocumentMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1DocumentContentDocumentStaticMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1ErrorEvent` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultContentGoogleMapsResult` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultContentGoogleMapsResultPlaces` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItem` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItemGoogleMapsResultPlaces` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchCallStep.SearchType` (enum)
- `Google.VertexAI.GenaiVertexV1GoogleSearchResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1GoogleSearchResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionStatusUpdate` (struct)
- `Google.VertexAI.GenaiVertexV1InteractionStatusUpdate.Status` (enum)
- `Google.VertexAI.GenaiVertexV1InteractionUsage` (struct)
- `Google.VertexAI.GenaiVertexV1McpServer` (struct)
- `Google.VertexAI.GenaiVertexV1PlaceCitation` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfig` (struct)
- `Google.VertexAI.GenaiVertexV1RagStoreConfigRagRetrievalConfigRanking` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalCallDelta.RetrievalType` (enum)
- `Google.VertexAI.GenaiVertexV1RetrievalCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1RetrievalCallStep.RetrievalType` (enum)
- `Google.VertexAI.GenaiVertexV1ServerToolCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1SpeakerConfig` (struct)
- `Google.VertexAI.GenaiVertexV1StepStop` (struct)
- `Google.VertexAI.GenaiVertexV1TextContentAnnotation` (struct)
- `Google.VertexAI.GenaiVertexV1ToolChoiceConfig` (struct)
- `Google.VertexAI.GenaiVertexV1TranscriptionConfig` (struct)
- `Google.VertexAI.GenaiVertexV1TranscriptionConfig.ModeEnum` (enum)
- `Google.VertexAI.GenaiVertexV1TranscriptionMode` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextCallDelta` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextCallStep` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextResultDelta` (struct)
- `Google.VertexAI.GenaiVertexV1UrlContextResultStep` (struct)
- `Google.VertexAI.GenaiVertexV1VideoContent` (struct)
- `Google.VertexAI.GenaiVertexV1VideoContent.ProcessingType` (enum)
- `Google.VertexAI.GenaiVertexV1VideoContent.Resolution` (enum)
- `Google.VertexAI.GenaiVertexV1VideoContentMediaProcessing` (struct)
- `Google.VertexAI.GenaiVertexV1Voice` (struct)
- `Google.VertexAI.GenaiVertexV1Voice.Pitch` (enum)
- `Google.VertexAI.GenaiVertexV1Voice.TypeValue` (enum)
- `Google.VertexAI.GenaiVertexV1VoiceReplicatedVoice` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ActiveLearningConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Agent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentAnomalyDetectionScope.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentIdentity` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentStatus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AgentStatus.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentStatus` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AggregateAnalyzedSessionsResponseAgentAggregate.AgentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AllowedTeammates` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedInvocation.InvocationState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.AgentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AnalyzedSession.SessionState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Annotation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ApiAuth` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Assessment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioTranscription` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AudioTranscriptionConfig.Mode` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1AuthConfig.AuthType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1AvroSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardRunsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchCreateTensorboardTimeSeriesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchDedicatedResources` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobInputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchPredictionJobOutputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BatchReadFeatureValuesRequestEntityTypeSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSet` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BleuInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1BleuResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CacheConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Chunk` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Citation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CitationMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CloudLoggingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CoherenceInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CometInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CompactionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ContainerSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CorroborateContentResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardRunRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CreateTensorboardTimeSeriesRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CsvDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CsvSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilter.DataType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfigFilterField.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1CustomOutput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DataItemView` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DataLabelingJob.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Dataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DatasetDistribution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeleteFeatureValuesRequestSelectTimeRangeAndFeature` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployRequestEndpointConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DeployedIndexAuthConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse.AiGeneratedLikelihood` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResult.Outcome` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1DirectPredictResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EntityIdSelector` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EntityType` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation.QueryType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotationExplanation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationDataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInteractionsDataSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationParserConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunDataSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1EvaluationRunEvaluationConfigOutputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExactMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExactMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Examples` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource.DataFormat` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride.DataFormat` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExecuteSandboxEnvironmentResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplainResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Explanation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata.Encoding` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverride` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig.ExportUse` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ExportModelRequestOutputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExternalApi` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ExternalApi.ApiSpec` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Fact` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Feature` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Feature.ValueType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureGroup.ServiceAgentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureGroupBigQuery` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureMonitoringStatsAnomaly.Objective` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureNoiseSigma` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtable` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreDedicatedServingEndpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureSelector` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureValueDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureValueList` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureView` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureView.ServiceAgentType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDataKey` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteRequestDataKeyAndFeatureValuesFeature` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewDirectWriteResponseWriteResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewFeatureRegistrySource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig.DistanceMeasureType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewOptimizedConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeatureViewSync` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Featurestore` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Featurestore.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreMonitoringConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FeaturestoreOnlineServingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponseFeatureNameValuePairListFeatureNameValuePair` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsRequestQuery` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FindNeighborsResponseNeighbor` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FluencyInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FulfillmentInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionCall` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.Behavior` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.InterimResponse` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse.Scheduling` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart.MediaProcessing` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponsePromptFeedback.BlockReason` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata.TrafficType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateMemoriesRequestDirectMemoriesSourceDirectMemory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerateUserScenariosResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GenerationConfigRoutingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleMaps` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GoogleSearchRetrieval` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundednessInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMaps` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkMapsPlaceAnswerSources` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingChunkRetrievedContext` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1GroundingSupport` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Background` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.PersonGeneration` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.ProminentPeople` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Task` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportDataConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestGcsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInlineSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestInteractionsSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Index` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Index.IndexUpdateMethod` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1IndexPrivateEndpoints` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1InputDataConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1JiraSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1JiraSourceJiraQueries` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1KeepAliveProbe` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LineageSubgraph` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAgentAnomalyDetectionScopesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAnalyzedSessionsResponseViewSummary` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListAnnotationsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListArtifactsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListContextsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDataItemsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDatasetVersionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListDatasetsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListExecutionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFeatureViewSyncsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListFilesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListIndexesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListMemoriesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListMemoryRevisionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListMetadataSchemasResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListMetadataStoresResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListModelVersionCheckpointsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListMonitoredAgentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSandboxEnvironmentSnapshotsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSavedQueriesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSessionsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListSpecialistPoolsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardExperimentsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardRunsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardTimeSeriesResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ListTensorboardsResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LogprobsResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1LogprobsResultTopCandidates` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MachineSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MachineSpec.AcceleratorType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1Measurement` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Memory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigGenerateMemoriesExampleGeneratedMemory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryBankCustomizationConfigMemoryTopic` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryConjunctionFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryFilter.Op` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryGenerationTriggerConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MemoryRevision` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetadataStore` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MetricxInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigratableResourceDataLabelingDataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequest` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequestMigrateDataLabelingDatasetConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelBaseModelSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelDeploymentMonitoringJobLatestMonitoringPipelineMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelEvaluationSliceSliceSliceSpecSliceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelExplanation` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringAlertConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline.PredictionFormat` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigPredictionDriftDetectionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingDataset` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigTrainingPredictionSkewDetectionConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomalies.Objective` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringStatsAnomaliesFeatureHistoricStatsAnomalies` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1MonitoredAgent.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NasTrial` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NasTrial.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NearestNeighborQuery` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.HealthState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.NotebookRuntimeType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntime.RuntimeState` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate.NotebookRuntimeType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScope` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilitySessionScopePredicate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScope` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorCloudObservabilityTraceScopePredicate` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OnlineEvaluatorConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1OutputConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricResult.PairwiseChoice` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseQuestionAnsweringQualityInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PairwiseSummarizationQualityInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineJobRuntimeConfig.FailurePolicy` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetail.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailArtifactList` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskDetailPipelineTaskStatus.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1PipelineTaskExecutorDetail` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PointwiseMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Probe` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ProbeHttpGetAction` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PscInterfaceConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenFineTuningPipelines` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenNotebooks` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionViewRestApi` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1PythonPackageSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringCorrectnessInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringHelpfulnessInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringQualityInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1QuestionAnsweringRelevanceInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagChunk` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagContextsContext` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagEmbeddingModelConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagEngineConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileChunkingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileParsingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagFileTransformationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagManagedDbConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagRetrievalConfigRanking` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RagVectorDbConfigRagManagedDb` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RaySpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseHeader` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardBlobDataResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerMonthUsageData` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecDeploymentSpecAgentGatewayConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecAgentConfigSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecDeveloperConnectSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ResponseFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrievalConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RetrieveContextsRequestVertexRagStore` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RougeInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RougeResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricBasedInstructionFollowingResult` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1RubricContent` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SafetyInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SamplingStrategy` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateCustomContainerEnvironment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment.DefaultContainerCategory` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateEgressControlConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SecretEnvVar` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SemanticGovernancePolicyEngine.State` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SharePointSourcesSharePointSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SlackSourceSlackChannels` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SpeculativeDecodingSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StreamingPredictResponse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StructFieldValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StructValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec.Goal` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec.ScaleType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1StudySpecStudyStoppingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationHelpfulnessInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationQualityInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SummarizationVerbosityInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1SupervisedTuningDatasetDistribution` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TFRecordDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Tensorboard` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardBlobSequence` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TensorboardTimeSeries.ValueType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ThresholdConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TimestampSplit` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TokensInfo` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCall` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallRule` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.ElementType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallRuleParameterDeclaration.TypeValue` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolCallValidResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolComputerUse` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolComputerUse.DisabledSafetyPolicies` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolComputerUse.Environment` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolExaAiSearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolGoogleSearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolGoogleSearch.BlockingConfidence` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolGoogleSearchSearchTypes` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolNameMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParallelAiSearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKVMatchSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchInput` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchInstance` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1ToolParameterKeyMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrainingConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Trajectory` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryAnyOrderMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryExactMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryInOrderMatchResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryPrecisionResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectoryRecallResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseMetricValue` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseResults` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrajectorySingleToolUseSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Transcription` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TranslationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrialContext` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TrialParameter` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TunedModel` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TunedModelCheckpoint` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1TunedModelRef` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UrlContextMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UrlMetadata.UrlRetrievalStatus` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UsageMetadata.TrafficType` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1UserActionReference` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UserScenario` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1UserScenarioGenerationConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1Value` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexAISearch` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexAISearchDataStoreSpec` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexAiSearchConfig` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetDestination` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexMultimodalDatasetSource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VertexRagStoreRagResource` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VideoMetadata` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VideoMetadata.ContentLayers` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat` (struct)
- `Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.AspectRatio` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.Delivery` (enum)
- `Google.VertexAI.GoogleCloudAiplatformV1VoiceConfig` (struct)
- `Google.VertexAI.GoogleCloudLocationListLocationsResponse` (struct)
- `Google.VertexAI.GoogleCloudLocationLocation` (struct)
- `Google.VertexAI.GoogleIamV1Binding` (struct)
- `Google.VertexAI.GoogleIamV1TestIamPermissionsResponse` (struct)
- `Google.VertexAI.GoogleLongrunningOperation` (struct)
- `Google.VertexAI.GoogleRpcStatus` (struct)
- `Google.VertexAI.GoogleTypeDate` (struct)
- `Google.VertexAI.GoogleTypeExpr` (struct)
- `Google.VertexAI.GoogleTypeInterval` (struct)
- `Google.VertexAI.GoogleTypeLatLng` (struct)
- `Google.VertexAI.GoogleTypeMoney` (struct)

## Operations

### `GoogleVertexAIContracts.API`

- `evaluateDataset(_:)`: `POST /v1:evaluateDataset`
- `evaluateInstances(_:)`: `POST /v1:evaluateInstances`
- `generateInstanceRubrics(_:)`: `POST /v1:generateInstanceRubrics`

### `GoogleVertexAIContracts1.Projects.Locations.AgentAnomalyDetectionScopes`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes`
- `get(projectId:locationId:agentAnomalyDetectionScopeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes/{agentAnomalyDetectionScopeId}`
- `delete(projectId:locationId:agentAnomalyDetectionScopeId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agentAnomalyDetectionScopes/{agentAnomalyDetectionScopeId}`

### `GoogleVertexAIContracts1.Projects.Locations.Agents`

- `getIamPolicy(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:agentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/agents`
- `get(projectId:locationId:agentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `update(projectId:locationId:agentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `delete(projectId:locationId:agentId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}`
- `search(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/agents:search`

### `GoogleVertexAIContracts1.Projects.Locations.Agents.Interactions`

- `delete(projectId:locationId:agentId:interactionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/agents/{agentId}/interactions/{interactionId}`

### `GoogleVertexAIContracts1.Projects.Locations.BatchPredictionJobs`

- `cancel(projectId:locationId:batchPredictionJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs`
- `get(projectId:locationId:batchPredictionJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}`
- `delete(projectId:locationId:batchPredictionJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/batchPredictionJobs/{batchPredictionJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.CachedContents`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/cachedContents`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/cachedContents`
- `get(projectId:locationId:cachedContentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`
- `update(projectId:locationId:cachedContentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`
- `delete(projectId:locationId:cachedContentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/cachedContents/{cachedContentId}`

### `GoogleVertexAIContracts1.Projects.Locations.CustomJobs`

- `cancel(projectId:locationId:customJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs`
- `get(projectId:locationId:customJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}`
- `delete(projectId:locationId:customJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.CustomJobs.Operations`

- `cancel(projectId:locationId:customJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:customJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:customJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}`
- `delete(projectId:locationId:customJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations/{operationId}`
- `list(projectId:locationId:customJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/customJobs/{customJobId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs`

- `cancel(projectId:locationId:dataLabelingJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs`
- `get(projectId:locationId:dataLabelingJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}`
- `delete(projectId:locationId:dataLabelingJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}`

### `GoogleVertexAIContracts1.Projects.Locations.DataLabelingJobs.Operations`

- `cancel(projectId:locationId:dataLabelingJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:dataLabelingJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:dataLabelingJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `delete(projectId:locationId:dataLabelingJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `list(projectId:locationId:dataLabelingJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/dataLabelingJobs/{dataLabelingJobId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets`

- `export(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:export`
- `getIamPolicy(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:getIamPolicy`
- `import(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:import`
- `searchDataItems(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:searchDataItems`
- `setIamPolicy(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets`
- `get(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`
- `update(projectId:locationId:datasetId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`
- `delete(projectId:locationId:datasetId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs`

- `get(projectId:locationId:datasetId:annotationSpecId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/annotationSpecs/{annotationSpecId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.AnnotationSpecs.Operations`

- `cancel(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:annotationSpecId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}`
- `delete(projectId:locationId:datasetId:annotationSpecId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{annotationSpecId}/{operationId}`
- `list(projectId:locationId:datasetId:annotationSpecId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems`

- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations`

- `list(projectId:locationId:datasetId:dataItemId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems/{dataItemId}/annotations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Annotations.Operations`

- `cancel(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:dataItemId:annotationId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}`
- `delete(projectId:locationId:datasetId:dataItemId:annotationId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/{operationId}`
- `list(projectId:locationId:datasetId:dataItemId:annotationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{annotationId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DataItems.Operations`

- `cancel(projectId:locationId:datasetId:dataItemId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:dataItemId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:dataItemId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}`
- `delete(projectId:locationId:datasetId:dataItemId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{dataItemId}/{operationId}`
- `list(projectId:locationId:datasetId:dataItemId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/dataItems/{dataItemId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.DatasetVersions`

- `restore(projectId:locationId:datasetId:datasetVersionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}:restore`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions`
- `create(projectId:locationId:datasetId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions`
- `get(projectId:locationId:datasetId:datasetVersionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `update(projectId:locationId:datasetId:datasetVersionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `delete(projectId:locationId:datasetId:datasetVersionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/datasetVersions/{datasetVersionId}`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.Operations`

- `cancel(projectId:locationId:datasetId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}:wait`
- `get(projectId:locationId:datasetId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}`
- `delete(projectId:locationId:datasetId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations/{operationId}`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries`

- `delete(projectId:locationId:datasetId:savedQueryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries/{savedQueryId}`
- `list(projectId:locationId:datasetId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries`

### `GoogleVertexAIContracts1.Projects.Locations.Datasets.SavedQueries.Operations`

- `cancel(projectId:locationId:datasetId:savedQueryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}:cancel`
- `wait(projectId:locationId:datasetId:savedQueryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}:wait`
- `get(projectId:locationId:datasetId:savedQueryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}`
- `delete(projectId:locationId:datasetId:savedQueryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{datasetId}/{savedQueryId}/{operationId}`
- `list(projectId:locationId:datasetId:savedQueryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/datasets/{datasetId}/savedQueries/{savedQueryId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files`

- `list(projectId:locationId:publisherId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files`
- `create(projectId:locationId:publisherId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files`
- `get(projectId:locationId:publisherId:fileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}`
- `delete(projectId:locationId:publisherId:fileId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content`

- `get(projectId:locationId:publisherId:fileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}/content`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Files.Content.Download`

- `media(projectId:locationId:publisherId:fileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/files/{fileId}/content?alt=media`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models`

- `batchEmbedContents(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:batchEmbedContents`
- `computeTokens(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:computeTokens`
- `countTokens(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:countTokens`
- `detectContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:detectContent`
- `embedContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:embedContent`
- `fetchPredictOperation(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:fetchPredictOperation`
- `generateContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:generateContent`
- `predict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:predict`
- `predictLongRunning(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:predictLongRunning`
- `rawPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:rawPredict`
- `serverStreamingPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:serverStreamingPredict`
- `streamGenerateContent(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:streamGenerateContent?alt=sse`
- `streamRawPredict(projectId:locationId:publisherId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/models/{modelId}:streamRawPredict`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke`

- `create(projectId:locationId:publisherId:modelId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{publisherId}/{modelId}/invoke/{invokeId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Decisions`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/decisions`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses`
- `get(projectId:locationId:publisherId:responseId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/{responseId}`
- `delete(projectId:locationId:publisherId:responseId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/{responseId}`

### `GoogleVertexAIContracts1.Projects.Locations.Publishers.V1.Responses.Compact`

- `create(projectId:locationId:publisherId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/publishers/{publisherId}/v1/responses/compact`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora`
- `get(projectId:locationId:ragCorporaId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`
- `update(projectId:locationId:ragCorporaId:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`
- `delete(projectId:locationId:ragCorporaId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.Operations`

- `cancel(projectId:locationId:ragCorporaId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:ragCorporaId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}:wait`
- `get(projectId:locationId:ragCorporaId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `delete(projectId:locationId:ragCorporaId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `list(projectId:locationId:ragCorporaId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles`

- `get(projectId:locationId:ragCorporaId:ragFileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}`
- `delete(projectId:locationId:ragCorporaId:ragFileId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}`
- `import(projectId:locationId:ragCorporaId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:import`
- `list(projectId:locationId:ragCorporaId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Operations`

- `cancel(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}:cancel`
- `wait(projectId:locationId:ragCorporaId:ragFileId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}:wait`
- `get(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}`
- `delete(projectId:locationId:ragCorporaId:ragFileId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{ragCorporaId}/{ragFileId}/{operationId}`
- `list(projectId:locationId:ragCorporaId:ragFileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations`

### `GoogleVertexAIContracts1.Projects.Locations.RagCorpora.RagFiles.Upload`

- `multipart(projectId:locationId:ragCorporaId:_:)`: `POST /upload/v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:upload?uploadType=multipart`
- `callAsFunction(projectId:locationId:ragCorporaId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:upload`
- `upload(projectId:locationId:ragCorporaId:_:)`: `POST /upload/v1/projects/{projectId}/locations/{locationId}/ragCorpora/{ragCorporaId}/ragFiles:upload?uploadType=media`

### `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig`
- `update(projectId:locationId:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig`

### `GoogleVertexAIContracts1.Projects.Locations.RagEngineConfig.Operations`

- `cancel(projectId:locationId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}:cancel`
- `wait(projectId:locationId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}:wait`
- `get(projectId:locationId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}`
- `delete(projectId:locationId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/ragEngineConfig/operations`

### `GoogleVertexAIContracts1.Projects.Locations.SemanticGovernancePolicyEngine`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine`
- `update(projectId:locationId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine`
- `deprovision(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicyEngine:deprovision`

### `GoogleVertexAIContracts2.Projects.Locations.Decisions`

- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/decisions:create`

### `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools`

- `queryDeployedModels(projectId:locationId:deploymentResourcePoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}:queryDeployedModels`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools`
- `get(projectId:locationId:deploymentResourcePoolId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`
- `update(projectId:locationId:deploymentResourcePoolId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`
- `delete(projectId:locationId:deploymentResourcePoolId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}`

### `GoogleVertexAIContracts2.Projects.Locations.DeploymentResourcePools.Operations`

- `cancel(projectId:locationId:deploymentResourcePoolId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:deploymentResourcePoolId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:wait`
- `get(projectId:locationId:deploymentResourcePoolId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `delete(projectId:locationId:deploymentResourcePoolId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `list(projectId:locationId:deploymentResourcePoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/deploymentResourcePools/{deploymentResourcePoolId}/operations`

### `GoogleVertexAIContracts2.Projects.Locations.Detectors`

- `disable(projectId:locationId:detectorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:disable`
- `enable(projectId:locationId:detectorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:enable`
- `listRevisions(projectId:locationId:detectorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}:listRevisions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/detectors`
- `get(projectId:locationId:detectorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`
- `update(projectId:locationId:detectorId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`
- `delete(projectId:locationId:detectorId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/detectors/{detectorId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints`

- `computeTokens(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:computeTokens`
- `countTokens(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:countTokens`
- `deployModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:deployModel`
- `directPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:directPredict`
- `directRawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:directRawPredict`
- `explain(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:explain`
- `fetchPredictOperation(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:fetchPredictOperation`
- `generateContent(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:generateContent`
- `mutateDeployedModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:mutateDeployedModel`
- `predict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:predict`
- `predictLongRunning(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:predictLongRunning`
- `rawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:rawPredict`
- `serverStreamingPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:serverStreamingPredict`
- `streamGenerateContent(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:streamGenerateContent?alt=sse`
- `streamRawPredict(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:streamRawPredict`
- `undeployModel(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:undeployModel`
- `update(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}:update`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints`
- `get(projectId:locationId:endpointId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`
- `update(projectId:locationId:endpointId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`
- `delete(projectId:locationId:endpointId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat.Completions`

- `create(projectId:locationId:endpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/chat/completions`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels.Invoke`

- `create(projectId:locationId:endpointId:deployedModelId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{endpointId}/{deployedModelId}/invoke/{invokeId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue.Science.Inference`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/google/science/inference`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke`

- `create(projectId:locationId:endpointId:invokeId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/invoke/{invokeId}`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Completions`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/completions`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Embeddings`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/embeddings`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi.Responses`

- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/openapi/responses`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations`

- `cancel(projectId:locationId:endpointId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:endpointId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}:wait`
- `get(projectId:locationId:endpointId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}`
- `delete(projectId:locationId:endpointId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations/{operationId}`
- `list(projectId:locationId:endpointId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/operations`

### `GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses`

- `get(projectId:locationId:endpointId:responseId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/responses/{responseId}`
- `delete(projectId:locationId:endpointId:responseId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/endpoints/{endpointId}/responses/{responseId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationItems`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationItems`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationItems`
- `get(projectId:locationId:evaluationItemId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationItems/{evaluationItemId}`
- `delete(projectId:locationId:evaluationItemId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationItems/{evaluationItemId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationMetrics`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics`
- `get(projectId:locationId:evaluationMetricId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics/{evaluationMetricId}`
- `delete(projectId:locationId:evaluationMetricId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationMetrics/{evaluationMetricId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationRuns`

- `cancel(projectId:locationId:evaluationRunId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationRuns`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationRuns`
- `get(projectId:locationId:evaluationRunId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}`
- `delete(projectId:locationId:evaluationRunId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationRuns/{evaluationRunId}`

### `GoogleVertexAIContracts2.Projects.Locations.EvaluationSets`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationSets`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationSets`
- `get(projectId:locationId:evaluationSetId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `update(projectId:locationId:evaluationSetId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `delete(projectId:locationId:evaluationSetId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/evaluationSets/{evaluationSetId}`
- `import(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/evaluationSets:import`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups`

- `getIamPolicy(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups`
- `get(projectId:locationId:featureGroupId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`
- `update(projectId:locationId:featureGroupId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`
- `delete(projectId:locationId:featureGroupId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features`

- `batchCreate(projectId:locationId:featureGroupId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features:batchCreate`
- `list(projectId:locationId:featureGroupId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features`
- `create(projectId:locationId:featureGroupId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features`
- `get(projectId:locationId:featureGroupId:featureId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`
- `update(projectId:locationId:featureGroupId:featureId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`
- `delete(projectId:locationId:featureGroupId:featureId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/features/{featureId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Features.Operations`

- `wait(projectId:locationId:featureGroupId:featureId:operationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureGroupId:featureId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}:wait`
- `get(projectId:locationId:featureGroupId:featureId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}`
- `delete(projectId:locationId:featureGroupId:featureId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featureGroupId}/{featureId}/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureGroups.Operations`

- `wait(projectId:locationId:featureGroupId:operationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureGroupId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `get(projectId:locationId:featureGroupId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}`
- `delete(projectId:locationId:featureGroupId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureGroups/{featureGroupId}/operations/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores`

- `getIamPolicy(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featureOnlineStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores`
- `get(projectId:locationId:featureOnlineStoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`
- `update(projectId:locationId:featureOnlineStoreId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`
- `delete(projectId:locationId:featureOnlineStoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews`

- `directWrite(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:directWrite`
- `fetchFeatureValues(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:fetchFeatureValues`
- `generateFetchAccessToken(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:generateFetchAccessToken`
- `getIamPolicy(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:getIamPolicy`
- `searchNearestEntities(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:searchNearestEntities`
- `setIamPolicy(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:setIamPolicy`
- `sync(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:sync`
- `testIamPermissions(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}:testIamPermissions`
- `list(projectId:locationId:featureOnlineStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews`
- `create(projectId:locationId:featureOnlineStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews`
- `get(projectId:locationId:featureOnlineStoreId:featureViewId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`
- `update(projectId:locationId:featureOnlineStoreId:featureViewId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`
- `delete(projectId:locationId:featureOnlineStoreId:featureViewId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.FeatureViewSyncs`

- `get(projectId:locationId:featureOnlineStoreId:featureViewId:featureViewSyncId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{featureViewSyncId}`
- `list(projectId:locationId:featureOnlineStoreId:featureViewId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/featureViewSyncs`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.FeatureViews.Operations`

- `wait(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}:wait`
- `get(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}`
- `delete(projectId:locationId:featureOnlineStoreId:featureViewId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featureOnlineStoreId}/{featureViewId}/{operationId}`

### `GoogleVertexAIContracts2.Projects.Locations.FeatureOnlineStores.Operations`

- `wait(projectId:locationId:featureOnlineStoreId:operationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `waitOperationId(projectId:locationId:featureOnlineStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:featureOnlineStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`
- `delete(projectId:locationId:featureOnlineStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores`

- `batchReadFeatureValues(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:batchReadFeatureValues`
- `getIamPolicy(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:featurestoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores`
- `get(projectId:locationId:featurestoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `update(projectId:locationId:featurestoreId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `delete(projectId:locationId:featurestoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}`
- `searchFeatures(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores:searchFeatures`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes`

- `deleteFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:deleteFeatureValues`
- `exportFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:exportFeatureValues`
- `getIamPolicy(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:getIamPolicy`
- `importFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:importFeatureValues`
- `readFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:readFeatureValues`
- `setIamPolicy(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:setIamPolicy`
- `streamingReadFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:streamingReadFeatureValues`
- `testIamPermissions(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:testIamPermissions`
- `writeFeatureValues(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}:writeFeatureValues`
- `list(projectId:locationId:featurestoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes`
- `create(projectId:locationId:featurestoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes`
- `get(projectId:locationId:featurestoreId:entityTypeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`
- `update(projectId:locationId:featurestoreId:entityTypeId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features`

- `batchCreate(projectId:locationId:featurestoreId:entityTypeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features:batchCreate`
- `list(projectId:locationId:featurestoreId:entityTypeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features`
- `create(projectId:locationId:featurestoreId:entityTypeId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features`
- `get(projectId:locationId:featurestoreId:entityTypeId:featureId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`
- `update(projectId:locationId:featurestoreId:entityTypeId:featureId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:featureId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Features.Operations`

- `cancel(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:featureId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/{operationId}`
- `list(projectId:locationId:featurestoreId:entityTypeId:featureId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{featureId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.EntityTypes.Operations`

- `cancel(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:entityTypeId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}`
- `delete(projectId:locationId:featurestoreId:entityTypeId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{featurestoreId}/{entityTypeId}/{operationId}`
- `list(projectId:locationId:featurestoreId:entityTypeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Featurestores.Operations`

- `cancel(projectId:locationId:featurestoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:featurestoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:featurestoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}`
- `delete(projectId:locationId:featurestoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations/{operationId}`
- `list(projectId:locationId:featurestoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/featurestores/{featurestoreId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs`

- `cancel(projectId:locationId:hyperparameterTuningJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs`
- `get(projectId:locationId:hyperparameterTuningJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}`
- `delete(projectId:locationId:hyperparameterTuningJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}`

### `GoogleVertexAIContracts3.Projects.Locations.HyperparameterTuningJobs.Operations`

- `cancel(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:hyperparameterTuningJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `delete(projectId:locationId:hyperparameterTuningJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `list(projectId:locationId:hyperparameterTuningJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints`

- `deployIndex(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:deployIndex`
- `findNeighbors(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:findNeighbors`
- `mutateDeployedIndex(projectId:locationId:indexEndpointId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:mutateDeployedIndex`
- `readIndexDatapoints(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:readIndexDatapoints`
- `undeployIndex(projectId:locationId:indexEndpointId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}:undeployIndex`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints`
- `get(projectId:locationId:indexEndpointId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`
- `update(projectId:locationId:indexEndpointId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`
- `delete(projectId:locationId:indexEndpointId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}`

### `GoogleVertexAIContracts3.Projects.Locations.IndexEndpoints.Operations`

- `cancel(projectId:locationId:indexEndpointId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:indexEndpointId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}:wait`
- `get(projectId:locationId:indexEndpointId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `delete(projectId:locationId:indexEndpointId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `list(projectId:locationId:indexEndpointId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexEndpoints/{indexEndpointId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Indexes`

- `removeDatapoints(projectId:locationId:indexId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}:removeDatapoints`
- `upsertDatapoints(projectId:locationId:indexId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}:upsertDatapoints`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes`
- `get(projectId:locationId:indexId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`
- `update(projectId:locationId:indexId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`
- `delete(projectId:locationId:indexId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}`

### `GoogleVertexAIContracts3.Projects.Locations.Indexes.Operations`

- `cancel(projectId:locationId:indexId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:indexId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}:wait`
- `get(projectId:locationId:indexId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}`
- `delete(projectId:locationId:indexId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations/{operationId}`
- `list(projectId:locationId:indexId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/indexes/{indexId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.Interactions`

- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactions:create`
- `createStream(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactions:createStream`
- `delete(projectId:locationId:interactionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/interactions/{interactionId}`

### `GoogleVertexAIContracts3.Projects.Locations.InteractionsHttp`

- `cancel(projectId:locationId:interactionsHttpId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactionsHttp/{interactionsHttpId}/cancel`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/interactionsHttp`
- `get(projectId:locationId:interactionsHttpId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/interactionsHttp/{interactionsHttpId}`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks`

- `ingestEvents(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}:ingestEvents`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories`

- `rollback(projectId:locationId:memoryBankId:memoryId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}:rollback`
- `list(projectId:locationId:memoryBankId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories`
- `create(projectId:locationId:memoryBankId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories`
- `get(projectId:locationId:memoryBankId:memoryId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `update(projectId:locationId:memoryBankId:memoryId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `delete(projectId:locationId:memoryBankId:memoryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}`
- `generate(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:generate`
- `purge(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:purge`
- `retrieve(projectId:locationId:memoryBankId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories:retrieve`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Operations`

- `cancel(projectId:locationId:memoryBankId:memoryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}:cancel`
- `wait(projectId:locationId:memoryBankId:memoryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}:wait`
- `get(projectId:locationId:memoryBankId:memoryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}`
- `delete(projectId:locationId:memoryBankId:memoryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{operationId}`
- `list(projectId:locationId:memoryBankId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Memories.Revisions`

- `get(projectId:locationId:memoryBankId:memoryId:revisionId:)`: `GET /v1/projects/{projectId}/{locationId}/{memoryBankId}/{memoryId}/{revisionId}`
- `list(projectId:locationId:memoryBankId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/memories/{memoryId}/revisions`

### `GoogleVertexAIContracts3.Projects.Locations.MemoryBanks.Operations`

- `cancel(projectId:locationId:memoryBankId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:memoryBankId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}:wait`
- `get(projectId:locationId:memoryBankId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}`
- `delete(projectId:locationId:memoryBankId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations/{operationId}`
- `list(projectId:locationId:memoryBankId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/memoryBanks/{memoryBankId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores`
- `get(projectId:locationId:metadataStoreId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}`
- `delete(projectId:locationId:metadataStoreId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts`

- `queryArtifactLineageSubgraph(projectId:locationId:metadataStoreId:artifactId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}:queryArtifactLineageSubgraph`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts`
- `get(projectId:locationId:metadataStoreId:artifactId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `update(projectId:locationId:metadataStoreId:artifactId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `delete(projectId:locationId:metadataStoreId:artifactId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Artifacts.Operations`

- `cancel(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:artifactId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:artifactId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{artifactId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:artifactId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts`

- `addContextArtifactsAndExecutions(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:addContextArtifactsAndExecutions`
- `addContextChildren(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:addContextChildren`
- `queryContextLineageSubgraph(projectId:locationId:metadataStoreId:contextId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:queryContextLineageSubgraph`
- `removeContextChildren(projectId:locationId:metadataStoreId:contextId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}:removeContextChildren`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts`
- `get(projectId:locationId:metadataStoreId:contextId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `update(projectId:locationId:metadataStoreId:contextId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `delete(projectId:locationId:metadataStoreId:contextId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Contexts.Operations`

- `cancel(projectId:locationId:metadataStoreId:contextId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:contextId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:contextId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:contextId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{contextId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:contextId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/contexts/{contextId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions`

- `addExecutionEvents(projectId:locationId:metadataStoreId:executionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}:addExecutionEvents`
- `queryExecutionInputsAndOutputs(projectId:locationId:metadataStoreId:executionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}:queryExecutionInputsAndOutputs`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions`
- `get(projectId:locationId:metadataStoreId:executionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `update(projectId:locationId:metadataStoreId:executionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `delete(projectId:locationId:metadataStoreId:executionId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}`
- `purge(projectId:locationId:metadataStoreId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions:purge`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Executions.Operations`

- `cancel(projectId:locationId:metadataStoreId:executionId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:executionId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:executionId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}`
- `delete(projectId:locationId:metadataStoreId:executionId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{metadataStoreId}/{executionId}/{operationId}`
- `list(projectId:locationId:metadataStoreId:executionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/executions/{executionId}/operations`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.MetadataSchemas`

- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas`
- `create(projectId:locationId:metadataStoreId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas`
- `get(projectId:locationId:metadataStoreId:metadataSchemaId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/metadataSchemas/{metadataSchemaId}`

### `GoogleVertexAIContracts3.Projects.Locations.MetadataStores.Operations`

- `cancel(projectId:locationId:metadataStoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:metadataStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:metadataStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}`
- `delete(projectId:locationId:metadataStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations/{operationId}`
- `list(projectId:locationId:metadataStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/metadataStores/{metadataStoreId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.MigratableResources`

- `batchMigrate(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources:batchMigrate`
- `search(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources:search`

### `GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations`

- `cancel(projectId:locationId:migratableResourceId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:migratableResourceId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}:wait`
- `get(projectId:locationId:migratableResourceId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}`
- `delete(projectId:locationId:migratableResourceId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations/{operationId}`
- `list(projectId:locationId:migratableResourceId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/migratableResources/{migratableResourceId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs`

- `pause(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:pause`
- `resume(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:resume`
- `searchModelDeploymentMonitoringStatsAnomalies(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}:searchModelDeploymentMonitoringStatsAnomalies`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs`
- `get(projectId:locationId:modelDeploymentMonitoringJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`
- `update(projectId:locationId:modelDeploymentMonitoringJobId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`
- `delete(projectId:locationId:modelDeploymentMonitoringJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.ModelDeploymentMonitoringJobs.Operations`

- `cancel(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:modelDeploymentMonitoringJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `delete(projectId:locationId:modelDeploymentMonitoringJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `list(projectId:locationId:modelDeploymentMonitoringJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Models`

- `deleteVersion(projectId:locationId:modelId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:deleteVersion`
- `export(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:export`
- `getIamPolicy(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:getIamPolicy`
- `listCheckpoints(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:listCheckpoints`
- `listVersions(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:listVersions`
- `mergeVersionAliases(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:mergeVersionAliases`
- `setIamPolicy(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:testIamPermissions`
- `updateExplanationDataset(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}:updateExplanationDataset`
- `copy(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models:copy`
- `get(projectId:locationId:modelId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `update(projectId:locationId:modelId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `delete(projectId:locationId:modelId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models`
- `upload(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models:upload`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations`

- `get(projectId:locationId:modelId:evaluationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}`
- `import(projectId:locationId:modelId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations:import`
- `list(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Operations`

- `cancel(projectId:locationId:modelId:evaluationId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}:cancel`
- `wait(projectId:locationId:modelId:evaluationId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}:wait`
- `get(projectId:locationId:modelId:evaluationId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}`
- `delete(projectId:locationId:modelId:evaluationId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{operationId}`
- `list(projectId:locationId:modelId:evaluationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Evaluations.Slices`

- `batchImport(projectId:locationId:modelId:evaluationId:sliceId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{sliceId}:batchImport`
- `get(projectId:locationId:modelId:evaluationId:sliceId:)`: `GET /v1/projects/{projectId}/{locationId}/{modelId}/{evaluationId}/{sliceId}`
- `list(projectId:locationId:modelId:evaluationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/evaluations/{evaluationId}/slices`

### `GoogleVertexAIContracts4.Projects.Locations.Models.Operations`

- `cancel(projectId:locationId:modelId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:modelId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}:wait`
- `get(projectId:locationId:modelId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}`
- `delete(projectId:locationId:modelId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations/{operationId}`
- `list(projectId:locationId:modelId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/models/{modelId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents`

- `clearTrainingData(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:clearTrainingData`
- `disable(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:disable`
- `enable(projectId:locationId:monitoredAgentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}:enable`
- `get(projectId:locationId:monitoredAgentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions`

- `aggregate(projectId:locationId:monitoredAgentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions:aggregate`
- `get(projectId:locationId:monitoredAgentId:analyzedSessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions/{analyzedSessionId}`
- `list(projectId:locationId:monitoredAgentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions`

### `GoogleVertexAIContracts4.Projects.Locations.MonitoredAgents.AnalyzedSessions.AnalyzedInvocations`

- `get(projectId:locationId:monitoredAgentId:analyzedSessionId:analyzedInvocationId:)`: `GET /v1/projects/{projectId}/{locationId}/{monitoredAgentId}/{analyzedSessionId}/{analyzedInvocationId}`
- `list(projectId:locationId:monitoredAgentId:analyzedSessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/monitoredAgents/{monitoredAgentId}/analyzedSessions/{analyzedSessionId}/analyzedInvocations`

### `GoogleVertexAIContracts4.Projects.Locations.NasJobs`

- `cancel(projectId:locationId:nasJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/nasJobs`
- `get(projectId:locationId:nasJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}`
- `delete(projectId:locationId:nasJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails`

- `get(projectId:locationId:nasJobId:nasTrialDetailId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}/nasTrialDetails/{nasTrialDetailId}`
- `list(projectId:locationId:nasJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/nasJobs/{nasJobId}/nasTrialDetails`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs`
- `get(projectId:locationId:notebookExecutionJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}`
- `delete(projectId:locationId:notebookExecutionJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookExecutionJobs.Operations`

- `cancel(projectId:locationId:notebookExecutionJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookExecutionJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookExecutionJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `delete(projectId:locationId:notebookExecutionJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `list(projectId:locationId:notebookExecutionJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookExecutionJobs/{notebookExecutionJobId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates`

- `getIamPolicy(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:getIamPolicy`
- `setIamPolicy(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:setIamPolicy`
- `testIamPermissions(projectId:locationId:notebookRuntimeTemplateId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates`
- `get(projectId:locationId:notebookRuntimeTemplateId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `update(projectId:locationId:notebookRuntimeTemplateId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `delete(projectId:locationId:notebookRuntimeTemplateId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}`
- `setDefault(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates:setDefault`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimeTemplates.Operations`

- `cancel(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookRuntimeTemplateId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `delete(projectId:locationId:notebookRuntimeTemplateId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `list(projectId:locationId:notebookRuntimeTemplateId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes`

- `start(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:start`
- `stop(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:stop`
- `upgrade(projectId:locationId:notebookRuntimeId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}:upgrade`
- `assign(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes:assign`
- `get(projectId:locationId:notebookRuntimeId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}`
- `delete(projectId:locationId:notebookRuntimeId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes`

### `GoogleVertexAIContracts4.Projects.Locations.NotebookRuntimes.Operations`

- `cancel(projectId:locationId:notebookRuntimeId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:notebookRuntimeId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:wait`
- `get(projectId:locationId:notebookRuntimeId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `delete(projectId:locationId:notebookRuntimeId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `list(projectId:locationId:notebookRuntimeId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/notebookRuntimes/{notebookRuntimeId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators`

- `activate(projectId:locationId:onlineEvaluatorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}:activate`
- `suspend(projectId:locationId:onlineEvaluatorId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}:suspend`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators`
- `get(projectId:locationId:onlineEvaluatorId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`
- `update(projectId:locationId:onlineEvaluatorId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`
- `delete(projectId:locationId:onlineEvaluatorId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}`

### `GoogleVertexAIContracts4.Projects.Locations.OnlineEvaluators.Operations`

- `cancel(projectId:locationId:onlineEvaluatorId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:onlineEvaluatorId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:wait`
- `get(projectId:locationId:onlineEvaluatorId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `delete(projectId:locationId:onlineEvaluatorId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `list(projectId:locationId:onlineEvaluatorId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/onlineEvaluators/{onlineEvaluatorId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.Operations`

- `cancel(projectId:locationId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}:wait`
- `get(projectId:locationId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `delete(projectId:locationId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/operations/{operationId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.PersistentResources`

- `reboot(projectId:locationId:persistentResourceId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}:reboot`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources`
- `get(projectId:locationId:persistentResourceId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`
- `update(projectId:locationId:persistentResourceId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`
- `delete(projectId:locationId:persistentResourceId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}`

### `GoogleVertexAIContracts4.Projects.Locations.PersistentResources.Operations`

- `cancel(projectId:locationId:persistentResourceId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:persistentResourceId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}:wait`
- `get(projectId:locationId:persistentResourceId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}`
- `delete(projectId:locationId:persistentResourceId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations/{operationId}`
- `list(projectId:locationId:persistentResourceId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/persistentResources/{persistentResourceId}/operations`

### `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs`

- `cancel(projectId:locationId:pipelineJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}:cancel`
- `batchCancel(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs:batchCancel`
- `batchDelete(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs:batchDelete`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs`
- `get(projectId:locationId:pipelineJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}`
- `delete(projectId:locationId:pipelineJobId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}`

### `GoogleVertexAIContracts4.Projects.Locations.PipelineJobs.Operations`

- `cancel(projectId:locationId:pipelineJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:pipelineJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:pipelineJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `delete(projectId:locationId:pipelineJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `list(projectId:locationId:pipelineJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/pipelineJobs/{pipelineJobId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines`

- `asyncQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:asyncQuery`
- `cancelAsyncQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:cancelAsyncQuery`
- `executeCode(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:executeCode`
- `getIamPolicy(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:getIamPolicy`
- `query(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:query`
- `setIamPolicy(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:setIamPolicy`
- `streamQuery(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:streamQuery`
- `testIamPermissions(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}:testIamPermissions`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines`
- `get(projectId:locationId:reasoningEngineId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`
- `update(projectId:locationId:reasoningEngineId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`
- `delete(projectId:locationId:reasoningEngineId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories`

- `rollback(projectId:locationId:reasoningEngineId:memoryId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}:rollback`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories`
- `create(projectId:locationId:reasoningEngineId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories`
- `get(projectId:locationId:reasoningEngineId:memoryId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `update(projectId:locationId:reasoningEngineId:memoryId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `delete(projectId:locationId:reasoningEngineId:memoryId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}`
- `generate(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:generate`
- `ingestEvents(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:ingestEvents`
- `purge(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:purge`
- `retrieve(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories:retrieve`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Operations`

- `cancel(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:memoryId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:memoryId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{operationId}`
- `list(projectId:locationId:reasoningEngineId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Memories.Revisions`

- `get(projectId:locationId:reasoningEngineId:memoryId:revisionId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{memoryId}/{revisionId}`
- `list(projectId:locationId:reasoningEngineId:memoryId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/revisions`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Operations`

- `cancel(projectId:locationId:reasoningEngineId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions`

- `query(projectId:locationId:reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:query`
- `streamQuery(projectId:locationId:reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:streamQuery`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots`

- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentSnapshotId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates`

- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `create(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentTemplates.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentTemplateId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments`

- `authorizeAccess(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:authorizeAccess`
- `execute(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:execute`
- `pause(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:pause`
- `resume(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:resume`
- `snapshot(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:snapshot`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `create(projectId:locationId:reasoningEngineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironments.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sandboxEnvironmentId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sandboxEnvironmentId}/{operationId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions`

- `appendEvent(projectId:locationId:reasoningEngineId:sessionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}:appendEvent`
- `compact(projectId:locationId:reasoningEngineId:sessionId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}:compact`
- `list(projectId:locationId:reasoningEngineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions`
- `create(projectId:locationId:reasoningEngineId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions`
- `get(projectId:locationId:reasoningEngineId:sessionId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`
- `update(projectId:locationId:reasoningEngineId:sessionId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`
- `delete(projectId:locationId:reasoningEngineId:sessionId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Events`

- `list(projectId:locationId:reasoningEngineId:sessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/events`

### `GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Sessions.Operations`

- `cancel(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}:cancel`
- `wait(projectId:locationId:reasoningEngineId:sessionId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}:wait`
- `get(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}`
- `delete(projectId:locationId:reasoningEngineId:sessionId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{reasoningEngineId}/{sessionId}/{operationId}`
- `list(projectId:locationId:reasoningEngineId:sessionId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Schedules`

- `pause(projectId:locationId:scheduleId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}:pause`
- `resume(projectId:locationId:scheduleId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}:resume`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules`
- `get(projectId:locationId:scheduleId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`
- `update(projectId:locationId:scheduleId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`
- `delete(projectId:locationId:scheduleId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}`

### `GoogleVertexAIContracts5.Projects.Locations.Schedules.Operations`

- `cancel(projectId:locationId:scheduleId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:scheduleId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}:wait`
- `get(projectId:locationId:scheduleId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}`
- `delete(projectId:locationId:scheduleId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations/{operationId}`
- `list(projectId:locationId:scheduleId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/schedules/{scheduleId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies`
- `get(projectId:locationId:semanticGovernancePolicyId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`
- `update(projectId:locationId:semanticGovernancePolicyId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`
- `delete(projectId:locationId:semanticGovernancePolicyId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}`

### `GoogleVertexAIContracts5.Projects.Locations.SemanticGovernancePolicies.Operations`

- `cancel(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:semanticGovernancePolicyId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:wait`
- `get(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `delete(projectId:locationId:semanticGovernancePolicyId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `list(projectId:locationId:semanticGovernancePolicyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles`
- `create(projectId:locationId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles`
- `get(projectId:locationId:servingProfileId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`
- `update(projectId:locationId:servingProfileId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`
- `delete(projectId:locationId:servingProfileId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}`

### `GoogleVertexAIContracts5.Projects.Locations.ServingProfiles.Operations`

- `cancel(projectId:locationId:servingProfileId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:servingProfileId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}:wait`
- `get(projectId:locationId:servingProfileId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}`
- `delete(projectId:locationId:servingProfileId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations/{operationId}`
- `list(projectId:locationId:servingProfileId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/servingProfiles/{servingProfileId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Skills.Operations`

- `cancel(projectId:locationId:skillId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:skillId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}:wait`
- `get(projectId:locationId:skillId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}`
- `delete(projectId:locationId:skillId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations/{operationId}`
- `list(projectId:locationId:skillId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/skills/{skillId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools`
- `get(projectId:locationId:specialistPoolId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`
- `update(projectId:locationId:specialistPoolId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`
- `delete(projectId:locationId:specialistPoolId:_:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}`

### `GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations`

- `cancel(projectId:locationId:specialistPoolId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:specialistPoolId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}:wait`
- `get(projectId:locationId:specialistPoolId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}`
- `delete(projectId:locationId:specialistPoolId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations/{operationId}`
- `list(projectId:locationId:specialistPoolId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/specialistPools/{specialistPoolId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Studies`

- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies`
- `get(projectId:locationId:studyId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}`
- `delete(projectId:locationId:studyId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}`
- `lookup(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies:lookup`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Operations`

- `cancel(projectId:locationId:studyId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:studyId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}:wait`
- `get(projectId:locationId:studyId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}`
- `delete(projectId:locationId:studyId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations/{operationId}`
- `list(projectId:locationId:studyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/operations`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials`

- `addTrialMeasurement(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:addTrialMeasurement`
- `checkTrialEarlyStoppingState(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:checkTrialEarlyStoppingState`
- `complete(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:complete`
- `stop(projectId:locationId:studyId:trialId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}:stop`
- `list(projectId:locationId:studyId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials`
- `create(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials`
- `get(projectId:locationId:studyId:trialId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}`
- `delete(projectId:locationId:studyId:trialId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}`
- `listOptimalTrials(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials:listOptimalTrials`
- `suggest(projectId:locationId:studyId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials:suggest`

### `GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations`

- `cancel(projectId:locationId:studyId:trialId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}:cancel`
- `wait(projectId:locationId:studyId:trialId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}:wait`
- `get(projectId:locationId:studyId:trialId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}`
- `delete(projectId:locationId:studyId:trialId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{studyId}/{trialId}/{operationId}`
- `list(projectId:locationId:studyId:trialId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/studies/{studyId}/trials/{trialId}/operations`

### `GoogleVertexAIContracts6.BatchPredictionJobs`

- `list(_:)`: `GET /v1/batchPredictionJobs`
- `create(_:_:)`: `POST /v1/batchPredictionJobs`
- `get(batchPredictionJobId:)`: `GET /v1/batchPredictionJobs/{batchPredictionJobId}`

### `GoogleVertexAIContracts6.CustomJobs.Operations`

- `cancel(customJobId:operationId:)`: `POST /v1/customJobs/{customJobId}/operations/{operationId}:cancel`
- `wait(customJobId:operationId:_:)`: `POST /v1/customJobs/{customJobId}/operations/{operationId}:wait`
- `get(customJobId:operationId:)`: `GET /v1/customJobs/{customJobId}/operations/{operationId}`
- `delete(customJobId:operationId:)`: `DELETE /v1/customJobs/{customJobId}/operations/{operationId}`
- `list(customJobId:_:)`: `GET /v1/customJobs/{customJobId}/operations`

### `GoogleVertexAIContracts6.DataLabelingJobs.Operations`

- `cancel(dataLabelingJobId:operationId:)`: `POST /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:cancel`
- `wait(dataLabelingJobId:operationId:_:)`: `POST /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}:wait`
- `get(dataLabelingJobId:operationId:)`: `GET /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `delete(dataLabelingJobId:operationId:)`: `DELETE /v1/dataLabelingJobs/{dataLabelingJobId}/operations/{operationId}`
- `list(dataLabelingJobId:_:)`: `GET /v1/dataLabelingJobs/{dataLabelingJobId}/operations`

### `GoogleVertexAIContracts6.Datasets`

- `list(_:)`: `GET /v1/datasets`
- `create(_:_:)`: `POST /v1/datasets`
- `get(datasetId:_:)`: `GET /v1/datasets/{datasetId}`
- `update(datasetId:_:_:)`: `PATCH /v1/datasets/{datasetId}`
- `delete(datasetId:)`: `DELETE /v1/datasets/{datasetId}`

### `GoogleVertexAIContracts6.Datasets.AnnotationSpecs.Operations`

- `cancel(datasetId:annotationSpecId:operationId:)`: `POST /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}:cancel`
- `wait(datasetId:annotationSpecId:operationId:_:)`: `POST /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}:wait`
- `get(datasetId:annotationSpecId:operationId:)`: `GET /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}`
- `delete(datasetId:annotationSpecId:operationId:)`: `DELETE /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations/{operationId}`
- `list(datasetId:annotationSpecId:_:)`: `GET /v1/datasets/{datasetId}/annotationSpecs/{annotationSpecId}/operations`

### `GoogleVertexAIContracts6.Datasets.DataItems.Annotations.Operations`

- `cancel(datasetId:dataItemId:annotationId:operationId:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}:cancel`
- `wait(datasetId:dataItemId:annotationId:operationId:_:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}:wait`
- `get(datasetId:dataItemId:annotationId:operationId:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}`
- `delete(datasetId:dataItemId:annotationId:operationId:)`: `DELETE /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations/{operationId}`
- `list(datasetId:dataItemId:annotationId:_:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/annotations/{annotationId}/operations`

### `GoogleVertexAIContracts6.Datasets.DataItems.Operations`

- `cancel(datasetId:dataItemId:operationId:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}:cancel`
- `wait(datasetId:dataItemId:operationId:_:)`: `POST /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}:wait`
- `get(datasetId:dataItemId:operationId:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}`
- `delete(datasetId:dataItemId:operationId:)`: `DELETE /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations/{operationId}`
- `list(datasetId:dataItemId:_:)`: `GET /v1/datasets/{datasetId}/dataItems/{dataItemId}/operations`

### `GoogleVertexAIContracts6.Datasets.DatasetVersions`

- `restore(datasetId:datasetVersionId:)`: `GET /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}:restore`
- `list(datasetId:_:)`: `GET /v1/datasets/{datasetId}/datasetVersions`
- `create(datasetId:_:)`: `POST /v1/datasets/{datasetId}/datasetVersions`
- `get(datasetId:datasetVersionId:_:)`: `GET /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `update(datasetId:datasetVersionId:_:_:)`: `PATCH /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`
- `delete(datasetId:datasetVersionId:)`: `DELETE /v1/datasets/{datasetId}/datasetVersions/{datasetVersionId}`

### `GoogleVertexAIContracts6.Datasets.Operations`

- `cancel(datasetId:operationId:)`: `POST /v1/datasets/{datasetId}/operations/{operationId}:cancel`
- `wait(datasetId:operationId:_:)`: `POST /v1/datasets/{datasetId}/operations/{operationId}:wait`
- `get(datasetId:operationId:)`: `GET /v1/datasets/{datasetId}/operations/{operationId}`
- `delete(datasetId:operationId:)`: `DELETE /v1/datasets/{datasetId}/operations/{operationId}`
- `list(datasetId:_:)`: `GET /v1/datasets/{datasetId}/operations`

### `GoogleVertexAIContracts6.Datasets.SavedQueries.Operations`

- `cancel(datasetId:savedQueryId:operationId:)`: `POST /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}:cancel`
- `wait(datasetId:savedQueryId:operationId:_:)`: `POST /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}:wait`
- `get(datasetId:savedQueryId:operationId:)`: `GET /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}`
- `delete(datasetId:savedQueryId:operationId:)`: `DELETE /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations/{operationId}`
- `list(datasetId:savedQueryId:_:)`: `GET /v1/datasets/{datasetId}/savedQueries/{savedQueryId}/operations`

### `GoogleVertexAIContracts6.DeploymentResourcePools.Operations`

- `cancel(deploymentResourcePoolId:operationId:)`: `POST /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:cancel`
- `wait(deploymentResourcePoolId:operationId:_:)`: `POST /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}:wait`
- `get(deploymentResourcePoolId:operationId:)`: `GET /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `delete(deploymentResourcePoolId:operationId:)`: `DELETE /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations/{operationId}`
- `list(deploymentResourcePoolId:_:)`: `GET /v1/deploymentResourcePools/{deploymentResourcePoolId}/operations`

### `GoogleVertexAIContracts6.Endpoints`

- `computeTokens(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:computeTokens`
- `countTokens(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:countTokens`
- `fetchPredictOperation(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:fetchPredictOperation`
- `generateContent(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:generateContent`
- `predict(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:predict`
- `predictLongRunning(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:predictLongRunning`
- `streamGenerateContent(endpointId:_:)`: `POST /v1/endpoints/{endpointId}:streamGenerateContent?alt=sse`

### `GoogleVertexAIContracts6.Endpoints.Chat.Completions`

- `create(endpointId:_:)`: `POST /v1/endpoints/{endpointId}/chat/completions`

### `GoogleVertexAIContracts6.Endpoints.Operations`

- `cancel(endpointId:operationId:)`: `POST /v1/endpoints/{endpointId}/operations/{operationId}:cancel`
- `wait(endpointId:operationId:_:)`: `POST /v1/endpoints/{endpointId}/operations/{operationId}:wait`
- `get(endpointId:operationId:)`: `GET /v1/endpoints/{endpointId}/operations/{operationId}`
- `delete(endpointId:operationId:)`: `DELETE /v1/endpoints/{endpointId}/operations/{operationId}`
- `list(endpointId:_:)`: `GET /v1/endpoints/{endpointId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TaskStores.Operations`

- `cancel(projectId:locationId:taskStoreId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:taskStoreId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}:wait`
- `get(projectId:locationId:taskStoreId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}`
- `delete(projectId:locationId:taskStoreId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations/{operationId}`
- `list(projectId:locationId:taskStoreId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/taskStores/{taskStoreId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards`

- `batchRead(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:batchRead`
- `readSize(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:readSize`
- `readUsage(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}:readUsage`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards`
- `get(projectId:locationId:tensorboardId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`
- `update(projectId:locationId:tensorboardId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`
- `delete(projectId:locationId:tensorboardId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments`

- `batchCreate(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}:batchCreate`
- `write(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}:write`
- `list(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments`
- `create(projectId:locationId:tensorboardId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments`
- `get(projectId:locationId:tensorboardId:experimentId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`
- `update(projectId:locationId:tensorboardId:experimentId:_:_:)`: `PATCH /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`
- `delete(projectId:locationId:tensorboardId:experimentId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs`

- `write(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}:write`
- `batchCreate(projectId:locationId:tensorboardId:experimentId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs:batchCreate`
- `list(projectId:locationId:tensorboardId:experimentId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs`
- `create(projectId:locationId:tensorboardId:experimentId:_:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/experiments/{experimentId}/runs`
- `get(projectId:locationId:tensorboardId:experimentId:runId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`
- `update(projectId:locationId:tensorboardId:experimentId:runId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:runId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries`

- `exportTensorboardTimeSeries(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:exportTensorboardTimeSeries`
- `read(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:read`
- `readBlobData(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}:readBlobData`
- `list(projectId:locationId:tensorboardId:experimentId:runId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/timeSeries`
- `create(projectId:locationId:tensorboardId:experimentId:runId:_:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/timeSeries`
- `get(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`
- `update(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:_:)`: `PATCH /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Experiments.Runs.TimeSeries.Operations`

- `cancel(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:_:)`: `POST /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `delete(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `DELETE /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `list(projectId:locationId:tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/projects/{projectId}/{locationId}/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Tensorboards.Operations`

- `cancel(projectId:locationId:tensorboardId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:tensorboardId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}:wait`
- `get(projectId:locationId:tensorboardId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}`
- `delete(projectId:locationId:tensorboardId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations/{operationId}`
- `list(projectId:locationId:tensorboardId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tensorboards/{tensorboardId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines`

- `cancel(projectId:locationId:trainingPipelineId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines`
- `get(projectId:locationId:trainingPipelineId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}`
- `delete(projectId:locationId:trainingPipelineId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}`

### `GoogleVertexAIContracts6.Projects.Locations.TrainingPipelines.Operations`

- `cancel(projectId:locationId:trainingPipelineId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:trainingPipelineId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}:wait`
- `get(projectId:locationId:trainingPipelineId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `delete(projectId:locationId:trainingPipelineId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `list(projectId:locationId:trainingPipelineId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/trainingPipelines/{trainingPipelineId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.TuningJobs`

- `cancel(projectId:locationId:tuningJobId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}:cancel`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs`
- `get(projectId:locationId:tuningJobId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}`
- `rebaseTunedModel(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs:rebaseTunedModel`

### `GoogleVertexAIContracts6.Projects.Locations.TuningJobs.Operations`

- `cancel(projectId:locationId:tuningJobId:operationId:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}:cancel`
- `wait(projectId:locationId:tuningJobId:operationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}:wait`
- `get(projectId:locationId:tuningJobId:operationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}`
- `delete(projectId:locationId:tuningJobId:operationId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations/{operationId}`
- `list(projectId:locationId:tuningJobId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/tuningJobs/{tuningJobId}/operations`

### `GoogleVertexAIContracts6.Projects.Locations.Voices`

- `delete(projectId:locationId:voiceId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/voices/{voiceId}:delete`
- `get(projectId:locationId:voiceId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/voices/{voiceId}:get`
- `create(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}/voices:create`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/voices:list`

### `GoogleVertexAIContracts7.FeatureGroups.Features.Operations`

- `wait(featureGroupId:featureId:operationId:_:)`: `GET /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}:wait`
- `waitOperationId(featureGroupId:featureId:operationId:_:)`: `POST /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}:wait`
- `get(featureGroupId:featureId:operationId:)`: `GET /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}`
- `delete(featureGroupId:featureId:operationId:)`: `DELETE /v1/featureGroups/{featureGroupId}/features/{featureId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureGroups.Operations`

- `wait(featureGroupId:operationId:_:)`: `GET /v1/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `waitOperationId(featureGroupId:operationId:_:)`: `POST /v1/featureGroups/{featureGroupId}/operations/{operationId}:wait`
- `get(featureGroupId:operationId:)`: `GET /v1/featureGroups/{featureGroupId}/operations/{operationId}`
- `delete(featureGroupId:operationId:)`: `DELETE /v1/featureGroups/{featureGroupId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureOnlineStores.FeatureViews.Operations`

- `wait(featureOnlineStoreId:featureViewId:operationId:_:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}:wait`
- `waitOperationId(featureOnlineStoreId:featureViewId:operationId:_:)`: `POST /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}:wait`
- `get(featureOnlineStoreId:featureViewId:operationId:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}`
- `delete(featureOnlineStoreId:featureViewId:operationId:)`: `DELETE /v1/featureOnlineStores/{featureOnlineStoreId}/featureViews/{featureViewId}/operations/{operationId}`

### `GoogleVertexAIContracts7.FeatureOnlineStores.Operations`

- `wait(featureOnlineStoreId:operationId:_:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `waitOperationId(featureOnlineStoreId:operationId:_:)`: `POST /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}:wait`
- `get(featureOnlineStoreId:operationId:)`: `GET /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`
- `delete(featureOnlineStoreId:operationId:)`: `DELETE /v1/featureOnlineStores/{featureOnlineStoreId}/operations/{operationId}`

### `GoogleVertexAIContracts7.Featurestores.EntityTypes.Features.Operations`

- `cancel(featurestoreId:entityTypeId:featureId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}:cancel`
- `wait(featurestoreId:entityTypeId:featureId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}:wait`
- `get(featurestoreId:entityTypeId:featureId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}`
- `delete(featurestoreId:entityTypeId:featureId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations/{operationId}`
- `list(featurestoreId:entityTypeId:featureId:_:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/features/{featureId}/operations`

### `GoogleVertexAIContracts7.Featurestores.EntityTypes.Operations`

- `cancel(featurestoreId:entityTypeId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}:cancel`
- `wait(featurestoreId:entityTypeId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}:wait`
- `get(featurestoreId:entityTypeId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}`
- `delete(featurestoreId:entityTypeId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations/{operationId}`
- `list(featurestoreId:entityTypeId:_:)`: `GET /v1/featurestores/{featurestoreId}/entityTypes/{entityTypeId}/operations`

### `GoogleVertexAIContracts7.Featurestores.Operations`

- `cancel(featurestoreId:operationId:)`: `POST /v1/featurestores/{featurestoreId}/operations/{operationId}:cancel`
- `wait(featurestoreId:operationId:_:)`: `POST /v1/featurestores/{featurestoreId}/operations/{operationId}:wait`
- `get(featurestoreId:operationId:)`: `GET /v1/featurestores/{featurestoreId}/operations/{operationId}`
- `delete(featurestoreId:operationId:)`: `DELETE /v1/featurestores/{featurestoreId}/operations/{operationId}`
- `list(featurestoreId:_:)`: `GET /v1/featurestores/{featurestoreId}/operations`

### `GoogleVertexAIContracts7.HyperparameterTuningJobs.Operations`

- `cancel(hyperparameterTuningJobId:operationId:)`: `POST /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:cancel`
- `wait(hyperparameterTuningJobId:operationId:_:)`: `POST /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}:wait`
- `get(hyperparameterTuningJobId:operationId:)`: `GET /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `delete(hyperparameterTuningJobId:operationId:)`: `DELETE /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations/{operationId}`
- `list(hyperparameterTuningJobId:_:)`: `GET /v1/hyperparameterTuningJobs/{hyperparameterTuningJobId}/operations`

### `GoogleVertexAIContracts7.IndexEndpoints.Operations`

- `cancel(indexEndpointId:operationId:)`: `POST /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}:cancel`
- `wait(indexEndpointId:operationId:_:)`: `POST /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}:wait`
- `get(indexEndpointId:operationId:)`: `GET /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `delete(indexEndpointId:operationId:)`: `DELETE /v1/indexEndpoints/{indexEndpointId}/operations/{operationId}`
- `list(indexEndpointId:_:)`: `GET /v1/indexEndpoints/{indexEndpointId}/operations`

### `GoogleVertexAIContracts7.Indexes.Operations`

- `cancel(indexId:operationId:)`: `POST /v1/indexes/{indexId}/operations/{operationId}:cancel`
- `wait(indexId:operationId:_:)`: `POST /v1/indexes/{indexId}/operations/{operationId}:wait`
- `get(indexId:operationId:)`: `GET /v1/indexes/{indexId}/operations/{operationId}`
- `delete(indexId:operationId:)`: `DELETE /v1/indexes/{indexId}/operations/{operationId}`
- `list(indexId:_:)`: `GET /v1/indexes/{indexId}/operations`

### `GoogleVertexAIContracts7.Interactions`

- `cancel(interactionId:)`: `POST /v1/interactions/{interactionId}:cancel`
- `poll(interactionId:_:)`: `GET /v1/interactions/{interactionId}:poll`
- `stream(interactionId:_:)`: `GET /v1/interactions/{interactionId}:stream`

### `GoogleVertexAIContracts7.MemoryBanks.Memories.Operations`

- `cancel(memoryBankId:memoryId:operationId:)`: `POST /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}:cancel`
- `wait(memoryBankId:memoryId:operationId:_:)`: `POST /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}:wait`
- `get(memoryBankId:memoryId:operationId:)`: `GET /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}`
- `delete(memoryBankId:memoryId:operationId:)`: `DELETE /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations/{operationId}`
- `list(memoryBankId:memoryId:_:)`: `GET /v1/memoryBanks/{memoryBankId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts7.MemoryBanks.Operations`

- `cancel(memoryBankId:operationId:)`: `POST /v1/memoryBanks/{memoryBankId}/operations/{operationId}:cancel`
- `wait(memoryBankId:operationId:_:)`: `POST /v1/memoryBanks/{memoryBankId}/operations/{operationId}:wait`
- `get(memoryBankId:operationId:)`: `GET /v1/memoryBanks/{memoryBankId}/operations/{operationId}`
- `delete(memoryBankId:operationId:)`: `DELETE /v1/memoryBanks/{memoryBankId}/operations/{operationId}`
- `list(memoryBankId:_:)`: `GET /v1/memoryBanks/{memoryBankId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Artifacts.Operations`

- `cancel(metadataStoreId:artifactId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:artifactId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}:wait`
- `get(metadataStoreId:artifactId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}`
- `delete(metadataStoreId:artifactId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations/{operationId}`
- `list(metadataStoreId:artifactId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/artifacts/{artifactId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Contexts.Operations`

- `cancel(metadataStoreId:contextId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:contextId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}:wait`
- `get(metadataStoreId:contextId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}`
- `delete(metadataStoreId:contextId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations/{operationId}`
- `list(metadataStoreId:contextId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/contexts/{contextId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Executions.Operations`

- `cancel(metadataStoreId:executionId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:executionId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}:wait`
- `get(metadataStoreId:executionId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}`
- `delete(metadataStoreId:executionId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations/{operationId}`
- `list(metadataStoreId:executionId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/executions/{executionId}/operations`

### `GoogleVertexAIContracts7.MetadataStores.Operations`

- `cancel(metadataStoreId:operationId:)`: `POST /v1/metadataStores/{metadataStoreId}/operations/{operationId}:cancel`
- `wait(metadataStoreId:operationId:_:)`: `POST /v1/metadataStores/{metadataStoreId}/operations/{operationId}:wait`
- `get(metadataStoreId:operationId:)`: `GET /v1/metadataStores/{metadataStoreId}/operations/{operationId}`
- `delete(metadataStoreId:operationId:)`: `DELETE /v1/metadataStores/{metadataStoreId}/operations/{operationId}`
- `list(metadataStoreId:_:)`: `GET /v1/metadataStores/{metadataStoreId}/operations`

### `GoogleVertexAIContracts7.MigratableResources.Operations`

- `cancel(migratableResourceId:operationId:)`: `POST /v1/migratableResources/{migratableResourceId}/operations/{operationId}:cancel`
- `wait(migratableResourceId:operationId:_:)`: `POST /v1/migratableResources/{migratableResourceId}/operations/{operationId}:wait`
- `get(migratableResourceId:operationId:)`: `GET /v1/migratableResources/{migratableResourceId}/operations/{operationId}`
- `delete(migratableResourceId:operationId:)`: `DELETE /v1/migratableResources/{migratableResourceId}/operations/{operationId}`
- `list(migratableResourceId:_:)`: `GET /v1/migratableResources/{migratableResourceId}/operations`

### `GoogleVertexAIContracts7.ModelDeploymentMonitoringJobs.Operations`

- `cancel(modelDeploymentMonitoringJobId:operationId:)`: `POST /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:cancel`
- `wait(modelDeploymentMonitoringJobId:operationId:_:)`: `POST /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}:wait`
- `get(modelDeploymentMonitoringJobId:operationId:)`: `GET /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `delete(modelDeploymentMonitoringJobId:operationId:)`: `DELETE /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations/{operationId}`
- `list(modelDeploymentMonitoringJobId:_:)`: `GET /v1/modelDeploymentMonitoringJobs/{modelDeploymentMonitoringJobId}/operations`

### `GoogleVertexAIContracts7.Models.Evaluations.Operations`

- `cancel(modelId:evaluationId:operationId:)`: `POST /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}:cancel`
- `wait(modelId:evaluationId:operationId:_:)`: `POST /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}:wait`
- `get(modelId:evaluationId:operationId:)`: `GET /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}`
- `delete(modelId:evaluationId:operationId:)`: `DELETE /v1/models/{modelId}/evaluations/{evaluationId}/operations/{operationId}`
- `list(modelId:evaluationId:_:)`: `GET /v1/models/{modelId}/evaluations/{evaluationId}/operations`

### `GoogleVertexAIContracts7.Models.Operations`

- `cancel(modelId:operationId:)`: `POST /v1/models/{modelId}/operations/{operationId}:cancel`
- `wait(modelId:operationId:_:)`: `POST /v1/models/{modelId}/operations/{operationId}:wait`
- `get(modelId:operationId:)`: `GET /v1/models/{modelId}/operations/{operationId}`
- `delete(modelId:operationId:)`: `DELETE /v1/models/{modelId}/operations/{operationId}`
- `list(modelId:_:)`: `GET /v1/models/{modelId}/operations`

### `GoogleVertexAIContracts7.NotebookExecutionJobs.Operations`

- `cancel(notebookExecutionJobId:operationId:)`: `POST /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:cancel`
- `wait(notebookExecutionJobId:operationId:_:)`: `POST /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}:wait`
- `get(notebookExecutionJobId:operationId:)`: `GET /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `delete(notebookExecutionJobId:operationId:)`: `DELETE /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations/{operationId}`
- `list(notebookExecutionJobId:_:)`: `GET /v1/notebookExecutionJobs/{notebookExecutionJobId}/operations`

### `GoogleVertexAIContracts7.NotebookRuntimeTemplates.Operations`

- `cancel(notebookRuntimeTemplateId:operationId:)`: `POST /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:cancel`
- `wait(notebookRuntimeTemplateId:operationId:_:)`: `POST /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}:wait`
- `get(notebookRuntimeTemplateId:operationId:)`: `GET /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `delete(notebookRuntimeTemplateId:operationId:)`: `DELETE /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations/{operationId}`
- `list(notebookRuntimeTemplateId:_:)`: `GET /v1/notebookRuntimeTemplates/{notebookRuntimeTemplateId}/operations`

### `GoogleVertexAIContracts7.NotebookRuntimes.Operations`

- `cancel(notebookRuntimeId:operationId:)`: `POST /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:cancel`
- `wait(notebookRuntimeId:operationId:_:)`: `POST /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}:wait`
- `get(notebookRuntimeId:operationId:)`: `GET /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `delete(notebookRuntimeId:operationId:)`: `DELETE /v1/notebookRuntimes/{notebookRuntimeId}/operations/{operationId}`
- `list(notebookRuntimeId:_:)`: `GET /v1/notebookRuntimes/{notebookRuntimeId}/operations`

### `GoogleVertexAIContracts7.OnlineEvaluators.Operations`

- `cancel(onlineEvaluatorId:operationId:)`: `POST /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:cancel`
- `wait(onlineEvaluatorId:operationId:_:)`: `POST /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}:wait`
- `get(onlineEvaluatorId:operationId:)`: `GET /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `delete(onlineEvaluatorId:operationId:)`: `DELETE /v1/onlineEvaluators/{onlineEvaluatorId}/operations/{operationId}`
- `list(onlineEvaluatorId:_:)`: `GET /v1/onlineEvaluators/{onlineEvaluatorId}/operations`

### `GoogleVertexAIContracts7.Operations`

- `cancel(operationId:)`: `POST /v1/operations/{operationId}:cancel`
- `wait(operationId:_:)`: `POST /v1/operations/{operationId}:wait`
- `get(operationId:)`: `GET /v1/operations/{operationId}`
- `delete(operationId:)`: `DELETE /v1/operations/{operationId}`
- `list(_:)`: `GET /v1/operations`

### `GoogleVertexAIContracts7.PersistentResources.Operations`

- `cancel(persistentResourceId:operationId:)`: `POST /v1/persistentResources/{persistentResourceId}/operations/{operationId}:cancel`
- `wait(persistentResourceId:operationId:_:)`: `POST /v1/persistentResources/{persistentResourceId}/operations/{operationId}:wait`
- `get(persistentResourceId:operationId:)`: `GET /v1/persistentResources/{persistentResourceId}/operations/{operationId}`
- `delete(persistentResourceId:operationId:)`: `DELETE /v1/persistentResources/{persistentResourceId}/operations/{operationId}`
- `list(persistentResourceId:_:)`: `GET /v1/persistentResources/{persistentResourceId}/operations`

### `GoogleVertexAIContracts7.PipelineJobs.Operations`

- `cancel(pipelineJobId:operationId:)`: `POST /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}:cancel`
- `wait(pipelineJobId:operationId:_:)`: `POST /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}:wait`
- `get(pipelineJobId:operationId:)`: `GET /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `delete(pipelineJobId:operationId:)`: `DELETE /v1/pipelineJobs/{pipelineJobId}/operations/{operationId}`
- `list(pipelineJobId:_:)`: `GET /v1/pipelineJobs/{pipelineJobId}/operations`

### `GoogleVertexAIContracts7.Publishers.Models`

- `computeTokens(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:computeTokens`
- `countTokens(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:countTokens`
- `fetchPredictOperation(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:fetchPredictOperation`
- `generateContent(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:generateContent`
- `predict(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:predict`
- `predictLongRunning(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:predictLongRunning`
- `streamGenerateContent(publisherId:modelId:_:)`: `POST /v1/publishers/{publisherId}/models/{modelId}:streamGenerateContent?alt=sse`
- `get(publisherId:modelId:_:)`: `GET /v1/publishers/{publisherId}/models/{modelId}`

### `GoogleVertexAIContracts7.RagCorpora.Operations`

- `cancel(ragCorporaId:operationId:)`: `POST /v1/ragCorpora/{ragCorporaId}/operations/{operationId}:cancel`
- `wait(ragCorporaId:operationId:_:)`: `POST /v1/ragCorpora/{ragCorporaId}/operations/{operationId}:wait`
- `get(ragCorporaId:operationId:)`: `GET /v1/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `delete(ragCorporaId:operationId:)`: `DELETE /v1/ragCorpora/{ragCorporaId}/operations/{operationId}`
- `list(ragCorporaId:_:)`: `GET /v1/ragCorpora/{ragCorporaId}/operations`

### `GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations`

- `cancel(ragCorporaId:ragFileId:operationId:)`: `POST /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}:cancel`
- `wait(ragCorporaId:ragFileId:operationId:_:)`: `POST /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}:wait`
- `get(ragCorporaId:ragFileId:operationId:)`: `GET /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}`
- `delete(ragCorporaId:ragFileId:operationId:)`: `DELETE /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations/{operationId}`
- `list(ragCorporaId:ragFileId:_:)`: `GET /v1/ragCorpora/{ragCorporaId}/ragFiles/{ragFileId}/operations`

### `GoogleVertexAIContracts8.RagEngineConfig.Operations`

- `cancel(operationId:)`: `POST /v1/ragEngineConfig/operations/{operationId}:cancel`
- `wait(operationId:_:)`: `POST /v1/ragEngineConfig/operations/{operationId}:wait`
- `get(operationId:)`: `GET /v1/ragEngineConfig/operations/{operationId}`
- `delete(operationId:)`: `DELETE /v1/ragEngineConfig/operations/{operationId}`
- `list(_:)`: `GET /v1/ragEngineConfig/operations`

### `GoogleVertexAIContracts8.ReasoningEngines`

- `asyncQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:asyncQuery`
- `cancelAsyncQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:cancelAsyncQuery`
- `executeCode(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:executeCode`
- `query(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:query`
- `streamQuery(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}:streamQuery`
- `list(_:)`: `GET /v1/reasoningEngines`
- `create(_:_:)`: `POST /v1/reasoningEngines`
- `get(reasoningEngineId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}`
- `update(reasoningEngineId:_:_:)`: `PATCH /v1/reasoningEngines/{reasoningEngineId}`
- `delete(reasoningEngineId:_:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}`

### `GoogleVertexAIContracts8.ReasoningEngines.Memories.Operations`

- `cancel(reasoningEngineId:memoryId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:memoryId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}:wait`
- `get(reasoningEngineId:memoryId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}`
- `delete(reasoningEngineId:memoryId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations/{operationId}`
- `list(reasoningEngineId:memoryId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/memories/{memoryId}/operations`

### `GoogleVertexAIContracts8.ReasoningEngines.Operations`

- `cancel(reasoningEngineId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}:wait`
- `get(reasoningEngineId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `delete(reasoningEngineId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/operations/{operationId}`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/operations`

### `GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions`

- `query(reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:query`
- `streamQuery(reasoningEngineId:runtimeRevisionId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/runtimeRevisions/{runtimeRevisionId}:streamQuery`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots`

- `get(reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `delete(reasoningEngineId:sandboxEnvironmentSnapshotId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentSnapshots.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentSnapshotId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentSnapshots/{sandboxEnvironmentSnapshotId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates`

- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `create(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates`
- `get(reasoningEngineId:sandboxEnvironmentTemplateId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`
- `delete(reasoningEngineId:sandboxEnvironmentTemplateId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironmentTemplates.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentTemplateId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironmentTemplates/{sandboxEnvironmentTemplateId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments`

- `authorizeAccess(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:authorizeAccess`
- `execute(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:execute`
- `pause(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:pause`
- `resume(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:resume`
- `snapshot(reasoningEngineId:sandboxEnvironmentId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}:snapshot`
- `list(reasoningEngineId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `create(reasoningEngineId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments`
- `get(reasoningEngineId:sandboxEnvironmentId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`
- `delete(reasoningEngineId:sandboxEnvironmentId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}`

### `GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Operations`

- `cancel(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sandboxEnvironmentId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}`
- `delete(reasoningEngineId:sandboxEnvironmentId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sandboxEnvironments/{sandboxEnvironmentId}/operations/{operationId}`

### `GoogleVertexAIContracts8.ReasoningEngines.Sessions.Operations`

- `cancel(reasoningEngineId:sessionId:operationId:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}:cancel`
- `wait(reasoningEngineId:sessionId:operationId:_:)`: `POST /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}:wait`
- `get(reasoningEngineId:sessionId:operationId:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}`
- `delete(reasoningEngineId:sessionId:operationId:)`: `DELETE /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations/{operationId}`
- `list(reasoningEngineId:sessionId:_:)`: `GET /v1/reasoningEngines/{reasoningEngineId}/sessions/{sessionId}/operations`

### `GoogleVertexAIContracts8.Schedules.Operations`

- `cancel(scheduleId:operationId:)`: `POST /v1/schedules/{scheduleId}/operations/{operationId}:cancel`
- `wait(scheduleId:operationId:_:)`: `POST /v1/schedules/{scheduleId}/operations/{operationId}:wait`
- `get(scheduleId:operationId:)`: `GET /v1/schedules/{scheduleId}/operations/{operationId}`
- `delete(scheduleId:operationId:)`: `DELETE /v1/schedules/{scheduleId}/operations/{operationId}`
- `list(scheduleId:_:)`: `GET /v1/schedules/{scheduleId}/operations`

### `GoogleVertexAIContracts8.SemanticGovernancePolicies.Operations`

- `cancel(semanticGovernancePolicyId:operationId:)`: `POST /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:cancel`
- `wait(semanticGovernancePolicyId:operationId:_:)`: `POST /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}:wait`
- `get(semanticGovernancePolicyId:operationId:)`: `GET /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `delete(semanticGovernancePolicyId:operationId:)`: `DELETE /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations/{operationId}`
- `list(semanticGovernancePolicyId:_:)`: `GET /v1/semanticGovernancePolicies/{semanticGovernancePolicyId}/operations`

### `GoogleVertexAIContracts8.ServingProfiles.Operations`

- `cancel(servingProfileId:operationId:)`: `POST /v1/servingProfiles/{servingProfileId}/operations/{operationId}:cancel`
- `wait(servingProfileId:operationId:_:)`: `POST /v1/servingProfiles/{servingProfileId}/operations/{operationId}:wait`
- `get(servingProfileId:operationId:)`: `GET /v1/servingProfiles/{servingProfileId}/operations/{operationId}`
- `delete(servingProfileId:operationId:)`: `DELETE /v1/servingProfiles/{servingProfileId}/operations/{operationId}`
- `list(servingProfileId:_:)`: `GET /v1/servingProfiles/{servingProfileId}/operations`

### `GoogleVertexAIContracts8.Skills.Operations`

- `cancel(skillId:operationId:)`: `POST /v1/skills/{skillId}/operations/{operationId}:cancel`
- `wait(skillId:operationId:_:)`: `POST /v1/skills/{skillId}/operations/{operationId}:wait`
- `get(skillId:operationId:)`: `GET /v1/skills/{skillId}/operations/{operationId}`
- `delete(skillId:operationId:)`: `DELETE /v1/skills/{skillId}/operations/{operationId}`
- `list(skillId:_:)`: `GET /v1/skills/{skillId}/operations`

### `GoogleVertexAIContracts8.SpecialistPools.Operations`

- `cancel(specialistPoolId:operationId:)`: `POST /v1/specialistPools/{specialistPoolId}/operations/{operationId}:cancel`
- `wait(specialistPoolId:operationId:_:)`: `POST /v1/specialistPools/{specialistPoolId}/operations/{operationId}:wait`
- `get(specialistPoolId:operationId:)`: `GET /v1/specialistPools/{specialistPoolId}/operations/{operationId}`
- `delete(specialistPoolId:operationId:)`: `DELETE /v1/specialistPools/{specialistPoolId}/operations/{operationId}`
- `list(specialistPoolId:_:)`: `GET /v1/specialistPools/{specialistPoolId}/operations`

### `GoogleVertexAIContracts8.Studies.Operations`

- `cancel(studyId:operationId:)`: `POST /v1/studies/{studyId}/operations/{operationId}:cancel`
- `wait(studyId:operationId:_:)`: `POST /v1/studies/{studyId}/operations/{operationId}:wait`
- `get(studyId:operationId:)`: `GET /v1/studies/{studyId}/operations/{operationId}`
- `delete(studyId:operationId:)`: `DELETE /v1/studies/{studyId}/operations/{operationId}`
- `list(studyId:_:)`: `GET /v1/studies/{studyId}/operations`

### `GoogleVertexAIContracts8.Studies.Trials.Operations`

- `cancel(studyId:trialId:operationId:)`: `POST /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}:cancel`
- `wait(studyId:trialId:operationId:_:)`: `POST /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}:wait`
- `get(studyId:trialId:operationId:)`: `GET /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}`
- `delete(studyId:trialId:operationId:)`: `DELETE /v1/studies/{studyId}/trials/{trialId}/operations/{operationId}`
- `list(studyId:trialId:_:)`: `GET /v1/studies/{studyId}/trials/{trialId}/operations`

### `GoogleVertexAIContracts8.TaskStores.Operations`

- `cancel(taskStoreId:operationId:)`: `POST /v1/taskStores/{taskStoreId}/operations/{operationId}:cancel`
- `wait(taskStoreId:operationId:_:)`: `POST /v1/taskStores/{taskStoreId}/operations/{operationId}:wait`
- `get(taskStoreId:operationId:)`: `GET /v1/taskStores/{taskStoreId}/operations/{operationId}`
- `delete(taskStoreId:operationId:)`: `DELETE /v1/taskStores/{taskStoreId}/operations/{operationId}`
- `list(taskStoreId:_:)`: `GET /v1/taskStores/{taskStoreId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Operations`

- `cancel(tensorboardId:experimentId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}:cancel`
- `wait(tensorboardId:experimentId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}:wait`
- `get(tensorboardId:experimentId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}`
- `delete(tensorboardId:experimentId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations/{operationId}`
- `list(tensorboardId:experimentId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.Operations`

- `cancel(tensorboardId:experimentId:runId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}:cancel`
- `wait(tensorboardId:experimentId:runId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}:wait`
- `get(tensorboardId:experimentId:runId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}`
- `delete(tensorboardId:experimentId:runId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations/{operationId}`
- `list(tensorboardId:experimentId:runId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Experiments.Runs.TimeSeries.Operations`

- `cancel(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:cancel`
- `wait(tensorboardId:experimentId:runId:timeSeriesId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}:wait`
- `get(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `delete(tensorboardId:experimentId:runId:timeSeriesId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/{experimentId}/{runId}/{timeSeriesId}/{operationId}`
- `list(tensorboardId:experimentId:runId:timeSeriesId:_:)`: `GET /v1/tensorboards/{tensorboardId}/experiments/{experimentId}/runs/{runId}/timeSeries/{timeSeriesId}/operations`

### `GoogleVertexAIContracts8.Tensorboards.Operations`

- `cancel(tensorboardId:operationId:)`: `POST /v1/tensorboards/{tensorboardId}/operations/{operationId}:cancel`
- `wait(tensorboardId:operationId:_:)`: `POST /v1/tensorboards/{tensorboardId}/operations/{operationId}:wait`
- `get(tensorboardId:operationId:)`: `GET /v1/tensorboards/{tensorboardId}/operations/{operationId}`
- `delete(tensorboardId:operationId:)`: `DELETE /v1/tensorboards/{tensorboardId}/operations/{operationId}`
- `list(tensorboardId:_:)`: `GET /v1/tensorboards/{tensorboardId}/operations`

### `GoogleVertexAIContracts8.TrainingPipelines.Operations`

- `cancel(trainingPipelineId:operationId:)`: `POST /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}:cancel`
- `wait(trainingPipelineId:operationId:_:)`: `POST /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}:wait`
- `get(trainingPipelineId:operationId:)`: `GET /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `delete(trainingPipelineId:operationId:)`: `DELETE /v1/trainingPipelines/{trainingPipelineId}/operations/{operationId}`
- `list(trainingPipelineId:_:)`: `GET /v1/trainingPipelines/{trainingPipelineId}/operations`

### `GoogleVertexAIContracts8.TuningJobs.Operations`

- `cancel(tuningJobId:operationId:)`: `POST /v1/tuningJobs/{tuningJobId}/operations/{operationId}:cancel`
- `wait(tuningJobId:operationId:_:)`: `POST /v1/tuningJobs/{tuningJobId}/operations/{operationId}:wait`
- `get(tuningJobId:operationId:)`: `GET /v1/tuningJobs/{tuningJobId}/operations/{operationId}`
- `delete(tuningJobId:operationId:)`: `DELETE /v1/tuningJobs/{tuningJobId}/operations/{operationId}`
- `list(tuningJobId:_:)`: `GET /v1/tuningJobs/{tuningJobId}/operations`

### `GoogleVertexAIContracts9.Projects.CacheConfig`

- `get(projectId:)`: `GET /v1/projects/{projectId}/cacheConfig`
- `update(projectId:_:_:)`: `PATCH /v1/projects/{projectId}/cacheConfig`

### `GoogleVertexAIContracts9.Projects.Locations`

- `askContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:askContexts`
- `asyncRetrieveContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:asyncRetrieveContexts`
- `augmentPrompt(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:augmentPrompt`
- `corroborateContent(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:corroborateContent`
- `deploy(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:deploy`
- `evaluateDataset(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:evaluateDataset`
- `evaluateInstances(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:evaluateInstances`
- `generateInstanceRubrics(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateInstanceRubrics`
- `generateLossClusters(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateLossClusters`
- `generateSyntheticData(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateSyntheticData`
- `generateUserScenarios(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:generateUserScenarios`
- `retrieveContexts(projectId:locationId:_:)`: `POST /v1/projects/{projectId}/locations/{locationId}:retrieveContexts`
- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/locations`

## Laws

- `Google.VertexAI.API.Laws.reads(_:)`

## Left out

- The calls that Google offers over gRPC alone, both directions streamed (`StreamDirectPredict`, `StreamDirectRawPredict`, `StreamingPredict`, `StreamingRawPredict`, `FeatureViewDirectWrite`), and the Live API: the description of the REST API does not hold them.
- Parts as they arrive from `streamRawPredict` and `streamQuery`: their replies are the bytes of the model's own answer, given whole.
- A word that marks the end of `streamGenerateContent`: Google states none, so a stream ends where Google closes it, and one that is cut between two parts is not told apart from a whole one.
- A service account's sign-in: the client takes an access token or an API key. [google-identity](https://github.com/rule-interfaces/google-identity) gives a token; a server signs in with the key file of a service account through its product `Google Identity Service`.
- An API key asks Google's models without a project, in Google's express mode, which is a preview. `http` is an `HTTP.Client`:

  ```swift
  let client = Google.VertexAI.client(key: try Google.VertexAI.Key(key), over: http)
  let gemini = Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("gemini-2.5-flash")
  for try await part in try await gemini.streamGenerateContent(contents: [.init(parts: [.init(text: "Hello")], role: "user")]) {
      print(part.candidates?.first?.content?.parts?.first?.text ?? "")
  }
  ```

  With a project, sign with an access token and send the calls to the address of the location:

  ```swift
  let client = try Google.VertexAI.client(access: token, origin: Google.VertexAI.origin(location: "europe-west4")!, over: http)
  let models = Google.VertexAI.Path(Google.VertexAI.API(over: client)).project("my-project").location("europe-west4").publisher("google")
  ```

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/aiplatform.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/aiplatform.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in it, and from which source.

`swift run --traits Generator "Google VertexAI Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
