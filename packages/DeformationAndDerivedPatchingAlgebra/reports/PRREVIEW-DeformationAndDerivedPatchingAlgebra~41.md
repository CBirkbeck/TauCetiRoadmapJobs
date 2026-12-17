# Review of DeformationAndDerivedPatchingAlgebra (pull request #6704 at 2e1b24c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `9c74256`, together with the pull request's title and description read against this head. The change cites Tau Ceti's local determinant theorem in the route, the needs line, the Layer 3 Dependencies and the Tau Ceti contract of §3.12a, and corrects the module docstring of `Suggested.lean`; I recomputed the new route sentence on six instances and opened every declaration it names at the pins, and nothing in it is false. The title and description agree with the head. Accepted, with one small correction and three format notes carried from the previous review (none blocking) and one open question; nothing is left for a human to decide.

## C01 — Untouched text: the Mathlib commit named in the README (From Mathlib) and in the module docstring of `Suggested.lean` (line 31) is `1b1ccf4`, but the pin is `9a422c5`

The change brought the Tau Ceti commit in the docstring into line with the manifest and left the Mathlib commit beside it. No statement becomes false: the declarations §3.12a takes from Mathlib (`Ring.ord_eq_addVal`, `LinearMap.det`, `Algebra.norm`, `Module.length`) are at the pin. A reader who checks out the named commit gets an older library than the one the file is built against. Name `9a422c5` in both places, or name no commit.

## N01 — §3.12a has a lettered number and stands between §3.12 and §3.13

The repository's rule for a section added to a roadmap on `main` puts it at the end of its layer under the next free number, here §3.16. Either renumber it (the one citation of it, in the pull request this one is split from, follows), or keep §3.12a if standing beside §3.12 matters more.

## N02 — Untouched text: §2.5's *Needs:* line cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but the supplier contracts stand below it

"below" would be accurate.

## N03 — Pull request #3027 adds a §3.12a to this roadmap as well

The second of the two to merge renumbers its addition and its citations, unless it then carries the same text; the description says that #3027 drops these files once this part is on `main`.

## Questions for the author

- The consumer of §3.12a in the pull request this one is split from attributes the expression by primes to Fulton, *Intersection Theory* (1984), Appendix A, and the module docstring of Tau Ceti's `TauCeti.RingTheory.Length.Determinant` cites Appendix A.2 for the determinant form. §3.12a calls the prime sum an elementary adapter with no source. If Fulton states it, would you cite it with its lemma or example number? I could not check: no legal copy of Fulton was found.

## Previous findings

- The previous review (at `9c74256`) had no finding (no R-numbered point).
- Its C01 (docstring names Tau Ceti `2fd255d`) — repaired: "Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008." on line 32 of `Suggested.lean`, the manifest's revision.
- Its C02 (Mathlib commit `1b1ccf4`, untouched text) — not repaired: "At Mathlib `1b1ccf4b…`" in the README and "Mathlib 1b1ccf4b…" in the docstring; C01 above.
- Its C03 (Tau Ceti's local determinant theorem not cited) — repaired: the route's last bullet, the needs line, the Layer 3 Dependencies and the Tau Ceti contract name `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length`; the route also names `TauCeti.Algebra.norm_eq_finprod_norm_residue_pow_length`. The repair introduced no problem (table below).
- Its N01 and N02 — unchanged; N01 and N02 above. Its question on Fulton — open.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.12a route, local step: `det_E(a on (M⊗E)_P)=N_(κ(P)/E)(ā)^length_(B_P)(M_P)` | `B=M=O[X]/(X²)`, `a=X+π` | basis `1,X`: matrix `[[π,0],[1,π]]`, det `π²` | one local factor `E[X]/(X²)`, residue `π`, length 2: `π²` | holds |
| same, ramified | `O=Z_p`, `B=M=O[X]/(X²−p)`, `a=X` | matrix `[[0,p],[1,0]]`, det `−p` | factor `E(√p)`, length 1, `N(√p)=−p` | holds |
| same, two local factors | first Check, `n=1`, `m=2`, `a=X+π²` | `det=π²(π²+π)`, `v=3` | factors `E`, `E`; residues `π²`, `π+π²`; lengths 1, 1; product the same | holds |
| same, module not the algebra | `B=O[X]`, `M=O`, `XM=0`, `a=X+π` | `M/aM=O/π`, length 1, det `π` | `B̄⊗E=E`, residue `π`, length 1: `π` | holds |
| same, length 2 over a field factor | `B=O`, `M=O²`, `a=π` | det `π²` | `N(π)^2=π²`, `length_E(E²)=2` | holds |
| same, zero module | `M=0` | det on the zero space is 1 | `N^0=1`, `(length 0).toNat=0` | holds |
| lengths agree: `length_((B̄⊗E)_P)((M⊗E)_P)=length_(B_P)(M_P)` | `P∩O=0`, `P⊇Ann M` | `π∉P`, so `(B̄⊗E)_P=B̄_P=B_P/Ann(M)_P`, `(M⊗E)_P=M_P` | `M_P` is a `B̄_P`-module; same submodules | holds |
| "whole product over primes when `M⊗E` is `B̄⊗E`" | `B=O[X]`, `M=O` | `B⊗E=E[X]` is not finite over `E`: the Tau Ceti product theorem needs `Module.Finite K B` | README applies it to `B̄⊗E` only, finite over `E` | consistent |
| Tau Ceti `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length` | hypotheses: field `κ`, local commutative `κ`-algebra `B`, `IsScalarTower κ B M`, `FiniteDimensional κ M` | `κ=E`, `B=(B̄⊗E)_P`, `M=(M⊗E)_P` satisfy them | contract sentence: "local algebra over a field acting compatibly on a finite-dimensional vector space" | covers the use; root namespace, as cited |
| docstring: "Tau Ceti has the labelled Artinian coefficient category and hulls" | pin `f98bd9c` | `TauCeti.Deformation.ArtinLocalAlg Λ k`; `TauCeti.Deformation.IsHull` | no obstruction theory in `TauCeti/RingTheory/Deformation/` | true; §2.5 still not statable |
| docstring pin | manifest | Tau Ceti `f98bd9c`, Mathlib `9a422c5` | docstring: `f98bd9c`, `1b1ccf4` | Tau Ceti agrees; Mathlib is C01 |

The rows for the untouched statements stand as in the previous review, of `9c74256`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.12a | Tau Ceti `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length` | yes, `TauCeti/RingTheory/Norm/FiniteAlgebra.lean` | yes | per local factor; the product decomposition of `M⊗E` is the route's own step |
| §3.12a | Tau Ceti `TauCeti.Algebra.norm_eq_finprod_norm_residue_pow_length` | yes, same file | yes | only for `M⊗E=B̄⊗E`, as the route says |
| §3.12a | Tau Ceti `Matrix.length_quotient_range_mulVecLin_eq_ord_det` | yes, `TauCeti/RingTheory/Length/Determinant.lean` | yes | unchanged citation |

No changed passage cites another roadmap; the Layer 3 Dependencies line keeps its three roadmap citations word for word.

- Locators: 1 in the changed section, Stacks Algebra Lemma 10.121.7 (tag 02MI), read at the tag: the distance of a lattice from its image equals the order of the determinant, over a Noetherian local domain of dimension 1; of the 15 seeded targets only §3.12a lies in changed text. The README flags no locator as unverified.
- Library declarations opened at the pins: 3 in `TauCeti/RingTheory/Norm/FiniteAlgebra.lean` (the two cited and `Algebra.norm_eq_norm_residue_pow_length`), `TauCeti.Deformation.ArtinLocalAlg`, `TauCeti.Deformation.IsHull`.
- Record against `main`: 0 headings removed, 1 added (§3.12a), 0 layers removed or retitled, 0 Lean declarations removed, added or restated.
- Dependency check: `depcheck: 40 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else; the change touches the docstring only, so no signature changed.
- Pull-request text against this head: the title's count (19 sections in twelve roadmaps: 5+3+2 and nine of one each); "updates two `Suggested.lean` docstrings" (this folder's and VonNeumannAlgebras'); the §3.12a bullet; "derived from a Tau Ceti determinant formula"; the sentence on this folder among the thirteen roadmaps that differ from #3027 (route, needs line, Layer 3 Dependencies, contract, docstring commit, §2.5 sentence); "merged with `main`'s changes, without conflict". Each agrees with the head; no change of the folder is left unstated.
- Open pull requests: #3027 changes the same README and conflicts with this head there; the description gives the order (whichever merges second is rebased). #5417 merges cleanly. No cited id dropped, none defined only by a revision. Files changed outside the folder are all in folders named as the pull request's own.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, HilbertModularVarietiesAndShimuraCurvesPartII, GL2ModularityLifting, CompletedCohomologyPartII; nothing shared: none owns the order of an element on a lattice or its expression by primes, and the determinant and norm formulas are Tau Ceti's, as the contract says.

Source independence: 4 passages compared (the new route sentences, the needs line, the Dependencies phrase, the contract sentence) with 2 sources (Stacks Lemma 10.121.7; the docstrings of Tau Ceti's `Norm/FiniteAlgebra`), changed passages only, none shared; largest share of the changed locators Stacks, 1 of 1; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap is the commutative algebra of Taylor–Wiles–Kisin patching (Calegari–Geraghty 2018; Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, in its references); §3.12a is the order function for lattices over a discrete valuation ring (Stacks 02MI). Rests on the README's summary and references.

Scope: mainstream mathematics — commutative algebra of deformation rings and patching: Schlessinger, Trans. AMS 130 (1968); Kisin, Ann. of Math. 170 (2009); Calegari–Geraghty, Invent. Math. 211 (2018); Allen et al., Ann. of Math. 197 (2023); venues verified in Crossref's records. No cited author is the pull request's author; the lowest rung is Mathlib's local algebra.

## Not verifiable

- Fulton, *Intersection Theory* (1984), Appendix A: cited by the consumer and by a Tau Ceti docstring, not by this README; no legal copy found, so the question above stays open.

## Source issues

- none

## For the human reviewers

- none
