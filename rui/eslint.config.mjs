import tsParser from "@typescript-eslint/parser";
import functional from "eslint-plugin-functional";

export default [
  { ignores: ["dist/**"] },
  {
    files: ["**/*.ts"],
    languageOptions: {
      parser: tsParser,
      parserOptions: { projectService: true },
    },
    plugins: { functional },
    rules: {
      "no-var": "error",
      "functional/no-let": "error",
      "functional/immutable-data": "error",
      "functional/no-loop-statements": "error",
    },
  },
];
