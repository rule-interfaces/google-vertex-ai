public import Google_VertexAI

extension Google.VertexAI.API {
    public enum Laws {}
}

extension Google.VertexAI.API.Laws {
    public static func reads(_ call: Google.VertexAI.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.VertexAI.API.router)
    }
}
