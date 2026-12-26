# Review of DerivedDeRhamCohomology (pull request #9143 at a24b44a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 84 changed lines since `689413f`. The change is a supplier addition: §0.27 at the end of Layer 0 (a common p-basis of a downward-directed family of subfields is a p-basis of the intersection; the Frobenius chain `K_j = K^(p^j)(y)` of a p-independent family and its finite-p-rank case), with two theorems appended to `Suggested.lean`. The folder is unchanged since the head the previous review read; the three clauses, the route and the four Checks were recomputed and hold, the four Tau Ceti declarations the section cites exist at the pin with the hypotheses the route uses, and the file elaborates with `sorry` as the only warning. Accepted, with two small corrections and three format notes, none blocking; three of the five concern untouched text and one the rebase. One licence fact is left for the humans.

## C01 — Untouched text: §0.23 is realised by the pinned Tau Ceti, and `Suggested.lean` still restates it with `sorry`

This is for a separate pull request. §0.27 identifies the p-bases of §0.23 with `TauCeti.IsPBasis`, but §0.23 (README lines 296–320) names only its own `DerivedDeRham.IsPBasis` and does not say that the library proves its statements. The pinned Tau Ceti has `TauCeti.IsPBasis`, `TauCeti.isPBasis_iff_fintype` and `TauCeti.exists_isPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), and `TauCeti.IsPBasis.kaehlerBasis` and `TauCeti.finiteDimensional_kaehlerDifferential_iff` (`TauCeti/RingTheory/Kaehler/PBasis.lean`). Even so, `Suggested.lean` lines 64–81 state `pBasis_kaehler_basis` and `kaehler_finiteDimensional_iff` with `sorry`. A later revision would keep the statements of §0.23, add an `*In Tau Ceti:*` line naming these declarations, and drop the `sorry` restatements that the library proves.

## C02 — Four other open pull requests also add a §0.27 to this layer, so the second to merge renumbers its addition and its citations

The pull requests for ResolutionInPositiveCharacteristicPartV, PartVI, PartIII and PartII each add a different §0.27 at the end of Layer 0 (*p-bases of local rings and regularity over a perfect field*; *The p-rank in finite and algebraic extensions*; *p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases*; *p-bases of rings*). None states clause (1) or the chain of clause (2). The description already plans for the collision: this pull request merges after them, and its unit and the eleven citations in ResolutionInPositiveCharacteristicPartVII follow the next free id. One point for that rebase: the route of (3) proves `[L : L^p] = [K : K^p]` for a finite extension `K/L` (README lines 440–442), which is clause (a) of the section ResolutionInPositiveCharacteristicPartVI adds. After the rebase the route would cite that clause, and the needs line would name the section, instead of proving the equality again.

## N01 — The roadmap's own lists do not record §0.27

`## Downstream consumers` (line 5382 onwards) does not name ResolutionInPositiveCharacteristicPartVII §§2.1 and 4.1 as the users of §0.27, and `### From Tau Ceti` does not list the four declarations §0.27 cites. One line in each list would record them.

## N02 — Untouched text: the module docstring of `Suggested.lean` does not mention §0.27

The docstring (lines 11–16) lists, by README section, the statements the file makes on pinned carriers; after this change the list omits the two §0.27 theorems appended at lines 198–222. An addition leaves old lines alone, so this belongs to a later revision.

## N03 — The README never names the two theorems appended to `Suggested.lean`

A reader of §0.27 cannot match clauses (1) and (2) to `DerivedDeRham.isPBasis_iInf_of_directed` and `DerivedDeRham.isPBasis_iInf_frobeniusChain`. Naming each declaration in backticks in the statement of its clause would do it.

## Previous findings

The previous report on this folder had no finding; the folder is unchanged since the head it read (the two later commits change only ResolutionInPositiveCharacteristicPartVII). Its remarks against this head:

- C01 (§0.23 realised at the pin, `sorry` restatements): not repaired, untouched text; written again as C01.
- C02 (five adders of §0.27; the route of (3) and the other pull request's clause (a)): a matter for the rebase; written again as C02.
- N01 (lists), N02 (module docstring), N03 (declaration names in the README): not repaired, none blocking; written again.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| (1), `isPBasis_iInf_of_directed` | one member `L = 𝔽_p(s^p) ⊆ 𝔽_p(s)`, `y = (s^p)`; empty index; chain `𝔽_p(s^(p^j), t)` | `[L:L^p] = p`, `s^p ∉ L^p`; empty index: `⨅ = ⊤ = 𝔽_p(t)`, `∅` not a p-basis, excluded by `[Nonempty κ]`; chain: `⋂ = 𝔽_p(t)`, p-basis `(t)` | True; nonemptiness needed and present | None |
| (1), route | two members `L″ ⊆ L′`, element `x` of the intersection | coefficients `c_e ∈ L″` are also an expansion over `L′^p`; unique there; p-th roots unique in `K`, so `c_e ∈ ⋂` | Route proves the clause | None |
| (2), `K_j = K^(p^j)(y)` | `K = 𝔽_p(s,t)`, `y = (t)`, `j = 1, 2` | recursion `K_1 = 𝔽_p(s^p,t)`, `K_2 = 𝔽_p(s^(p²),t)`; closed form `𝔽_p(s^(p²), t^(p²))(t)`: equal | True | None |
| (2), `B` and maximality; `isPBasis_iInf_frobeniusChain` | same; `L = K_j`; `y = (s, s)` in `𝔽_p(s)` | `B = 𝔽_p(t)`, `[B:B^p] = p`; `K_j` has degree `p²`, `(t)` not its p-basis; `L = L^p(y) ⊆ K_j^p(y) = K_(j+1)`; `(s,s)` never p-independent | True; independence hypothesis needed and present | None |
| (2), `y` empty | `K = 𝔽_p(t)`; `K` perfect | `K_j = 𝔽_p(t^(p^j))`, `B = 𝔽_p`; perfect `K`: `K_j = B = K` | True | None |
| (3) | `𝔽_p(s,t)`, `r = 2`, `y = (t)`; `𝔽_p(t)`, `r = 1`, `y = ∅`; `r = 0` | `[K:K_j] = p^j ≤ p^(2j)`, `[K_j:K_j^p] = p²`; `a = s^(p^j)`: `(a,t)` has `p²` independent monomials; `r = 0`: `K_j ∖ K_(j+1) = ∅` | True | None |
| Route of (3): `[L:L^p] = [K:K^p]`, `K/L` finite | `K = 𝔽_p(t)`, `L = 𝔽_p(t^p)` | `[K:L^p] = p²`; `[K:L]·[L:L^p] = p·p`; `[K:K^p]·[K^p:L^p] = p·p` | True | None |
| Check: ambient non-independence | as written | in `K`: `s^p = 1^p·y = s^p·y^0`, two expansions; in `L`: `s ∉ L`, one | True | None |
| Check: two variables | as written | `𝔽_p(t)` algebraically closed in `K`; a larger subfield has transcendence degree 2, degree `p² ≠ p`; `[K_j : K_(j+1)] = p` | True | None |
| Checks: perfect kernel, codimension two | as written | `⋂_j 𝔽_p(t^(p^j)) = 𝔽_p`; `y = ∅`, `r = 2`: `{s^(p^j)}` gives `p` monomials against degree `p²` | True | None |
| Lean types against README | the two elaborated signatures | (1): `Directed (· ≥ ·)` is downward, `[Nonempty κ]`, any `ι`; (2): `⨅ j, closure(range Frob^j ∪ range y)`, `j = 0` gives `⊤` | Same generality | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.27 | DerivedDeRhamCohomology §0.23 (this roadmap) | yes | yes: p-bases of fields by p-monomials over `K^p`, families of any size | §0.27 cites no other roadmap |

- Downstream use: ResolutionInPositiveCharacteristicPartVII §2.1(a), 4 clauses: decreasing chain `D_0 ⊇ D_1 ⊇ ⋯` → (1) with index `ℕ`; decreasing ⇒ directed downwards → Mathlib `Antitone.directed_ge` (elaborated); nonempty → `ℕ`; p-basis of members and of the intersection → `TauCeti.IsPBasis`.
- Downstream use: ResolutionInPositiveCharacteristicPartVII §4.1(i), 5 clauses: chain `A_(j+1) = A_j^p(y)` from `A_0 = D` → (2) with `K = D`; `x^(p^j) ∈ A_j` → (2); `A_0` finite over `A_j` → (3); `y` a p-basis of `⋂ A_j` → (2); `(a, y)` a p-basis of `A_j` → (3) with `|y| = r − 1`.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.IsPBasis`, `TauCeti.isPIndependent_option_iff`, `TauCeti.isPBasis_empty_iff_perfectRing` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`), `TauCeti.IsPIndependent` (`TauCeti/FieldTheory/Frobenius/PIndependent.lean`): all 4 exist with the hypotheses the route uses. Neither file, nor Mathlib, has a statement on intersections of subfields, the chain, or the largest perfect subfield.
- Elaboration of `Suggested.lean`: ten `sorry` warnings, nothing else. The one-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) closes neither new theorem.
- Dependency check: `depcheck: 156 roadmaps, 820 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 689413f35e3f`. The worker's automatic checks all passed.
- Record: against the merge base, 0 headings removed, 1 added; 84 insertions, 0 deletions; no old line altered, no fingerprint change, no hidden characters, links or HTML in the diff; nothing changed outside the three folders the pull request owns. `metadata.toml` has `core = true`. Seeded sample: §0.27 has no source locator and its derivation was checked as above; of the sampled targets only §0.23 is cited by the change, and it is untouched (its sources are under Not verifiable); the other 14 lie outside the changed and affected passages.
- Pull request text: the description's sentences on this folder (one section at the end of Layer 0, a provisional id, two Lean statements and one import, nothing else changed, the order after the four other §0.27 additions, eleven citations in ResolutionInPositiveCharacteristicPartVII) agree with the head.
- Filed text: none found.

Overlap check: read CrystallineCohomology, DerivedModuleAlgebra, PrismaticCohomology and PrismaticCohomologyPartII; nothing shared with §0.27. Every open head and main were searched for p-bases of intersections, Frobenius chains and the largest perfect subfield: only this pull request states them. The four other §0.27 additions state different results; the one contact is the p-rank equality of finite extensions (C02).

Source independence: changed passages only. The added section cites no source; its statement, route, Checks and two docstrings (5 passages) rest on the previous comparison with the openai/math files `lean/OAI/RingTheory/Frobenius/Field.lean` and `lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrobeniusTower.lean`, the text being unchanged since: no wording shared beyond the mathematical terms. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 develop Bhatt's (2012) p-adic derived de Rham cohomology (README summary, Bhatt12). The added §0.27 extends the p-basis theory of §0.23 (Matsumura §26); ResolutionInPositiveCharacteristicPartVII §§2.1 and 4.1 use it for the defect-field and Frobenius-chain steps toward Abhyankar equality (openai/math, Resolution/Arcs). Rests on both READMEs.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”). openai/math at 25d68c0 carries clause (1) as `isPBasis_iInf` (finite families) and clauses (2)–(3) in codimension one as `FrobeniusTower.pBasis_iInf`, `pow_mem`, `finiteDimensional` and `FrobeniusStep.pBasis`. The arbitrary-family forms are the supplier's generality, derived from §0.23. Field: characteristic-p field theory. CBirkbeck is not an author of openai/math.

## Filed text

Filed text: none found.

## Not verifiable

- The sources of the untouched §0.23 (Matsumura §26; Stacks Project Tags 07P1 and 07P2, More on Algebra) are not among the cached texts of this roadmap and were not opened in this review; §0.27 uses of §0.23 only the definition of a p-basis, which the pinned `TauCeti.IsPBasis` fixes.
- No refereed statement of the arbitrary-family form of clause (2) was opened; the scope rests on decision 1 and on the derivation checked above.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` lines 202–207 (`isPBasis_iInf_of_directed`) have the same statement shape as openai/math `isPBasis_iInf` (`lean/OAI/RingTheory/Frobenius/Field.lean`, commit 25d68c0). The name and binder names differ, and the index here is arbitrary rather than finite. That OAI file carries no licence header.
