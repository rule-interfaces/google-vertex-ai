import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1ComputerUse: Hashable, Sendable, JSON.Coded {
        @Named("disabledSafetyPolicies")
        public var disabledSafetyPolicies: [Google.VertexAI.GenaiVertexV1ComputerUse.DisabledSafetyPolicies]?
        @Named("enablePromptInjectionDetection")
        public var enablePromptInjectionDetection: Bool?
        public var environment: Google.VertexAI.GenaiVertexV1ComputerUse.Environment?
        @Named("excludedPredefinedFunctions")
        public var excludedPredefinedFunctions: [String]?

        public init(
            disabledSafetyPolicies: [Google.VertexAI.GenaiVertexV1ComputerUse.DisabledSafetyPolicies]? = nil,
            enablePromptInjectionDetection: Bool? = nil,
            environment: Google.VertexAI.GenaiVertexV1ComputerUse.Environment? = nil,
            excludedPredefinedFunctions: [String]? = nil
        ) {
            self.disabledSafetyPolicies = disabledSafetyPolicies
            self.enablePromptInjectionDetection = enablePromptInjectionDetection
            self.environment = environment
            self.excludedPredefinedFunctions = excludedPredefinedFunctions
        }
    }
}

extension Google.VertexAI.GenaiVertexV1ComputerUse.DisabledSafetyPolicies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SAFETY_POLICY_UNSPECIFIED": .safetyPolicyUnspecified
            case "FINANCIAL_TRANSACTIONS": .financialTransactions
            case "SENSITIVE_DATA_MODIFICATION": .sensitiveDataModification
            case "COMMUNICATION_TOOL": .communicationTool
            case "ACCOUNT_CREATION": .accountCreation
            case "DATA_MODIFICATION": .dataModification
            case "USER_CONSENT_MANAGEMENT": .userConsentManagement
            case "LEGAL_TERMS_AND_AGREEMENTS": .legalTermsAndAgreements
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .safetyPolicyUnspecified: "SAFETY_POLICY_UNSPECIFIED"
        case .financialTransactions: "FINANCIAL_TRANSACTIONS"
        case .sensitiveDataModification: "SENSITIVE_DATA_MODIFICATION"
        case .communicationTool: "COMMUNICATION_TOOL"
        case .accountCreation: "ACCOUNT_CREATION"
        case .dataModification: "DATA_MODIFICATION"
        case .userConsentManagement: "USER_CONSENT_MANAGEMENT"
        case .legalTermsAndAgreements: "LEGAL_TERMS_AND_AGREEMENTS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1ComputerUse.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENVIRONMENT_UNSPECIFIED": .environmentUnspecified
            case "BROWSER": .browser
            case "MOBILE": .mobile
            case "DESKTOP": .desktop
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environmentUnspecified: "ENVIRONMENT_UNSPECIFIED"
        case .browser: "BROWSER"
        case .mobile: "MOBILE"
        case .desktop: "DESKTOP"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1ComputerUse {
    public enum DisabledSafetyPolicies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case safetyPolicyUnspecified
        case financialTransactions
        case sensitiveDataModification
        case communicationTool
        case accountCreation
        case dataModification
        case userConsentManagement
        case legalTermsAndAgreements
        case other(String)
    }
}

extension Google.VertexAI.GenaiVertexV1ComputerUse {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentUnspecified
        case browser
        case mobile
        case desktop
        case other(String)
    }
}
