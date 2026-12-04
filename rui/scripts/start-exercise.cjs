const fs = require("node:fs");
const path = require("node:path");
const { spawnSync } = require("node:child_process");
const ts = require("typescript");

const projectRoot = process.cwd();
const exerciseFolder = process.argv[2];

const fail = (message) => {
  console.error(message);
  process.exit(1);
};

if (Number(process.versions.node.split(".")[0]) < 22) {
  fail(`Node.js 22 or later is required; found ${process.version}.`);
}

if (!exerciseFolder) {
  fail("Usage: npm start -- <exercise-folder> (for example: day01/part01)");
}

const absoluteExerciseFolder = path.resolve(projectRoot, exerciseFolder);
const relativeExerciseFolder = path.relative(projectRoot, absoluteExerciseFolder);
if (
  !relativeExerciseFolder ||
  relativeExerciseFolder === ".." ||
  relativeExerciseFolder.startsWith(`..${path.sep}`) ||
  path.isAbsolute(relativeExerciseFolder)
) {
  fail("The exercise folder must be inside the project directory.");
}

const entryPoint = path.join(absoluteExerciseFolder, "main.ts");
if (!fs.existsSync(entryPoint)) {
  fail(`No main.ts found in exercise folder: ${exerciseFolder}`);
}

const configPath = ts.findConfigFile(projectRoot, ts.sys.fileExists, "tsconfig.json");
if (!configPath) {
  fail("Could not find tsconfig.json in the project directory.");
}

const configFile = ts.readConfigFile(configPath, ts.sys.readFile);
if (configFile.error) {
  fail(ts.flattenDiagnosticMessageText(configFile.error.messageText, "\n"));
}

const config = ts.parseJsonConfigFileContent(
  configFile.config,
  ts.sys,
  path.dirname(configPath),
  undefined,
  configPath,
);
if (config.errors.length > 0) {
  console.error(
    ts.formatDiagnosticsWithColorAndContext(config.errors, {
      getCurrentDirectory: ts.sys.getCurrentDirectory,
      getCanonicalFileName: (fileName) => fileName,
      getNewLine: () => ts.sys.newLine,
    }),
  );
  process.exit(1);
}

const program = ts.createProgram([entryPoint], config.options);
const diagnostics = ts.getPreEmitDiagnostics(program);
if (diagnostics.length > 0) {
  console.error(
    ts.formatDiagnosticsWithColorAndContext(diagnostics, {
      getCurrentDirectory: ts.sys.getCurrentDirectory,
      getCanonicalFileName: (fileName) => fileName,
      getNewLine: () => ts.sys.newLine,
    }),
  );
  process.exit(1);
}

const emitResult = program.emit();
if (emitResult.emitSkipped || emitResult.diagnostics.length > 0) {
  console.error(
    ts.formatDiagnosticsWithColorAndContext(emitResult.diagnostics, {
      getCurrentDirectory: ts.sys.getCurrentDirectory,
      getCanonicalFileName: (fileName) => fileName,
      getNewLine: () => ts.sys.newLine,
    }),
  );
  process.exit(1);
}

const outputPath = path.join(config.options.outDir, relativeExerciseFolder, "main.js");
const runResult = spawnSync(process.execPath, [outputPath], {
  cwd: projectRoot,
  stdio: "inherit",
});

if (runResult.error) {
  fail(`Could not run exercise: ${runResult.error.message}`);
}

process.exitCode = runResult.status ?? 1;
