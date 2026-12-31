public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.TuningJob {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let tuningJobId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.TuningJob {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.TuningJob.Operation { .init(contract: contract, tuningJobId: tuningJobId, operationId: operationId) }
}

extension Google.VertexAI.Path.TuningJob.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.tuningJobs.operations.cancel(tuningJobId: self.tuningJobId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.tuningJobs.operations.get(tuningJobId: self.tuningJobId, operationId: self.operationId, GoogleVertexAIContracts8.TuningJobs.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.tuningJobs.operations.delete(tuningJobId: self.tuningJobId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.tuningJobs.operations.wait(
            tuningJobId: self.tuningJobId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.TuningJobs.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
