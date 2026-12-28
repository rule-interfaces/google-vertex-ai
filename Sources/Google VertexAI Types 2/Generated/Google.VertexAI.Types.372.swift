import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1DocumentContentDocumentStaticMediaProcessing: Hashable, Sendable, JSON.Coded {
        @Named("pageOptions")
        public var pageOptions: Google.VertexAI.GenaiVertexV1DocumentContentPageProcessingOptions?
        @Named("spreadsheetOptions")
        public var spreadsheetOptions: Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions?

        public init(
            pageOptions: Google.VertexAI.GenaiVertexV1DocumentContentPageProcessingOptions? = nil,
            spreadsheetOptions: Google.VertexAI.GenaiVertexV1DocumentContentSpreadsheetProcessingOptions? = nil
        ) {
            self.pageOptions = pageOptions
            self.spreadsheetOptions = spreadsheetOptions
        }
    }
}
