# Review of DeformationAndDerivedPatchingAlgebra (pull request #6704 at 8118a5d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2eed295`. I checked the new §3.12a (the order `length_O(M/aM)` of an element on a module free of finite rank over a discrete valuation ring, as a sum over primes), its Checks and its route by computing them, its Stacks locator against the text, and the Tau Ceti and Mathlib declarations it cites at the pins. I also checked the re-pinned Tau Ceti contract, the extended scope sentence and the Layer 3 Dependencies. None of it is false and nothing blocks. Accepted, with three small corrections (the Lean file's docstring still names the old Tau Ceti commit; an untouched stale Mathlib commit; a Tau Ceti theorem that already gives the route's local step), two format notes and one question for the author. Nothing is left for the human reviewers.

## C01 — The module docstring of `Suggested.lean` still names Tau Ceti `2fd255d`, while the README now names `f98bd9c`

The change moves the README's Tau Ceti contract to `f98bd9c` (line 1996), which is the pin. Lines 31–32 of `Suggested.lean` still name `2fd255d`, so the two files now disagree about which library the statements are written against. At `2fd255d` the directory `TauCeti/RingTheory/Length/` does not exist, so the determinant theorem §3.12a uses is not there. The fix is to write `f98bd9c` in the docstring.

## C02 — Untouched text: the Mathlib commit named in the README (§From Mathlib, line 1984) and in `Suggested.lean` (line 31) is `1b1ccf4`, but the pin is `9a422c5`

Nothing becomes false: `Ring.ord` and `Ring.ord_eq_addVal`, which the new sentence on that line adds, are present at both commits (`Mathlib/RingTheory/OrderOfVanishing/Basic.lean` and `Noetherian.lean`). Still, a reader who checks out the named commit gets a library older than the one the file builds against. The fix is to name `9a422c5` in both places.

## C03 — Tau Ceti already proves the local step of §3.12a's route, and the route does not cite it

The route's last two bullets derive, from `Module.length` additivity, `LinearMap.det` and `Algebra.norm`, that `a` acts on each localized piece of `M⊗E` with determinant `N_(κ(P)/E)(ā)` raised to the power `length_(B_P)(M_P)`. Tau Ceti states exactly that. `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length` (in `TauCeti.RingTheory.Norm.FiniteAlgebra`) takes a local algebra over a field `κ` acting on a finite-dimensional `κ`-module `M`, and gives the determinant as the residue-field norm raised to `length M`. In the same file, `Algebra.norm_eq_finprod_norm_residue_pow_length` is the whole prime sum in the case where `M⊗E` is the algebra `B̄⊗E` itself. Applied to the localizations of `M⊗E` at the finitely many primes of the Artinian ring `B̄⊗E`, the first gives §3.12a's sum term by term. Would you add both names to the route and the *Needs:* line, and the first to the Tau Ceti contract? Then an implementer starts from the library and does not reprove it.

## N01 — §3.12a has a lettered number and stands between §3.12 and §3.13

The repository's rule for added units puts a new unit at the end of its layer under the next free number, here §3.16 after §3.15. The lettered form also tells a reader the unit was inserted later. One option is to renumber it §3.16 and have the consumer's citation follow. Another is to keep §3.12a, if standing next to §3.12 matters more.

## N02 — Untouched text: §2.5's *Needs:* line (line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They are in the supplier contracts near the end of the README; "below" would be accurate. This is carried from the previous review.

## Questions for the author

- The roadmap that consumes §3.12a in the open pull request this one is split from, #3027 (ReducibilityIdealsAndUltrafilterPatching §3.17), attributes this same expression by primes to Fulton, *Intersection Theory* (1984), Appendix A. §3.12a instead calls it an elementary adapter with no source. If Fulton states it, would you cite it with its locator (lemma or example number)? I could not check, because no legal copy of Fulton could be found.

## Previous findings

- The previous review of this folder, of another pull request at `e68a414`, had no finding and no small correction.
- Its N01 ("contracts above" in §2.5): not repaired. It is untouched text that the change does not affect, and it is N02 above.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.12a determinant form `length_O(M/aM)=v(det_E(a))` | `M=0` (rank 0) | `length 0 = 0` | `v(det of 0×0)=v(1)=0` | holds |
| §3.12a, freeness needed | `B=O`, `M=O/π⊕O` (not free), `a=π` | `length(M/πM)=2` | `v(det_E(π on E))=1` | fails without freeness; the README assumes freeness, correctly |
| §3.12a, non-reduced generic fibre | `B=M=O[X]/(X²)`, `a=X+π` | `M/aM=O/π²`, length 2; matrix `[[π,0],[1,π]]`, det `π²` | one prime `(X)`, `length_(B_P)M_P=2`, `v(π)=1`: sum 2 | holds |
| §3.12a, inseparable residue field, p=2 | `O=F₂[[t]]`, `M=B=O[X]/(X²−t)`, `a=X` | `M/XM=O/t`, length 1 | `κ=E(√t)` purely inseparable, `N(X)=−t=t`, `v=1`, multiplicity 1: sum 1 | holds |
| §3.12a first Check | `n=1`, `m=2` | `M/aM=O/(π²(π²+π))`, length `2+1=3` | `X=0`: `v(π²)=2`; `X=π`: `v(π+π²)=1`; sum 3 | holds |
| first Check, `m=n` excluded | `O=Z₂`, `π=2`, `m=n=1` | `O/(2·4)`, length 3 | prime sum `1+v(4)=3`; the shortcut `m+min(m,n)=2` is wrong | the prime formula holds; the Check rightly assumes `m≠n` |
| first Check, `m=0` | `a=X+1`, a unit | `M/aM=0` | `O/(1+πⁿ)=0`; prime sum `0+0` | holds |
| first Check, "without completeness" | `O=Z_(p)`, `O[[X]]/(X−p)` | `f↦f(p)` is onto `Z_p`; kernel `(X−p)` with `b_i=−(Σ_(j≤i) a_j p^j)/p^(i+1)∈Z_(p)` | `Z_p` uncountable, not finite over `Z_(p)` | holds |
| second Check | `a=X` on `B/(X(X−πⁿ))` | `M/XM=O`, infinite length | `X` kills the factor at `X=0`; det 0, `v=∞` | consistent; the hypothesis is needed |
| route: `B⊗E` need not be Artinian | `B=O[X]`, `M=O`, `XM=0` | `B⊗E=E[X]`, dimension 1 | `B̄⊗E=E`, Artinian | holds |
| supplier `Matrix.length_quotient_range_mulVecLin_eq_ord_det` | its hypotheses: domain, Noetherian, `KrullDimLE 1`, `det≠0` | a discrete valuation ring satisfies all | the README's "over a principal ideal domain" is a subclass | covers the use |
| `Ring.ord_eq_addVal` | `x=0`; `x=π^k` | `ord 0=length O=⊤`; `length(O/π^k)=k` | `addVal 0=⊤`; `addVal π^k=k` | holds; finite when `det≠0` |
| Stacks Lemma 10.121.7 (02MI) | `R` a discrete valuation ring, `φ=a` on `M⊗E`, lattice `M`, `aM⊆M` | `d(M,aM)=length(M/aM)` (the remark after the definition of `d`) | `ord_R(det φ)` | supports the determinant form as stated |
| C01: Lean docstring pin | `Suggested.lean` line 32 | `2fd255d` (no `RingTheory/Length/` directory there) | README and manifest: `f98bd9c` | disagree |
| C03: Tau Ceti local determinant | `κ=E`, local ring `(B̄⊗E)_P`, module `(M⊗E)_P` | `det_E(a)=N(ā)^length` | the `P`-term of §3.12a's sum | Tau Ceti states the step |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.12a | Tau Ceti `Matrix.length_quotient_range_mulVecLin_eq_ord_det` | yes, `TauCeti/RingTheory/Length/Determinant.lean` | yes | general form: any Noetherian domain of dimension ≤ 1 |
| §3.12a | Mathlib `Ring.ord_eq_addVal` | yes, `Mathlib/RingTheory/OrderOfVanishing/Noetherian.lean` | yes | needs `IsDomain`, `IsDiscreteValuationRing` |
| §3.12a | Mathlib `Module.length`, `LinearMap.det`, `Algebra.norm` | yes | yes | — |

No changed section cites another roadmap.

- Locators: 1 new, Stacks Algebra Lemma 10.121.7 (tag 02MI), read in the Stacks algebra chapter (stacks line 13794, printed p. 294). The README flags no locator as unverified. None of the 15 seeded targets lies in changed or affected text, so none was re-read.
- Library declarations opened at the pins: `Ring.ord`, `Ring.ord_eq_addVal` (also at `1b1ccf4`); Tau Ceti `Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `LinearMap.exists_algebraMap_eq_det_baseChange_and_length_quotient_range_eq`, `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length`, `Algebra.norm_eq_finprod_norm_residue_pow_length`; all 11 names of the Tau Ceti contract paragraph are present at `f98bd9c`.
- Tau Ceti contract: `TauCeti.RingTheory.MvPowerSeries.Evaluation.Basic` exists at `f98bd9c` and holds the adic evaluation bounds that `Evaluation.lean` held at `2fd255d`. The new pin is the manifest's and main's.
- Record against `main`: 9 layers kept, 0 headings removed, 1 added (§3.12a), no layer id or item changed; 4 old lines extended (Layer 3 Dependencies, scope, the Mathlib and Tau Ceti contracts) with their old content kept. No Lean declaration removed, added or restated.
- Dependency check: `depcheck: 38 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged): 18 `sorry` warnings and nothing else. No declaration changed, so the `#check @name` comparison was not repeated.
- Files outside the folder: only the 14 roadmap folders and the family index that the brief names as the pull request's own.
- Open pull requests: #3027 carries the same §3.12a (the description states this part merges first) and does not conflict here; #5417 merges cleanly. No cited id is dropped, and none is defined only by a revision. The only citer of §3.12a is ReducibilityIdealsAndUltrafilterPatching §3.17 in #3027, for the free case, which §3.12a states.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, HilbertModularVarietiesAndShimuraCurvesPartII, GL2ModularityLifting, IntegralClosureOfIdealsAndReductionsPartII. Nothing shared: no roadmap on main or in an open pull request owns the order of an element on a lattice or its expression by primes, so this roadmap owns §3.12a.

Source independence: 6 passages compared (the §3.12a statement, its route, its Checks, the scope sentence, the two contract sentences) with 2 sources (Stacks Lemma 10.121.7; the Tau Ceti module docstring of `Length/Determinant`), changed passages only; nothing shared beyond the short statement the mathematics forces. Largest share of the changed passages' locators: Stacks, 1 of 1. Arrangement not compared, since no layer is added, removed or reordered.

Research link: the roadmap is the commutative algebra of Taylor–Wiles–Kisin patching (Calegari–Geraghty 2018; Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, in its references). §3.12a is the order function of Fulton, *Intersection Theory* (1984), Appendix A, for lattices over a discrete valuation ring. This rests on the README's summary and references; the Fulton attribution is the consumer's, and I did not read Fulton.

## Not verifiable

- Fulton, *Intersection Theory* (1984), Appendix A: cited by the consumer, not by this README. The sources service found no legal copy, so the question above stays open.

## Source issues

- none

## For the human reviewers

- none
