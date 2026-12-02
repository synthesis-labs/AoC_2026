const parseNumbers = (text: string): number[] =>
  (text.match(/\S+/g) ?? []).map((token) => {
    const value = Number(token);
    if (!Number.isFinite(value)) {
      throw new Error(`Expected a number in input.txt, got "${token}".`);
    }
    return value;
  });

export { parseNumbers }; 