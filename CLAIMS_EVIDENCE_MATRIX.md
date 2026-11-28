# Claims and evidence

| Claim | Evidence |
| --- | --- |
| Exact independent-word substring probability is #P-hard on binary fixed-or-fair input | Paper §2. A single exact oracle call and residue arithmetic recover the cover count. |
| Fair-bit integer count is #P-complete under counting reductions | Paper §2. Count joint outcomes having a match. |
| General rational probability in FP with #P oracle | Paper §3. Ticket counts over a common denominator. |
| Relative approximation and exact conditional draws | Paper §4. Application of the ordered Karp–Luby–Madras coverage method. |
| Worked graph and weighted offset checks | Standard-library replay. The illustration shows the path residue on device. |

### Scoped Lean result

Lean proves that prefixing an encoded block introduces exactly one occurrence of the delimiter 11 and shifts every old occurrence by the block length, for arbitrary payloads and continuations. For any edge list and assignment list, if covered edges have d+1 nonmatching completions and uncovered edges have d, the aggregate nonmatching count modulo d recovers the number of covers whenever that number is less than d. The interpretation as a probability, the complexity reduction and approximation algorithm are in the paper. [Declaration and replay](formalization/README.md)
