import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionDeploy: Hashable, Sendable, JSON.Coded {
        @Named("artifactUri")
        public var artifactUri: String?
        @Named("automaticResources")
        public var automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources?
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec?
        @Named("dedicatedResources")
        public var dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources?
        @Named("deployMetadata")
        public var deployMetadata: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployDeployMetadata?
        @Named("deployTaskName")
        public var deployTaskName: String?
        @Named("largeModelReference")
        public var largeModelReference: Google.VertexAI.GoogleCloudAiplatformV1LargeModelReference?
        @Named("modelDisplayName")
        public var modelDisplayName: String?
        @Named("publicArtifactUri")
        public var publicArtifactUri: String?
        @Named("sharedResources")
        public var sharedResources: String?
        public var title: String?

        @inline(never)
        public init(
            artifactUri: String? = nil,
            automaticResources: Google.VertexAI.GoogleCloudAiplatformV1AutomaticResources? = nil,
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec? = nil,
            dedicatedResources: Google.VertexAI.GoogleCloudAiplatformV1DedicatedResources? = nil,
            deployMetadata: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToActionDeployDeployMetadata? = nil,
            deployTaskName: String? = nil,
            largeModelReference: Google.VertexAI.GoogleCloudAiplatformV1LargeModelReference? = nil,
            modelDisplayName: String? = nil,
            publicArtifactUri: String? = nil,
            sharedResources: String? = nil,
            title: String? = nil
        ) {
            self.artifactUri = artifactUri
            self.automaticResources = automaticResources
            self.containerSpec = containerSpec
            self.dedicatedResources = dedicatedResources
            self.deployMetadata = deployMetadata
            self.deployTaskName = deployTaskName
            self.largeModelReference = largeModelReference
            self.modelDisplayName = modelDisplayName
            self.publicArtifactUri = publicArtifactUri
            self.sharedResources = sharedResources
            self.title = title
        }
    }
}
