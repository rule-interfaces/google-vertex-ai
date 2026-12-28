import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntime: Hashable, Sendable, JSON.Coded {
        @Named("customContainerImage")
        public var customContainerImage: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeContainerImage?
        @Named("vmImage")
        public var vmImage: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeVmImage?

        public init(
            customContainerImage: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeContainerImage? = nil,
            vmImage: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobWorkbenchRuntimeVmImage? = nil
        ) {
            self.customContainerImage = customContainerImage
            self.vmImage = vmImage
        }
    }
}
