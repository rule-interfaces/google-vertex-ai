import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpec: Hashable, Sendable, JSON.Coded {
        public var algorithm: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.Algorithm?
        @Named("convexAutomatedStoppingSpec")
        public var convexAutomatedStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpec?
        @Named("decayCurveStoppingSpec")
        public var decayCurveStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpec?
        @Named("measurementSelectionType")
        public var measurementSelectionType: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.MeasurementSelectionType?
        @Named("medianAutomatedStoppingSpec")
        public var medianAutomatedStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpec?
        public var metrics: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec]?
        @Named("observationNoise")
        public var observationNoise: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.ObservationNoise?
        public var parameters: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec]?
        @Named("studyStoppingConfig")
        public var studyStoppingConfig: Google.VertexAI.GoogleCloudAiplatformV1StudySpecStudyStoppingConfig?

        public init(
            algorithm: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.Algorithm? = nil,
            convexAutomatedStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecConvexAutomatedStoppingSpec? = nil,
            decayCurveStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecDecayCurveAutomatedStoppingSpec? = nil,
            measurementSelectionType: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.MeasurementSelectionType? = nil,
            medianAutomatedStoppingSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecMedianAutomatedStoppingSpec? = nil,
            metrics: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecMetricSpec]? = nil,
            observationNoise: Google.VertexAI.GoogleCloudAiplatformV1StudySpec.ObservationNoise? = nil,
            parameters: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec]? = nil,
            studyStoppingConfig: Google.VertexAI.GoogleCloudAiplatformV1StudySpecStudyStoppingConfig? = nil
        ) {
            self.algorithm = algorithm
            self.convexAutomatedStoppingSpec = convexAutomatedStoppingSpec
            self.decayCurveStoppingSpec = decayCurveStoppingSpec
            self.measurementSelectionType = measurementSelectionType
            self.medianAutomatedStoppingSpec = medianAutomatedStoppingSpec
            self.metrics = metrics
            self.observationNoise = observationNoise
            self.parameters = parameters
            self.studyStoppingConfig = studyStoppingConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALGORITHM_UNSPECIFIED": .algorithmUnspecified
            case "GRID_SEARCH": .gridSearch
            case "RANDOM_SEARCH": .randomSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .algorithmUnspecified: "ALGORITHM_UNSPECIFIED"
        case .gridSearch: "GRID_SEARCH"
        case .randomSearch: "RANDOM_SEARCH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec.MeasurementSelectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEASUREMENT_SELECTION_TYPE_UNSPECIFIED": .measurementSelectionTypeUnspecified
            case "LAST_MEASUREMENT": .lastMeasurement
            case "BEST_MEASUREMENT": .bestMeasurement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .measurementSelectionTypeUnspecified: "MEASUREMENT_SELECTION_TYPE_UNSPECIFIED"
        case .lastMeasurement: "LAST_MEASUREMENT"
        case .bestMeasurement: "BEST_MEASUREMENT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec.ObservationNoise {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OBSERVATION_NOISE_UNSPECIFIED": .observationNoiseUnspecified
            case "LOW": .low
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .observationNoiseUnspecified: "OBSERVATION_NOISE_UNSPECIFIED"
        case .low: "LOW"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case algorithmUnspecified
        case gridSearch
        case randomSearch
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec {
    public enum MeasurementSelectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case measurementSelectionTypeUnspecified
        case lastMeasurement
        case bestMeasurement
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpec {
    public enum ObservationNoise: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case observationNoiseUnspecified
        case low
        case high
        case other(String)
    }
}
