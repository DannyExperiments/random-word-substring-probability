# Lean certificate

`WordCover.recover_covers` is checked using Lean 4.30.0 and its standard library.

Lean proves that prefixing an encoded block introduces exactly one occurrence of the delimiter 11 and shifts every old occurrence by the block length, for arbitrary payloads and continuations. For any edge list and assignment list, if covered edges have d+1 nonmatching completions and uncovered edges have d, the aggregate nonmatching count modulo d recovers the number of covers whenever that number is less than d. The interpretation as a probability, the complexity reduction and approximation algorithm are in the paper.

[Source](WordCover.lean) · [Verification workflow](../.github/workflows/lean.yml)

To replay from the repository root with Lean 4.30.0 installed, run

```sh
lean -DwarningAsError=true formalization/WordCover.lean
```

The source requests an axiom report. The GitHub Actions workflow downloads the pinned compiler, verifies its SHA-256 and checks the source with warnings treated as errors.
