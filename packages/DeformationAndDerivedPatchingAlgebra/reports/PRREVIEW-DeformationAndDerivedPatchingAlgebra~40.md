# Review of DeformationAndDerivedPatchingAlgebra (pull request #6704 at 9c74256)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `2eed295`. The folder is unchanged since the head the previous review read, so I recomputed the new §3.12a (the order `length_O(M/aM)` of an element on a module free of finite rank over a discrete valuation ring, as a determinant and as a sum over primes), its two Checks and its route, reopened the Tau Ceti and Mathlib declarations it cites at the pins, and reread the extended scope sentence, Layer 3 Dependencies and the two supplier-contract paragraphs. Nothing in the change is false and nothing blocks. Accepted, with three small corrections carried from the previous review (none was taken up), two format notes and one question; nothing is left for a human to decide.

## C01 — The module docstring of `Suggested.lean` still names Tau Ceti `2fd255d`, while the README now names `f98bd9c`

The change moves the README's Tau Ceti contract (line 1996) to `f98bd9c`, which is the pin. Lines 31–32 of `Suggested.lean` still name `2fd255d`, so the two files disagree about the library the statements are written against; at `2fd255d` the determinant theorem §3.12a uses does not exist. Write `f98bd9c` in the docstring.

## C02 — Untouched text: the Mathlib commit named in the README (From Mathlib, line 1984) and in `Suggested.lean` (line 31) is `1b1ccf4`, but the pin is `9a422c5`

No statement becomes false: the declarations the new sentence on that line adds (`Ring.ord`, `Ring.ord_eq_addVal`) are present at the pin, where I opened them. A reader who checks out the named commit gets an older library than the one the file builds against. Name `9a422c5` in both places.

## C03 — Tau Ceti already proves the local step of §3.12a's route, and the route does not cite it

The last two bullets of the route derive, from additivity of length, `LinearMap.det` and `Algebra.norm`, that `a` acts on each local piece of `M⊗E` with determinant `N_(κ(P)/E)(ā)` to the power `length_(B_P)(M_P)`. Tau Ceti states this: `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length` (in `TauCeti.RingTheory.Norm.FiniteAlgebra`) takes a local algebra `B` over a field `κ` and a finite-dimensional `κ`-module `M` with compatible `B`-action, and gives `det_κ(b|M) = N(residue b)^(length_B M)`. In the same file `Algebra.norm_eq_finprod_norm_residue_pow_length` is the whole product over primes when the module is the finite algebra itself. Applied to the localizations of `M⊗E` at the finitely many primes of `B̄⊗E`, the first gives the sum of §3.12a term by term. Would you name both in the route and the *Needs:* line, and the first in the Tau Ceti contract, so that an implementer starts from the library?

## N01 — §3.12a has a lettered number and stands between §3.12 and §3.13

The repository's rule for a section added to a roadmap on `main` puts it at the end of its layer under the next free number, here §3.16 after §3.15. Either renumber it §3.16 (the one citation of it, in the open pull request this one is split from, follows), or keep §3.12a if standing beside §3.12 matters more.

## N02 — Untouched text: §2.5's *Needs:* line (line 433) cites the SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

The supplier contracts stand near the end of the README; "below" would be accurate.

## Questions for the author

- The consumer of §3.12a in the open pull request this one is split from (ReducibilityIdealsAndUltrafilterPatching §3.17) attributes the expression by primes to Fulton, *Intersection Theory* (1984), Appendix A, and the module docstring of Tau Ceti's `TauCeti.RingTheory.Length.Determinant` cites Appendix A.2 for the determinant form. §3.12a calls the prime sum an elementary adapter with no source. If Fulton states it, would you cite it with its lemma or example number? I could not check: no legal copy of Fulton was found.

## Previous findings

- The previous review (at `8118a5d`) had no finding. The folder is byte-identical at this head (the one commit since touches only AnabelianGeometryAndNonabelianChabauty).
- Its C01 (docstring pin): not repaired; C01 above. Its C02 (Mathlib commit, untouched text): not repaired; C02 above. Its C03 (Tau Ceti local determinant theorem not cited): not repaired; C03 above. Its N01 and N02: unchanged; N01 and N02 above. Its question on Fulton: open.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §3.12a determinant form `length_O(M/aM)=v(det_E a)` | `M=0` | `length 0 = 0` | det of the 0×0 matrix is 1, `v(1)=0` | holds |
| §3.12a, freeness | `B=O`, `M=O/π⊕O`, `a=π` | `length(M/πM)=2` | `v(det_E(π on E))=1` | fails without freeness; the statement assumes it |
| §3.12a prime sum, non-reduced generic fibre | `B=M=O[X]/(X²)`, `a=X+π` | basis `1,X`: matrix `[[π,0],[1,π]]`, det `π²`, length 2 | one prime `(X)`, `length_(B_P)M_P=2`, `v(N(π))=1`: sum 2 | holds |
| §3.12a prime sum, inseparable, p=2 | `O=F₂[[t]]`, `M=B=O[X]/(X²−t)`, `a=X` | `M/XM=O/t`, length 1 | `κ=E(√t)`, `N(X)=−t`, `v=1`, multiplicity 1: sum 1 | holds |
| §3.12a prime sum, ramified | `O=Z_p`, `M=B=O[X]/(X²−p)`, `a=X` | `M/XM=O/p`, length 1 | `N(√p)=−p`, `v=1` | holds |
| §3.12a first Check | `n=1`, `m=2` | `O/(π²(π²+π))`: length `2+1=3` | `X=0`: `v(π²)=2`; `X=π`: `v(π+π²)=1`; sum 3 `=m+min(m,n)` | holds |
| first Check, `m=n` excluded | `O=Z₂`, `m=n=1` | `O/(2·4)`, length 3 | prime sum `1+v(4)=3`; `m+min(m,n)=2` | prime formula holds; the Check rightly assumes `m≠n` |
| first Check, non-complete remark | `O=Z_(p)`, `O[[X]]/(X−p)` | evaluation at `p` is onto `Z_p` with kernel `(X−p)` | `Z_p` uncountable, not finite over `Z_(p)` | holds |
| second Check | `a=X` on `O[[X]]/(X(X−πⁿ))` | `M/XM=O`, infinite length | `X` is zero at the point `X=0`: det 0, hypothesis fails | consistent |
| route: `B⊗E` need not be Artinian | `B=O[X]`, `M=O`, `XM=0` | `B⊗E=E[X]`, dimension 1 | `B̄⊗E=E` | holds |
| route: `κ(P)` finite over `E` | `P⊇Ann M`, `P∩O=0` | `B/P` a quotient of `B̄`, finite over `O`, a domain containing `O` | fraction field finite over `E` | holds |
| `Matrix.length_quotient_range_mulVecLin_eq_ord_det` | hypotheses: Noetherian domain, dimension ≤ 1, `det≠0` | a discrete valuation ring satisfies them | README: "over a principal ideal domain", a subclass | covers the use |
| `Ring.ord_eq_addVal` | `x=0`; `x=π^k` | `ord 0=⊤`; `length(O/π^k)=k` | `addVal 0=⊤`; `addVal π^k=k` | holds; finite when `det≠0` |
| C01 | `Suggested.lean` line 32 | `2fd255d` | README line 1996 and the manifest: `f98bd9c` | disagree |
| C03 | `κ=E`, local ring `(B̄⊗E)_P`, module `(M⊗E)_P` | Tau Ceti: `det_E(a)=N(ā)^length` | the `P`-term of §3.12a's sum, after `v` | the step is in the library |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.12a | Tau Ceti `Matrix.length_quotient_range_mulVecLin_eq_ord_det` | yes, `TauCeti/RingTheory/Length/Determinant.lean` | yes | stated for any Noetherian domain of dimension ≤ 1 |
| §3.12a | Mathlib `Ring.ord_eq_addVal` | yes, `Mathlib/RingTheory/OrderOfVanishing/Noetherian.lean` | yes | discrete valuation ring |
| §3.12a | Mathlib `Module.length`, `LinearMap.det`, `Algebra.norm` | yes | yes | — |

No changed section cites another roadmap.

- Locators: 1 in the change, Stacks Algebra Lemma 10.121.7 (tag 02MI), read against the text in the previous round at the same wording; the README flags no locator as unverified; none of the 15 seeded targets lies in changed or affected text, so none was read.
- Library declarations opened at the pins this round: `Ring.ord_eq_addVal`; Tau Ceti `Matrix.length_quotient_range_mulVecLin_eq_ord_det`, `LinearMap.det_restrictScalars_lsmul_eq_norm_residue_pow_length`, `Algebra.norm_eq_finprod_norm_residue_pow_length`; `TauCeti/RingTheory/MvPowerSeries/Evaluation/Basic.lean` exists.
- Record against `main`: 0 headings removed, 1 added (§3.12a), 4 old lines extended with their old content kept; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 39 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `Suggested.lean`: 18 `sorry` warnings and nothing else; no declaration changed, so the `#check @name` comparison was not repeated.
- Downstream use (the change's one consumer, the free-lattice case in the open pull request this is split from): `θ(a;M)` for `M` free of finite rank over a discrete valuation ring, 3 clauses: finite length → determinant form (Tau Ceti); injectivity → `M⊆M⊗E`; prime sum → §3.12a's target.
- Pull-request text: title count (19 sections, twelve roadmaps) and the three sentences on this folder (§3.12a's subject; "derived from a Tau Ceti determinant formula"; merged with `main` without conflict) agree with the head.
- Open pull requests: #3027 carries the same §3.12a and does not conflict in this folder; #5417 merges cleanly; no cited id dropped, none defined only by a revision. Files outside the folder are only the folders named as the pull request's own.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII, HilbertModularVarietiesAndShimuraCurvesPartII, GL2ModularityLifting, CompletedCohomologyPartII; nothing shared: none owns the order of an element on a lattice or its expression by primes; the determinant form is Tau Ceti's, as the scope sentence says.

Source independence: 6 passages compared (the §3.12a statement, its route, its Checks, the scope sentence, the two contract sentences) with 2 sources (Stacks Lemma 10.121.7; the module docstring of Tau Ceti's `Length/Determinant`), changed passages only, none shared beyond the short statement the mathematics forces; largest share of the changed locators Stacks, 1 of 1; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap is the commutative algebra of Taylor–Wiles–Kisin patching (Calegari–Geraghty 2018; Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin 2016, in its references); §3.12a is the order function for lattices over a discrete valuation ring (Stacks 02MI). Rests on the README's summary and references.

## Not verifiable

- Fulton, *Intersection Theory* (1984), Appendix A: cited by the consumer and by the Tau Ceti docstring, not by this README; no legal copy found, so the question above stays open.

## Source issues

- none

## For the human reviewers

- none
