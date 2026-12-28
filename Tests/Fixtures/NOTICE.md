# Notice

`discovery.json` in this folder is a copy of `discoveries/aiplatform.v1.json` in
https://github.com/googleapis/discovery-artifact-manager at commit
`74974bffca749de796f2156a42beba36873053a6` (committed 23 December 2026,
revision 20261216), fetched on 27 December 2026. It is licensed under the
Apache License 2.0, the text of which is in `LICENSE`, unchanged from that
commit.

The file was not changed: it is byte-identical to the vendor's file at that
commit. The vendor repository has no NOTICE file, so none is copied here.

`openapi.json` in this folder is made from `discovery.json` by
[rule-codes/google-discovery](https://github.com/rule-codes/google-discovery).
`profile.json` states what that description does not tell, in its
`corrections`, each with its source:

- The four `streamGenerateContent` methods send `alt=sse`, so their reply
  arrives as server-sent events, one `GenerateContentResponse` each. The method
  is declared as a server stream in
  `google/cloud/aiplatform/v1/prediction_service.proto` of
  https://github.com/googleapis/googleapis (commit `53f74ec`), and Google
  documents `alt=sse` for it. No word marks the end: the stream ends where
  Google closes it.
- The two `serverStreamingPredict` methods, `streamingReadFeatureValues` and
  `readBlobData` are server streams in the same proto files. Over HTTP Google
  answers such a method with a list of the messages, so their reply is a list.
- `evaluateDataset`, `evaluateInstances` and `generateInstanceRubrics` are also
  declared without a project, as `/v1:` and the verb. `x-place` puts each below
  the root `/v1`, so that it is generated; its address is unchanged.
