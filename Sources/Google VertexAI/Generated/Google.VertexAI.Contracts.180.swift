public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.RagCorpus.RagFile {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let ragCorporaId: String
        package let ragFileId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.RagCorpus.RagFile {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.RagCorpus.RagFile.Operation {
        .init(contract: contract, ragCorporaId: ragCorporaId, ragFileId: ragFileId, operationId: operationId)
    }
}

extension Google.VertexAI.Path.RagCorpus.RagFile.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.ragCorpora.ragFiles.operations.cancel(ragCorporaId: self.ragCorporaId, ragFileId: self.ragFileId, operationId: self.operationId)
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.ragCorpora.ragFiles.operations.get(
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.ragCorpora.ragFiles.operations.delete(ragCorporaId: self.ragCorporaId, ragFileId: self.ragFileId, operationId: self.operationId)
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.ragCorpora.ragFiles.operations.wait(
            ragCorporaId: self.ragCorporaId,
            ragFileId: self.ragFileId,
            operationId: self.operationId,
            GoogleVertexAIContracts7.RagCorpora.RagFiles.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
