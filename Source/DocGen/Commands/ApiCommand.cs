using System;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using DocGen.Services;

namespace DocGen.Commands
{
    public static class ApiCommand
    {
        public static async Task<int> ExecuteAsync(string[] args)
        {
            if (args.Contains("--help") || args.Contains("-h"))
            {
                ShowHelp();
                return 0;
            }

            var terminalPath = GetArgValue(args, "--terminal");
            var whitelistPath = GetArgValue(args, "--whitelist");
            var outputPath = GetArgValue(args, "--output");
            var forceRegeneration = args.Contains("--force");
            var onlyPages = GetArgValue(args, "--only")?.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);
            var assemblies = GetArgValue(args, "--assembly")?.Split(new[] { ',' }, StringSplitOptions.RemoveEmptyEntries);

            // Auto-detect terminal file if not specified
            if (string.IsNullOrEmpty(terminalPath)) terminalPath = FileHelpers.FindDefaultFile("terminal.dat");

            // Auto-detect whitelist file if not specified
            if (string.IsNullOrEmpty(whitelistPath)) whitelistPath = FileHelpers.FindDefaultFile("pbwhitelist.dat");

            if (string.IsNullOrEmpty(outputPath))
            {
                Console.Error.WriteLine("✗ Missing required argument: --output");
                ShowHelp();
                return 1;
            }

            if (!File.Exists(terminalPath))
            {
                Console.Error.WriteLine($"✗ Terminal cache file not found: {terminalPath}");
                Console.Error.WriteLine("  Specify with --terminal or place terminal.dat in the current directory");
                return 1;
            }

            if (!File.Exists(whitelistPath))
            {
                Console.Error.WriteLine($"✗ Whitelist file not found: {whitelistPath}");
                Console.Error.WriteLine("  Specify with --whitelist or place pbwhitelist.dat in the current directory");
                return 1;
            }

            Console.WriteLine("Generating API documentation...");
            Console.WriteLine($"  Terminal: {terminalPath}");
            Console.WriteLine($"  Whitelist: {whitelistPath}");
            Console.WriteLine($"  Output: {outputPath}");

            try
            {
                var generated = await ProgrammableBlockApi.Update(terminalPath, whitelistPath, outputPath, forceRegeneration, onlyPages, assemblies);
                if (generated)
                    Console.WriteLine("✓ API documentation generated successfully");
                return 0;
            }
            catch (Exception ex)
            {
                Console.Error.WriteLine($"✗ Error: {ex.Message}");
                return 1;
            }
        }

        static void ShowHelp()
        {
            Console.WriteLine("Generate API documentation from whitelist");
            Console.WriteLine();
            Console.WriteLine("Usage: docgen api --output <directory> [--terminal <file>] [--whitelist <file>] [--force] [--only <page>[,<page>...]] [--assembly <dll>[,<dll>...]]");
            Console.WriteLine();
            Console.WriteLine("Options:");
            Console.WriteLine("  --output     Output directory for API documentation (required)");
            Console.WriteLine("  --terminal   Path to terminal.dat cache file (default: current dir, fallback: exe dir)");
            Console.WriteLine("  --whitelist  Path to pbwhitelist.dat file (default: current dir, fallback: exe dir)");
            Console.WriteLine("  --force      Force regeneration, ignoring dependency checks");
            Console.WriteLine("  --only       Write only these pages, named without .md (always regenerates, leaves the manifest alone)");
            Console.WriteLine("  --assembly   Also load these DLLs, with the XML docs beside them; the whitelist decides what of them is documented");
        }

        static string GetArgValue(string[] args, string flag)
        {
            var index = Array.IndexOf(args, flag);
            return index >= 0 && index < args.Length - 1 ? args[index + 1] : null;
        }
    }
}