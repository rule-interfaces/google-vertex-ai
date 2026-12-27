import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment: Hashable, Sendable, JSON.Coded {
        @Named("codeLanguage")
        public var codeLanguage: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.CodeLanguage?
        @Named("machineConfig")
        public var machineConfig: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.MachineConfig?

        public init(
            codeLanguage: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.CodeLanguage? = nil,
            machineConfig: Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.MachineConfig? = nil
        ) {
            self.codeLanguage = codeLanguage
            self.machineConfig = machineConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.CodeLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGUAGE_UNSPECIFIED": .languageUnspecified
            case "LANGUAGE_PYTHON": .languagePython
            case "LANGUAGE_JAVASCRIPT": .languageJavascript
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .languageUnspecified: "LANGUAGE_UNSPECIFIED"
        case .languagePython: "LANGUAGE_PYTHON"
        case .languageJavascript: "LANGUAGE_JAVASCRIPT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment.MachineConfig {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MACHINE_CONFIG_UNSPECIFIED": .machineConfigUnspecified
            case "MACHINE_CONFIG_VCPU4_RAM4GIB": .machineConfigVcpu4Ram4gib
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .machineConfigUnspecified: "MACHINE_CONFIG_UNSPECIFIED"
        case .machineConfigVcpu4Ram4gib: "MACHINE_CONFIG_VCPU4_RAM4GIB"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment {
    public enum CodeLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case languageUnspecified
        case languagePython
        case languageJavascript
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironmentSpecCodeExecutionEnvironment {
    public enum MachineConfig: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case machineConfigUnspecified
        case machineConfigVcpu4Ram4gib
        case other(String)
    }
}
