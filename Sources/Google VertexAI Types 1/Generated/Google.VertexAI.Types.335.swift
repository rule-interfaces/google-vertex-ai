import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecPythonSpec: Hashable, Sendable, JSON.Coded {
        @Named("entrypointModule")
        public var entrypointModule: String?
        @Named("entrypointObject")
        public var entrypointObject: String?
        @Named("requirementsFile")
        public var requirementsFile: String?
        public var version: String?

        public init(entrypointModule: String? = nil, entrypointObject: String? = nil, requirementsFile: String? = nil, version: String? = nil) {
            self.entrypointModule = entrypointModule
            self.entrypointObject = entrypointObject
            self.requirementsFile = requirementsFile
            self.version = version
        }
    }
}
