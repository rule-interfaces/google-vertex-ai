import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("defaultContainerCategory")
        public var defaultContainerCategory: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment.DefaultContainerCategory?
        public var resources: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateResourceRequirements?

        public init(
            defaultContainerCategory: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment.DefaultContainerCategory? = nil,
            resources: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateResourceRequirements? = nil
        ) {
            self.defaultContainerCategory = defaultContainerCategory
            self.resources = resources
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment.DefaultContainerCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT_CONTAINER_CATEGORY_UNSPECIFIED": .defaultContainerCategoryUnspecified
            case "DEFAULT_CONTAINER_CATEGORY_COMPUTER_USE": .defaultContainerCategoryComputerUse
            case "DEFAULT_CONTAINER_CATEGORY_SHELL_SANDBOX": .defaultContainerCategoryShellSandbox
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .defaultContainerCategoryUnspecified: "DEFAULT_CONTAINER_CATEGORY_UNSPECIFIED"
        case .defaultContainerCategoryComputerUse: "DEFAULT_CONTAINER_CATEGORY_COMPUTER_USE"
        case .defaultContainerCategoryShellSandbox: "DEFAULT_CONTAINER_CATEGORY_SHELL_SANDBOX"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentTemplateDefaultContainerEnvironment {
    public enum DefaultContainerCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case defaultContainerCategoryUnspecified
        case defaultContainerCategoryComputerUse
        case defaultContainerCategoryShellSandbox
        case other(String)
    }
}
