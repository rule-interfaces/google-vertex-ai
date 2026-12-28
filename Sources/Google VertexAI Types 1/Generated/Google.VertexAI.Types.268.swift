public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest: Hashable, Sendable, JSON.Coded {
        public var actions: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.Actions]?
        @Named("claimGenerator")
        public var claimGenerator: String?
        @Named("creationTypes")
        public var creationTypes: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.CreationTypes]?
        @Named("signTime")
        public var signTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("signerCommonName")
        public var signerCommonName: String?
        @Named("signerOrganization")
        public var signerOrganization: String?

        public init(
            actions: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.Actions]? = nil,
            claimGenerator: String? = nil,
            creationTypes: [Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.CreationTypes]? = nil,
            signTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            signerCommonName: String? = nil,
            signerOrganization: String? = nil
        ) {
            self.actions = actions
            self.claimGenerator = claimGenerator
            self.creationTypes = creationTypes
            self.signTime = signTime
            self.signerCommonName = signerCommonName
            self.signerOrganization = signerOrganization
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.Actions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTION_UNSPECIFIED": .actionUnspecified
            case "ADJUSTED_COLOR_USING_GENAI_TOOLS": .adjustedColorUsingGenaiTools
            case "ADJUSTED_COLOR_USING_NON_GENAI_TOOLS": .adjustedColorUsingNonGenaiTools
            case "ADJUSTED_COLOR_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI": .adjustedColorUsingToolsPossiblyPoweredByGenai
            case "CHANGED_ORIENTATION": .changedOrientation
            case "CROPPED_USING_GENAI_TOOLS": .croppedUsingGenaiTools
            case "CROPPED_USING_NON_GENAI_TOOLS": .croppedUsingNonGenaiTools
            case "CROPPED_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI": .croppedUsingToolsPossiblyPoweredByGenai
            case "DELETED_CONTENT_USING_GENAI_TOOLS": .deletedContentUsingGenaiTools
            case "DELETED_CONTENT_USING_NON_GENAI_TOOLS": .deletedContentUsingNonGenaiTools
            case "DELETED_CONTENT_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI": .deletedContentUsingToolsPossiblyPoweredByGenai
            case "EDITED_USING_GENAI_TOOLS": .editedUsingGenaiTools
            case "EDITED_USING_NON_GENAI_TOOLS": .editedUsingNonGenaiTools
            case "EDITED_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI": .editedUsingToolsPossiblyPoweredByGenai
            case "EDITED_METADATA": .editedMetadata
            case "ENHANCED_WITHOUT_CHANGING_CONTENT": .enhancedWithoutChangingContent
            case "STYLIZED_USING_GENAI_FILTERS": .stylizedUsingGenaiFilters
            case "STYLIZED_USING_NON_GENAI_FILTERS": .stylizedUsingNonGenaiFilters
            case "STYLIZED_USING_FILTERS_POSSIBLY_POWERED_BY_GENAI": .stylizedUsingFiltersPossiblyPoweredByGenai
            case "REMOVED_SENSITIVE_METADATA": .removedSensitiveMetadata
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .actionUnspecified: "ACTION_UNSPECIFIED"
        case .adjustedColorUsingGenaiTools: "ADJUSTED_COLOR_USING_GENAI_TOOLS"
        case .adjustedColorUsingNonGenaiTools: "ADJUSTED_COLOR_USING_NON_GENAI_TOOLS"
        case .adjustedColorUsingToolsPossiblyPoweredByGenai: "ADJUSTED_COLOR_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI"
        case .changedOrientation: "CHANGED_ORIENTATION"
        case .croppedUsingGenaiTools: "CROPPED_USING_GENAI_TOOLS"
        case .croppedUsingNonGenaiTools: "CROPPED_USING_NON_GENAI_TOOLS"
        case .croppedUsingToolsPossiblyPoweredByGenai: "CROPPED_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI"
        case .deletedContentUsingGenaiTools: "DELETED_CONTENT_USING_GENAI_TOOLS"
        case .deletedContentUsingNonGenaiTools: "DELETED_CONTENT_USING_NON_GENAI_TOOLS"
        case .deletedContentUsingToolsPossiblyPoweredByGenai: "DELETED_CONTENT_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI"
        case .editedUsingGenaiTools: "EDITED_USING_GENAI_TOOLS"
        case .editedUsingNonGenaiTools: "EDITED_USING_NON_GENAI_TOOLS"
        case .editedUsingToolsPossiblyPoweredByGenai: "EDITED_USING_TOOLS_POSSIBLY_POWERED_BY_GENAI"
        case .editedMetadata: "EDITED_METADATA"
        case .enhancedWithoutChangingContent: "ENHANCED_WITHOUT_CHANGING_CONTENT"
        case .stylizedUsingGenaiFilters: "STYLIZED_USING_GENAI_FILTERS"
        case .stylizedUsingNonGenaiFilters: "STYLIZED_USING_NON_GENAI_FILTERS"
        case .stylizedUsingFiltersPossiblyPoweredByGenai: "STYLIZED_USING_FILTERS_POSSIBLY_POWERED_BY_GENAI"
        case .removedSensitiveMetadata: "REMOVED_SENSITIVE_METADATA"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest.CreationTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATION_TYPE_UNSPECIFIED": .creationTypeUnspecified
            case "MEDIA_OF_UNKNOWN_PROVENANCE": .mediaOfUnknownProvenance
            case "BLANK_FILE": .blankFile
            case "REAL_LIFE_CAPTURE": .realLifeCapture
            case "REAL_LIFE_CAPTURE_WITH_IN_LINE_NON_GENAI_ENHANCEMENTS": .realLifeCaptureWithInLineNonGenaiEnhancements
            case "REAL_LIFE_STITCHED_CAPTURE": .realLifeStitchedCapture
            case "PARTLY_GENAI_CREATION": .partlyGenaiCreation
            case "FULLY_GENAI_CREATION": .fullyGenaiCreation
            case "NON_GENAI_DIGITAL_CREATION": .nonGenaiDigitalCreation
            case "COMPOSITION_WHICH_MAY_CONTAIN_GENAI_CONTENT": .compositionWhichMayContainGenaiContent
            case "DIGITAL_ART_WHICH_MAY_CONTAIN_GENAI_CONTENT": .digitalArtWhichMayContainGenaiContent
            case "SCREEN_CAPTURE_WHICH_MAY_CONTAIN_GENAI_CONTENT": .screenCaptureWhichMayContainGenaiContent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creationTypeUnspecified: "CREATION_TYPE_UNSPECIFIED"
        case .mediaOfUnknownProvenance: "MEDIA_OF_UNKNOWN_PROVENANCE"
        case .blankFile: "BLANK_FILE"
        case .realLifeCapture: "REAL_LIFE_CAPTURE"
        case .realLifeCaptureWithInLineNonGenaiEnhancements: "REAL_LIFE_CAPTURE_WITH_IN_LINE_NON_GENAI_ENHANCEMENTS"
        case .realLifeStitchedCapture: "REAL_LIFE_STITCHED_CAPTURE"
        case .partlyGenaiCreation: "PARTLY_GENAI_CREATION"
        case .fullyGenaiCreation: "FULLY_GENAI_CREATION"
        case .nonGenaiDigitalCreation: "NON_GENAI_DIGITAL_CREATION"
        case .compositionWhichMayContainGenaiContent: "COMPOSITION_WHICH_MAY_CONTAIN_GENAI_CONTENT"
        case .digitalArtWhichMayContainGenaiContent: "DIGITAL_ART_WHICH_MAY_CONTAIN_GENAI_CONTENT"
        case .screenCaptureWhichMayContainGenaiContent: "SCREEN_CAPTURE_WHICH_MAY_CONTAIN_GENAI_CONTENT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest {
    public enum Actions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case actionUnspecified
        case adjustedColorUsingGenaiTools
        case adjustedColorUsingNonGenaiTools
        case adjustedColorUsingToolsPossiblyPoweredByGenai
        case changedOrientation
        case croppedUsingGenaiTools
        case croppedUsingNonGenaiTools
        case croppedUsingToolsPossiblyPoweredByGenai
        case deletedContentUsingGenaiTools
        case deletedContentUsingNonGenaiTools
        case deletedContentUsingToolsPossiblyPoweredByGenai
        case editedUsingGenaiTools
        case editedUsingNonGenaiTools
        case editedUsingToolsPossiblyPoweredByGenai
        case editedMetadata
        case enhancedWithoutChangingContent
        case stylizedUsingGenaiFilters
        case stylizedUsingNonGenaiFilters
        case stylizedUsingFiltersPossiblyPoweredByGenai
        case removedSensitiveMetadata
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponseC2paResultManifest {
    public enum CreationTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creationTypeUnspecified
        case mediaOfUnknownProvenance
        case blankFile
        case realLifeCapture
        case realLifeCaptureWithInLineNonGenaiEnhancements
        case realLifeStitchedCapture
        case partlyGenaiCreation
        case fullyGenaiCreation
        case nonGenaiDigitalCreation
        case compositionWhichMayContainGenaiContent
        case digitalArtWhichMayContainGenaiContent
        case screenCaptureWhichMayContainGenaiContent
        case other(String)
    }
}
