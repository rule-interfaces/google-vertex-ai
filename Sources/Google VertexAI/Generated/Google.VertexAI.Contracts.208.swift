public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Schedule {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let scheduleId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Schedule {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Schedule.Operation { .init(contract: contract, scheduleId: scheduleId, operationId: operationId) }
}

extension Google.VertexAI.Path.Schedule.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) { try await self.contract.schedules.operations.cancel(scheduleId: self.scheduleId, operationId: self.operationId) }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.schedules.operations.get(scheduleId: self.scheduleId, operationId: self.operationId, GoogleVertexAIContracts8.Schedules.Operations.Request.GetQuery(fields: fields))
    }

    public func delete() async throws(Google.VertexAI.Failure) { try await self.contract.schedules.operations.delete(scheduleId: self.scheduleId, operationId: self.operationId) }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.schedules.operations.wait(
            scheduleId: self.scheduleId,
            operationId: self.operationId,
            GoogleVertexAIContracts8.Schedules.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
