public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path {
    public struct Dataset: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let datasetId: String
    }
}

extension Google.VertexAI.Path {
    public func dataset(_ datasetId: String) -> Google.VertexAI.Path.Dataset { .init(contract: contract, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Dataset {
    public func get(
        readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.datasets.get(datasetId: self.datasetId, GoogleVertexAIContracts6.Datasets.Request.GetQuery(readMask: readMask, fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dataItemCount: Coder::Coder.Text<Int64>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        metadata: JSON? = nil,
        metadataArtifact: String? = nil,
        metadataSchemaUri: String? = nil,
        modelReference: String? = nil,
        name: String? = nil,
        satisfiesPzi: Bool? = nil,
        satisfiesPzs: Bool? = nil,
        savedQueries: [Google.VertexAI.GoogleCloudAiplatformV1SavedQuery]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.datasets.update(
            datasetId: self.datasetId,
            GoogleVertexAIContracts6.Datasets.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts6.Datasets.Request.Update(
                createTime: createTime,
                dataItemCount: dataItemCount,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                metadata: metadata,
                metadataArtifact: metadataArtifact,
                metadataSchemaUri: metadataSchemaUri,
                modelReference: modelReference,
                name: name,
                satisfiesPzi: satisfiesPzi,
                satisfiesPzs: satisfiesPzs,
                savedQueries: savedQueries,
                updateTime: updateTime
            )
        )
    }

    public func delete(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.datasets.delete(datasetId: self.datasetId, GoogleVertexAIContracts6.Datasets.Request.DeleteQuery(fields: fields))
    }
}
