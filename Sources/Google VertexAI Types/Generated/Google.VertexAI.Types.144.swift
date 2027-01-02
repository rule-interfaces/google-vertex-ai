public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ServingProfile: Hashable, Sendable, JSON.Coded {
        @Named("cmekConfig")
        public var cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        public var scope: Google.VertexAI.GoogleCloudAiplatformV1ServingProfile.Scope?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cmekConfig: Google.VertexAI.GoogleCloudAiplatformV1ServingProfileCmekConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            name: String? = nil,
            scope: Google.VertexAI.GoogleCloudAiplatformV1ServingProfile.Scope? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cmekConfig = cmekConfig
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.name = name
            self.scope = scope
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ServingProfile.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVING_PROFILE_SCOPE_UNSPECIFIED": .servingProfileScopeUnspecified
            case "GEMINI_LIVE": .geminiLive
            case "INTERACTIONS_API": .interactionsApi
            case "RESPONSE_API": .responseApi
            case "VOICES_API": .voicesApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .servingProfileScopeUnspecified: "SERVING_PROFILE_SCOPE_UNSPECIFIED"
        case .geminiLive: "GEMINI_LIVE"
        case .interactionsApi: "INTERACTIONS_API"
        case .responseApi: "RESPONSE_API"
        case .voicesApi: "VOICES_API"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ServingProfile {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case servingProfileScopeUnspecified
        case geminiLive
        case interactionsApi
        case responseApi
        case voicesApi
        case other(String)
    }
}
