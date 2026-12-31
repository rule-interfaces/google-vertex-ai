public import Coder
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339

extension Google.VertexAI.Path {
    public struct ReasoningEngines: Sendable {
        package let contract: GoogleVertexAIContracts.API
    }
}

extension Google.VertexAI.Path {
    public var reasoningEngines: Google.VertexAI.Path.ReasoningEngines { .init(contract: contract) }
}

extension Google.VertexAI.Path.ReasoningEngines {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        parent: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListReasoningEnginesResponse {
        try await self.contract.reasoningEngines.list(
            GoogleVertexAIContracts8.ReasoningEngines.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, parent: parent, fields: fields)
        )
    }

    public func create(
        parent: String? = nil,
        fields: String? = nil,
        contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.create(
            GoogleVertexAIContracts8.ReasoningEngines.Request.CreateQuery(parent: parent, fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.Create(
                contextSpec: contextSpec,
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                spec: spec,
                updateTime: updateTime
            )
        )
    }
}
