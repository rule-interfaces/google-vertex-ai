import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecPackageSpec: Hashable, Sendable, JSON.Coded {
        @Named("dependencyFilesGcsUri")
        public var dependencyFilesGcsUri: String?
        @Named("pickleObjectGcsUri")
        public var pickleObjectGcsUri: String?
        @Named("pythonVersion")
        public var pythonVersion: String?
        @Named("requirementsGcsUri")
        public var requirementsGcsUri: String?

        public init(dependencyFilesGcsUri: String? = nil, pickleObjectGcsUri: String? = nil, pythonVersion: String? = nil, requirementsGcsUri: String? = nil) {
            self.dependencyFilesGcsUri = dependencyFilesGcsUri
            self.pickleObjectGcsUri = pickleObjectGcsUri
            self.pythonVersion = pythonVersion
            self.requirementsGcsUri = requirementsGcsUri
        }
    }
}
