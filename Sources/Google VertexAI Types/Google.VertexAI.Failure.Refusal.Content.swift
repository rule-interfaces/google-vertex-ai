import JSON
import JSON_Macros

extension Google.VertexAI.Failure.Refusal {
    @Coded
    struct Content: JSON.Coded {
        var error: Google.VertexAI.Failure.Explanation
    }
}
