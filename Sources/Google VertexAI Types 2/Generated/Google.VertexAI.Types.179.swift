import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImageConfig: Hashable, Sendable, JSON.Coded {
        @Named("aspectRatio")
        public var aspectRatio: String?
        public var background: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Background?
        @Named("imageOutputOptions")
        public var imageOutputOptions: Google.VertexAI.GoogleCloudAiplatformV1ImageConfigImageOutputOptions?
        @Named("imageSize")
        public var imageSize: String?
        @Named("personGeneration")
        public var personGeneration: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.PersonGeneration?
        @Named("prominentPeople")
        public var prominentPeople: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.ProminentPeople?
        public var task: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Task?

        public init(
            aspectRatio: String? = nil,
            background: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Background? = nil,
            imageOutputOptions: Google.VertexAI.GoogleCloudAiplatformV1ImageConfigImageOutputOptions? = nil,
            imageSize: String? = nil,
            personGeneration: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.PersonGeneration? = nil,
            prominentPeople: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.ProminentPeople? = nil,
            task: Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Task? = nil
        ) {
            self.aspectRatio = aspectRatio
            self.background = background
            self.imageOutputOptions = imageOutputOptions
            self.imageSize = imageSize
            self.personGeneration = personGeneration
            self.prominentPeople = prominentPeople
            self.task = task
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BACKGROUND_UNSPECIFIED": .backgroundUnspecified
            case "AUTO": .auto
            case "TRANSPARENT": .transparent
            case "OPAQUE": .opaque
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .backgroundUnspecified: "BACKGROUND_UNSPECIFIED"
        case .auto: "AUTO"
        case .transparent: "TRANSPARENT"
        case .opaque: "OPAQUE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.PersonGeneration {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERSON_GENERATION_UNSPECIFIED": .personGenerationUnspecified
            case "ALLOW_ALL": .allowAll
            case "ALLOW_ADULT": .allowAdult
            case "ALLOW_NONE": .allowNone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .personGenerationUnspecified: "PERSON_GENERATION_UNSPECIFIED"
        case .allowAll: "ALLOW_ALL"
        case .allowAdult: "ALLOW_ADULT"
        case .allowNone: "ALLOW_NONE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.ProminentPeople {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROMINENT_PEOPLE_UNSPECIFIED": .prominentPeopleUnspecified
            case "ALLOW_PROMINENT_PEOPLE": .allowProminentPeople
            case "BLOCK_PROMINENT_PEOPLE": .blockProminentPeople
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prominentPeopleUnspecified: "PROMINENT_PEOPLE_UNSPECIFIED"
        case .allowProminentPeople: "ALLOW_PROMINENT_PEOPLE"
        case .blockProminentPeople: "BLOCK_PROMINENT_PEOPLE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig.Task {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TASK_UNSPECIFIED": .taskUnspecified
            case "UPSCALE": .upscale
            case "SVG_LAYERING": .svgLayering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taskUnspecified: "TASK_UNSPECIFIED"
        case .upscale: "UPSCALE"
        case .svgLayering: "SVG_LAYERING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case backgroundUnspecified
        case auto
        case transparent
        case opaque
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig {
    public enum PersonGeneration: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case personGenerationUnspecified
        case allowAll
        case allowAdult
        case allowNone
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig {
    public enum ProminentPeople: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prominentPeopleUnspecified
        case allowProminentPeople
        case blockProminentPeople
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageConfig {
    public enum Task: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taskUnspecified
        case upscale
        case svgLayering
        case other(String)
    }
}
