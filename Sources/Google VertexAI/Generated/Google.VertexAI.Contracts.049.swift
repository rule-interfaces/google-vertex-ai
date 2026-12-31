public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.CustomJob {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let customJobId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.CustomJob {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.CustomJob.Operation { .init(contract: contract, customJobId: customJobId, operationId: operationId) }
}

extension Google.VertexAI.Path.CustomJob.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.customJobs.operations.cancel(customJobId: self.customJobId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.customJobs.operations.get(customJobId: self.customJobId, operationId: self.operationId, GoogleVertexAIContracts6.CustomJobs.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.customJobs.operations.delete(customJobId: self.customJobId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.customJobs.operations.wait(
            customJobId: self.customJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts6.CustomJobs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
