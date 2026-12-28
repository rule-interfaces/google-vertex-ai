public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_7
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
public import HTTP_Router_Stream
public import IETF_RFC_4648
public import JSON

extension Google.VertexAI.Path.Publisher {
    public struct Model: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let publisherId: String
        package let modelId: String
    }
}

extension Google.VertexAI.Path.Publisher {
    public func model(_ modelId: String) -> Google.VertexAI.Path.Publisher.Model { .init(contract: contract, publisherId: publisherId, modelId: modelId) }
}

extension Google.VertexAI.Path.Publisher.Model {
    public func computeTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        instances: [JSON]? = nil,
        model: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse {
        try await self.contract.publishers.models.computeTokens(
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokens(contents: contents, instances: instances, model: model)
        )
    }

    public func countTokens(
        contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
        generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
        instances: [JSON]? = nil,
        model: String? = nil,
        systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
        tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse {
        try await self.contract.publishers.models.countTokens(
            publisherId: self.publisherId,
            modelId: self.modelId,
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
    ) -> GoogleVertexAIContracts7.Publishers.Models.Request.CountTokens {
        GoogleVertexAIContracts7.Publishers.Models.Request.CountTokens(
            contents: contents,
            generationConfig: generationConfig,
            instances: instances,
            model: model,
            systemInstruction: systemInstruction,
            tools: tools
        )
    }

    public func fetchPredictOperation(operationName: String) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.publishers.models.fetchPredictOperation(
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperation(operationName: operationName)
        )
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
        try await self.contract.publishers.models.generateContent(
            publisherId: self.publisherId,
            modelId: self.modelId,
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
    ) -> GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContent {
        GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContent(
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

    public func get(
        huggingFaceToken: String? = nil,
        isHuggingFaceModel: Bool? = nil,
        languageCode: String? = nil,
        view: GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.View? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PublisherModel {
        try await self.contract.publishers.models.get(
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery(huggingFaceToken: huggingFaceToken, isHuggingFaceModel: isHuggingFaceModel, languageCode: languageCode, view: view)
        )
    }

    public func predict(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse {
        try await self.contract.publishers.models.predict(
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts7.Publishers.Models.Request.Predict(instances: instances, labels: labels, parameters: parameters)
        )
    }

    public func predictLongRunning(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.publishers.models.predictLongRunning(
            publisherId: self.publisherId,
            modelId: self.modelId,
            GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunning(instances: instances, labels: labels, parameters: parameters)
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
        try await self.contract.publishers.models.streamGenerateContent(
            publisherId: self.publisherId,
            modelId: self.modelId,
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
    ) -> GoogleVertexAIContracts7.Publishers.Models.Request.StreamGenerateContent {
        GoogleVertexAIContracts7.Publishers.Models.Request.StreamGenerateContent(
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
