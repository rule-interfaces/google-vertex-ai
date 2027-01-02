import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PublisherModel: Hashable, Sendable, JSON.Coded {
        public var frameworks: [String]?
        @Named("launchStage")
        public var launchStage: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.LaunchStage?
        public var name: String?
        @Named("openSourceCategory")
        public var openSourceCategory: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.OpenSourceCategory?
        @Named("predictSchemata")
        public var predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata?
        @Named("publisherModelTemplate")
        public var publisherModelTemplate: String?
        @Named("supportedActions")
        public var supportedActions: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToAction?
        @Named("versionId")
        public var versionId: String?
        @Named("versionState")
        public var versionState: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.VersionState?

        @inline(never)
        public init(
            frameworks: [String]? = nil,
            launchStage: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.LaunchStage? = nil,
            name: String? = nil,
            openSourceCategory: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.OpenSourceCategory? = nil,
            predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata? = nil,
            publisherModelTemplate: String? = nil,
            supportedActions: Google.VertexAI.GoogleCloudAiplatformV1PublisherModelCallToAction? = nil,
            versionId: String? = nil,
            versionState: Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.VersionState? = nil
        ) {
            self.frameworks = frameworks
            self.launchStage = launchStage
            self.name = name
            self.openSourceCategory = openSourceCategory
            self.predictSchemata = predictSchemata
            self.publisherModelTemplate = publisherModelTemplate
            self.supportedActions = supportedActions
            self.versionId = versionId
            self.versionState = versionState
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.LaunchStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LAUNCH_STAGE_UNSPECIFIED": .launchStageUnspecified
            case "EXPERIMENTAL": .experimental
            case "PRIVATE_PREVIEW": .privatePreview
            case "PUBLIC_PREVIEW": .publicPreview
            case "GA": .ga
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .launchStageUnspecified: "LAUNCH_STAGE_UNSPECIFIED"
        case .experimental: "EXPERIMENTAL"
        case .privatePreview: "PRIVATE_PREVIEW"
        case .publicPreview: "PUBLIC_PREVIEW"
        case .ga: "GA"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.OpenSourceCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN_SOURCE_CATEGORY_UNSPECIFIED": .openSourceCategoryUnspecified
            case "PROPRIETARY": .proprietary
            case "GOOGLE_OWNED_OSS_WITH_GOOGLE_CHECKPOINT": .googleOwnedOssWithGoogleCheckpoint
            case "THIRD_PARTY_OWNED_OSS_WITH_GOOGLE_CHECKPOINT": .thirdPartyOwnedOssWithGoogleCheckpoint
            case "GOOGLE_OWNED_OSS": .googleOwnedOss
            case "THIRD_PARTY_OWNED_OSS": .thirdPartyOwnedOss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openSourceCategoryUnspecified: "OPEN_SOURCE_CATEGORY_UNSPECIFIED"
        case .proprietary: "PROPRIETARY"
        case .googleOwnedOssWithGoogleCheckpoint: "GOOGLE_OWNED_OSS_WITH_GOOGLE_CHECKPOINT"
        case .thirdPartyOwnedOssWithGoogleCheckpoint: "THIRD_PARTY_OWNED_OSS_WITH_GOOGLE_CHECKPOINT"
        case .googleOwnedOss: "GOOGLE_OWNED_OSS"
        case .thirdPartyOwnedOss: "THIRD_PARTY_OWNED_OSS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel.VersionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERSION_STATE_UNSPECIFIED": .versionStateUnspecified
            case "VERSION_STATE_STABLE": .versionStateStable
            case "VERSION_STATE_UNSTABLE": .versionStateUnstable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .versionStateUnspecified: "VERSION_STATE_UNSPECIFIED"
        case .versionStateStable: "VERSION_STATE_STABLE"
        case .versionStateUnstable: "VERSION_STATE_UNSTABLE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel {
    public enum LaunchStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case launchStageUnspecified
        case experimental
        case privatePreview
        case publicPreview
        case ga
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel {
    public enum OpenSourceCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openSourceCategoryUnspecified
        case proprietary
        case googleOwnedOssWithGoogleCheckpoint
        case thirdPartyOwnedOssWithGoogleCheckpoint
        case googleOwnedOss
        case thirdPartyOwnedOss
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PublisherModel {
    public enum VersionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionStateUnspecified
        case versionStateStable
        case versionStateUnstable
        case other(String)
    }
}
