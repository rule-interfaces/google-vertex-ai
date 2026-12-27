import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1InputDataConfig: Hashable, Sendable, JSON.Coded {
        @Named("annotationSchemaUri")
        public var annotationSchemaUri: String?
        @Named("annotationsFilter")
        public var annotationsFilter: String?
        @Named("bigqueryDestination")
        public var bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        @Named("datasetId")
        public var datasetId: String?
        @Named("filterSplit")
        public var filterSplit: Google.VertexAI.GoogleCloudAiplatformV1FilterSplit?
        @Named("fractionSplit")
        public var fractionSplit: Google.VertexAI.GoogleCloudAiplatformV1FractionSplit?
        @Named("gcsDestination")
        public var gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("persistMlUseAssignment")
        public var persistMlUseAssignment: Bool?
        @Named("predefinedSplit")
        public var predefinedSplit: Google.VertexAI.GoogleCloudAiplatformV1PredefinedSplit?
        @Named("savedQueryId")
        public var savedQueryId: String?
        @Named("stratifiedSplit")
        public var stratifiedSplit: Google.VertexAI.GoogleCloudAiplatformV1StratifiedSplit?
        @Named("timestampSplit")
        public var timestampSplit: Google.VertexAI.GoogleCloudAiplatformV1TimestampSplit?

        public init(
            annotationSchemaUri: String? = nil,
            annotationsFilter: String? = nil,
            bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            datasetId: String? = nil,
            filterSplit: Google.VertexAI.GoogleCloudAiplatformV1FilterSplit? = nil,
            fractionSplit: Google.VertexAI.GoogleCloudAiplatformV1FractionSplit? = nil,
            gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            persistMlUseAssignment: Bool? = nil,
            predefinedSplit: Google.VertexAI.GoogleCloudAiplatformV1PredefinedSplit? = nil,
            savedQueryId: String? = nil,
            stratifiedSplit: Google.VertexAI.GoogleCloudAiplatformV1StratifiedSplit? = nil,
            timestampSplit: Google.VertexAI.GoogleCloudAiplatformV1TimestampSplit? = nil
        ) {
            self.annotationSchemaUri = annotationSchemaUri
            self.annotationsFilter = annotationsFilter
            self.bigqueryDestination = bigqueryDestination
            self.datasetId = datasetId
            self.filterSplit = filterSplit
            self.fractionSplit = fractionSplit
            self.gcsDestination = gcsDestination
            self.persistMlUseAssignment = persistMlUseAssignment
            self.predefinedSplit = predefinedSplit
            self.savedQueryId = savedQueryId
            self.stratifiedSplit = stratifiedSplit
            self.timestampSplit = timestampSplit
        }
    }
}
