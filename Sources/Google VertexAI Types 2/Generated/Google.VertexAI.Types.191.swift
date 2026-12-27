import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RetrievalConfig: Hashable, Sendable, JSON.Coded {
        @Named("languageCode")
        public var languageCode: String?
        @Named("latLng")
        public var latLng: Google.VertexAI.GoogleTypeLatLng?

        public init(languageCode: String? = nil, latLng: Google.VertexAI.GoogleTypeLatLng? = nil) {
            self.languageCode = languageCode
            self.latLng = latLng
        }
    }
}
