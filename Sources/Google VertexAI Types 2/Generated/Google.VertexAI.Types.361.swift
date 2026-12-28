import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModelCallToActionRegionalResourceReferences: Hashable, Sendable, JSON.Coded {
        @Named("colabNotebookDisabled")
        public var colabNotebookDisabled: Bool?
        public var references: [String: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelResourceReference]?
        @Named("resourceDescription")
        public var resourceDescription: String?
        @Named("resourceTitle")
        public var resourceTitle: String?
        @Named("resourceUseCase")
        public var resourceUseCase: String?
        @Named("supportsWorkbench")
        public var supportsWorkbench: Bool?
        public var title: String?

        public init(
            colabNotebookDisabled: Bool? = nil,
            references: [String: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelResourceReference]? = nil,
            resourceDescription: String? = nil,
            resourceTitle: String? = nil,
            resourceUseCase: String? = nil,
            supportsWorkbench: Bool? = nil,
            title: String? = nil
        ) {
            self.colabNotebookDisabled = colabNotebookDisabled
            self.references = references
            self.resourceDescription = resourceDescription
            self.resourceTitle = resourceTitle
            self.resourceUseCase = resourceUseCase
            self.supportsWorkbench = supportsWorkbench
            self.title = title
        }
    }
}
