import { readFileSync } from "node:fs";
import { parseNumbers } from "../common/main.ts";

const input = readFileSync("day01/part01/input.txt", "utf8");
const orderByDescending = (numbers: number[]): number[] => [...numbers].sort((a, b) => b - a);
const numbers = orderByDescending(parseNumbers(input));
const groups = Map.groupBy(numbers, (id) => id);

const counts = [...groups].map(([id, group]) => ({ id, count: group.length }));
const top3 = counts.toSorted((a, b) => b.count - a.count).slice(0, 3);

const productSumValues = top3.reduce((acc, entry) => acc * entry.id, 1);

console.log(productSumValues);
