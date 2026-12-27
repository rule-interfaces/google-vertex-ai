## Left out

- The three methods that Google's description declares without a project (`v1:evaluateDataset`, `v1:evaluateInstances`, `v1:generateInstanceRubrics`): the generator writes no call for an address that is only a version and a verb. The same three under `projects/{project}/locations/{location}` are here.
- The calls that Google offers over gRPC alone, both directions streamed (`StreamDirectPredict`, `StreamDirectRawPredict`, `StreamingPredict`, `StreamingRawPredict`, `FeatureViewDirectWrite`), and the Live API: the description of the REST API does not hold them.
- Parts as they arrive from `streamRawPredict` and `streamQuery`: their replies are the bytes of the model's own answer, given whole.
- A word that marks the end of `streamGenerateContent`: Google states none, so a stream ends where Google closes it, and one that is cut between two parts is not told apart from a whole one.
- A service account's sign-in: the client takes an access token or an API key. [google-identity](https://github.com/rule-interfaces/google-identity) gives a token; a server signs in with the key file of a service account through its product `Google Identity Service`.
- An API key asks Google's models without a project, in Google's express mode, which is a preview. `http` is an `HTTP.Client`:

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

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/aiplatform.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/aiplatform.v1.json) of googleapis/discovery-artifact-manager, revision 20261216, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add. `Tests/Fixtures/NOTICE.md` names what is corrected in it, and from which source.

`swift run --traits Generator "Google VertexAI Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
