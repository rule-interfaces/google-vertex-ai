An API key asks Google's models without a project, in Google's express mode, which is a preview. `http` is an `HTTP.Client`:

```swift
let client = Google.VertexAI.client(key: try Google.VertexAI.Key(key), over: http)
let gemini = Google.VertexAI.Path(Google.VertexAI.API(over: client)).publisher("google").model("gemini-2.5-flash")
for try await part in try await gemini.streamGenerateContent(contents: [.init(parts: [.init(text: "Hello")], role: "user")]) {
    print(part.candidates?.first?.content?.parts?.first?.text ?? "")
}
```

With a project, sign with an access token and send the calls to the address of the location:

```swift
let client = try Google.VertexAI.client(access: token, origin: Google.VertexAI.origin(location: "europe-west4")!, over: http)
let models = Google.VertexAI.Path(Google.VertexAI.API(over: client)).project("my-project").location("europe-west4").publisher("google")
```

`swift run --traits Generator "Google VertexAI Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.
