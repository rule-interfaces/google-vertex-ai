import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItem: Hashable, Sendable, JSON.Coded {
        public var places: [Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItemGoogleMapsResultPlaces]?
        @Named("widgetContextToken")
        public var widgetContextToken: String?

        public init(places: [Google.VertexAI.GenaiVertexV1GoogleMapsResultStepGoogleMapsResultItemGoogleMapsResultPlaces]? = nil, widgetContextToken: String? = nil) {
            self.places = places
            self.widgetContextToken = widgetContextToken
        }
    }
}
