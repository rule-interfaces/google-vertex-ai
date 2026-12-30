#if Generator
    import Google_Discovery_Command
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

extension Entry {
    #if Generator
        static func main() async throws(Google.Discovery.Command.Failure) {
            try await Google.Discovery.Command.generate(arguments: CommandLine.arguments)
            await OpenAPI.Generator.Command.main()
        }
    #else
        static func main() {
            print("Run with --traits Generator.")
        }
    #endif
}
