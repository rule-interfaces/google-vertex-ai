import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToAction: Hashable, Sendable, JSON.Coded {
        @Named("createApplication")
        public var createApplication: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        public var deploy: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeploy?
        @Named("deployGke")
        public var deployGke: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployGke?
        @Named("multiDeployVertex")
        public var multiDeployVertex: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployVertex?
        @Named("openEvaluationPipeline")
        public var openEvaluationPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("openFineTuningPipeline")
        public var openFineTuningPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("openFineTuningPipelines")
        public var openFineTuningPipelines: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenFineTuningPipelines?
        @Named("openGenerationAiStudio")
        public var openGenerationAiStudio: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("openGenie")
        public var openGenie: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("openNotebook")
        public var openNotebook: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("openNotebooks")
        public var openNotebooks: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenNotebooks?
        @Named("openPromptTuningPipeline")
        public var openPromptTuningPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("requestAccess")
        public var requestAccess: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences?
        @Named("viewRestApi")
        public var viewRestApi: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionViewRestApi?

        @inline(never)
        public init(
            createApplication: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            deploy: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeploy? = nil,
            deployGke: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployGke? = nil,
            multiDeployVertex: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployVertex? = nil,
            openEvaluationPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            openFineTuningPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            openFineTuningPipelines: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenFineTuningPipelines? = nil,
            openGenerationAiStudio: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            openGenie: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            openNotebook: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            openNotebooks: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionOpenNotebooks? = nil,
            openPromptTuningPipeline: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            requestAccess: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences? = nil,
            viewRestApi: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionViewRestApi? = nil
        ) {
            self.createApplication = createApplication
            self.deploy = deploy
            self.deployGke = deployGke
            self.multiDeployVertex = multiDeployVertex
            self.openEvaluationPipeline = openEvaluationPipeline
            self.openFineTuningPipeline = openFineTuningPipeline
            self.openFineTuningPipelines = openFineTuningPipelines
            self.openGenerationAiStudio = openGenerationAiStudio
            self.openGenie = openGenie
            self.openNotebook = openNotebook
            self.openNotebooks = openNotebooks
            self.openPromptTuningPipeline = openPromptTuningPipeline
            self.requestAccess = requestAccess
            self.viewRestApi = viewRestApi
        }
    }
}
