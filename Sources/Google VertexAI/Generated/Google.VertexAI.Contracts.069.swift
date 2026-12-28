public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_6
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_4648
public import JSON

extension Google.VertexAI.Path {
    public struct Endpoint: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let endpointId: String
    }
}

extension Google.VertexAI.Path {
    public func endpoint(_ endpointId: String) -> Google.VertexAI.Path.Endpoint { .init(contract: contract, endpointId: endpointId) }
}

extension Google.VertexAI.Path.Endpoint {
    public func computeTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        instances: [JSON]? = nil,
        model: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse {
        try await self.contract.endpoints.computeTokens(endpointId: self.endpointId, GoogleVertexAIContracts6.Endpoints.Request.ComputeTokens(contents: contents, instances: instances, model: model))
    }

    public func countTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse {
        try await self.contract.endpoints.countTokens(
            endpointId: self.endpointId,
            Self.countTokensRequest(contents: contents, generationConfig: generationConfig, instances: instances, model: model, systemInstruction: systemInstruction, tools: tools)
        )
    }

    @inline(never)
    private static func countTokensRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts6.Endpoints.Request.CountTokens {
        GoogleVertexAIContracts6.Endpoints.Request.CountTokens(
            contents: contents,
            generationConfig: generationConfig,
            instances: instances,
            model: model,
            systemInstruction: systemInstruction,
            tools: tools
        )
    }

    public func fetchPredictOperation(operationName: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.endpoints.fetchPredictOperation(endpointId: self.endpointId, GoogleVertexAIContracts6.Endpoints.Request.FetchPredictOperation(operationName: operationName))
    }

    public func generateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse {
        try await self.contract.endpoints.generateContent(
            endpointId: self.endpointId,
            Self.generateContentRequest(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    @inline(never)
    private static func generateContentRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts6.Endpoints.Request.GenerateContent {
        GoogleVertexAIContracts6.Endpoints.Request.GenerateContent(
            contents: contents,
            cachedContent: cachedContent,
            continuationToken: continuationToken,
            generationConfig: generationConfig,
            labels: labels,
            modelArmorConfig: modelArmorConfig,
            outputConfig: outputConfig,
            safetySettings: safetySettings,
            systemInstruction: systemInstruction,
            toolConfig: toolConfig,
            tools: tools
        )
    }

    public func predict(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse {
        try await self.contract.endpoints.predict(endpointId: self.endpointId, GoogleVertexAIContracts6.Endpoints.Request.Predict(instances: instances, labels: labels, parameters: parameters))
    }

    public func predictLongRunning(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.endpoints.predictLongRunning(
            endpointId: self.endpointId,
            GoogleVertexAIContracts6.Endpoints.Request.PredictLongRunning(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func streamGenerateContent(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> HTTP.Stream<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure> {
        try await self.contract.endpoints.streamGenerateContent(
            endpointId: self.endpointId,
            Self.streamGenerateContentRequest(
                contents: contents,
                cachedContent: cachedContent,
                continuationToken: continuationToken,
                generationConfig: generationConfig,
                labels: labels,
                modelArmorConfig: modelArmorConfig,
                outputConfig: outputConfig,
                safetySettings: safetySettings,
                systemInstruction: systemInstruction,
                toolConfig: toolConfig,
                tools: tools
            )
        )
    }

    @inline(never)
    private static func streamGenerateContentRequest(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
        cachedContent: String? = nil,
        continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        labels: [String: String]? = nil,
        modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
        outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
        safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) -> GoogleVertexAIContracts6.Endpoints.Request.StreamGenerateContent {
        GoogleVertexAIContracts6.Endpoints.Request.StreamGenerateContent(
            contents: contents,
            cachedContent: cachedContent,
            continuationToken: continuationToken,
            generationConfig: generationConfig,
            labels: labels,
            modelArmorConfig: modelArmorConfig,
            outputConfig: outputConfig,
            safetySettings: safetySettings,
            systemInstruction: systemInstruction,
            toolConfig: toolConfig,
            tools: tools
        )
    }
}
