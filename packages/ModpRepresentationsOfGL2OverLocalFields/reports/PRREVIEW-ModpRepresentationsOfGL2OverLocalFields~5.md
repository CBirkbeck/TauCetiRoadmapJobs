# Review of ModpRepresentationsOfGL2OverLocalFields (pull request #5277 at 7dd32de)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 37 changed lines since `9c39f15`. The folder is unchanged since the head the previous review read. The change replaces this roadmap's two supplier gaps on NoncommutativeAndEquivariantIwasawa with citations of the two sections this pull request adds there, §0.16 (equality of filtered and graded grades) and §0.17 (Auslander regularity of enveloping algebras). Both sections exist at this head and state what §§4.2 and 4.4 use, with hypotheses that cover `R = k[[U]]` for pro-`p` `U` and the `3f`-dimensional Lie algebra of §4.4; the BHHMS23 locators of the changed passages were read again and agree. There is no finding. Two small corrections and one format note remain, all about text this pull request did not write; none blocks, and nothing is left for a human to decide.

## C01 — Untouched text: five statements the roadmap uses are still declared as supplier gaps

These are the README's §1.1 (line 455), §1.4 (lines 552–555), §1.6 (line 609), §§2.4–2.5 (lines 810–919), the Dependencies of Layers 1 and 2 (lines 636–638 and 1010), the Scope section (lines 2376–2386) and the contracts at lines 2631–2665. A reader looking for who proves them is sent to "must provide" contracts that no supplier states: the two finiteness statements for `Ext¹` used in §§1.4 and 1.6, and the three Barthel–Livné inputs of §§1.1 and 2.4–2.5. The declarations were on `main` before this pull request, which closes only the gaps against the Iwasawa, Euler-system and CM roadmaps.

A repair for a separate pull request: state the two `Ext¹` statements in PadicLocalLanglandsForGL2Qp as new sections (the one with fixed central character at the end of its Layer 5, the one into `I(σ)` at the end of its Layer 2), and the three Barthel–Livné statements in FiniteFlatGroupsAndIntegralPadicHodgeTheory at the end of Layer R07.5, after checking what R07.5.15 already covers. Then cite the new sections and drop the tokens and contract bullets. A statement special to this roadmap could be stated here instead.

## C02 — Untouched text: the last step of §4.2's route has no provider in its *Needs* line

An implementer of §4.2 (line 1297 onward) needs two inputs that the *Needs* line (`§4.1; NoncommutativeAndEquivariantIwasawa §§0.5, 0.16, F.1; Mathlib ringKrullDim`) does not name. The route ends "the change-of-rings spectral sequence shifts grade by `r` exactly as the dimension drops by `r`", and the first Check speaks of "the commutative support formula". These are:

- for a module `N` killed by the ideal `I` of a central regular sequence of length `r` in a noetherian ring `A`, `Ext^{p+r}_A(N, A) ≅ Ext^p_{A/I}(N, A/I)`, so `j_A(N) = j_{A/I}(N) + r`;
- for a finitely generated module `N` over a polynomial ring `S` over a field, `j_S(N) = dim S − dim Supp N`.

BHHMS23 uses both inside the proof of Lemma 5.1.3 (pp. 47–48), citing Li–Van Oystaeyen §III.4.1, Thm. 7 for the second (BHHMS23 lines 2406–2409). NoncommutativeAndEquivariantIwasawa §F.1 has only the case of the uniformizer. The omission is on `main`; this pull request changed that *Needs* line only by replacing the gap token with §0.16. The smallest repair states the two facts as part of §4.2 with that locator, or cites a section that states them.

## N01 — Untouched text: `Suggested.lean` line 239 uses a deprecated Mathlib name

`continuous_subtype_val` is deprecated at the pinned Mathlib in favour of `continuous_subtypeVal`, so elaboration shows one warning other than `sorry`. Renaming it in `exists_coind_approximation_of_lattice` removes it.

## Verified sound

| Statement | Instances tried | Roadmap side | Source / control side | Result; change |
|---|---|---|---|---|
| §4.2 equality of grades via NoncommutativeAndEquivariantIwasawa §0.16 (changed route) | `U = ℤ_p`, `R = k[[T]]`, `M = k`, `R/(T²)`; `U = {1}`; `M = 0` | `j_R(k) = 1`, `j_R(R/T²) = 1` (`Hom = 0`, `Ext¹ = R/T²`); `1 − 1 = 0`; `U = 1`: `0`; `M = 0`: `∞` | `j_{k[t]}(k) = 1`, `j_{k[t]}(k[t]/t²) = 1`; `dim Supp = 0`; `∞` on `0` | Agree; none |
| §0.16 hypothesis `F¹R ⊆ Jac(R)` (negative control, §4.2 Check) | `U = C₂ × ℤ₅`, `k = 𝔽₅`, `M = k × S` | `R = S × S`, `𝔪 = (T) × S ⊄ Jac = (T) × (T)`; `𝔪ⁿM = 0 × S`, not separated; `j_R(M) = 0` | `gr M = k`, `j_{k[t]}(k) = 1 > 0`: even the inequality fails | Excluded by §0.16's hypotheses, which §4.2 meets (`U` pro-`p`); none |
| §4.2 central-regular step at `f = 1` | `gr R = U(𝔥)`, `𝔍 = (h)`, `r = 1`; `gr M = k`; `gr M = k[e]` | `j(k) = 2 + 1 = 3`, `3 − 3 = 0`; `j(k[e]) = 1 + 1 = 2`, `3 − 2 = 1` | `Supp k` a point of `k[e,f]`, dim `0`; `Supp k[e]` the line `f = 0`, dim `1`; BHHMS23 L5.1.3 | Agree; C02 asks for providers |
| §4.4 Auslander regularity via §0.17 (changed route) | `f = 1`; `f = 2` | `dim ⊕𝔥_i = 3`, `6`; `gr¹`: `2`, `4`; `gr² = 2f² + 2f`: `4` (`e², ef, f², h`), `12` | BHHMS23 (43) and Thm 5.3.4, p. 54: `gr_𝔪` is an enveloping algebra, hence Auslander regular; `h_j` central regular, quotient polynomial in `2f` variables | Agree; none |
| §0.17 as contracted (changed bullet) | `𝔤 = 0`; `𝔤 = kx`, `M = k`; char `p`, `k[x]/(x^p)` | `U = k`, gldim `0`; `Hom(k, k[x]) = 0`, `Ext¹ = k`, `Hom_{U^op}(k, k[x]) = 0` | restricted quotient: resolution alternates `x`, `x^{p−1}`, infinite gldim; the theorem is about `U`, any characteristic | Holds; none |
| §0.16 as contracted (changed bullet) | `ℤ_p[[T]]`, `(p,T)`-adic: `R/(T)`, `R/(p)`, `𝔽_p` | grades over `R`: `1, 1, 2` (Koszul) | over `𝔽_p[P,T]`: `𝔽_p[P]`, `𝔽_p[T]`, `𝔽_p` of grades `1, 1, 2` | Agree; none |
| Inherited gap on the ordinary classification (C01) | `F = ℚ_p`, `χ₁ = χ₂ = 1` | `Ind_B^G 1`: `I₁`-invariants of dim `2` (two Bruhat cells), reducible | `1 ⊂ Ind 1` with quotient `St`: the contract's `χ₁ ≠ χ₂` is needed | Consistent; C01 asks for an owner |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.5 | yes (main and head) | yes: the grade inequality (filtered_grade_ge) and the Auslander transfer under the closure condition | unchanged citation |
| §4.2 | NoncommutativeAndEquivariantIwasawa §0.16 | yes, added at this head | yes: `j_R(M) = j_{gr R}(gr M)` for finitely generated `M` with a good filtration, under §0.5's hypotheses, closure and `gr R` Auslander regular | `F¹R = 𝔪 = Jac(R)` for pro-`p` `U`; `R` compact |
| §4.2 | NoncommutativeAndEquivariantIwasawa §F.1 | yes | yes: noetherian `k[[G]]`, grade in `ℕ∞` | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.8 | yes | yes, with §0.7: ordered basis and weighted associated graded ring | unchanged |
| §4.4 | NoncommutativeAndEquivariantIwasawa §0.17 | yes, added at this head | yes: any field, any finite-dimensional Lie algebra | used for `⊕_{i∈J} 𝔥_i`, dimension `3f` |
| Layer 4 Dependencies | NoncommutativeAndEquivariantIwasawa §§0.16–0.17 | yes | yes | replaces the two gap tokens |
| Scope and ownership; supplier contracts | NoncommutativeAndEquivariantIwasawa §§0.16, 0.17 | yes | yes: the two contract bullets restate the sections' hypotheses and conclusions | the supplier's consumer list names §§4.2 and 4.4 |

- Previous review (accepted, no finding): its two small corrections and its format note concern text this pull request does not touch; the folder is byte-identical to the head it read, so they stand as C01, C02 and N01.
- Source locators checked against the text: 5, all in BHHMS23: Lemma 5.1.2 (p. 47), Lemma 5.1.3 with its proof (pp. 47–48), (43), Theorem 5.3.4 and the first line of its proof (p. 54). Printed pages agree with the running heads. None of the fifteen seeded sample targets lies in a changed or affected passage; they were not rechecked.
- Library declarations opened at the pinned Tau Ceti: 3, `TauCeti.UniversalEnvelopingAlgebra.pbwAssociatedGradedEquiv` (`TauCeti/Algebra/Lie/UniversalEnveloping/PBW/Injective.lean`), `isNoetherianRing_universalEnvelopingAlgebra` (`PBW/Noetherian/Basic.lean`), `instIsNoetherianRingMulOpposite` (`PBW/Noetherian/Opposite.lean`).
- Cross-roadmap citations resolved: 5 sections of NoncommutativeAndEquivariantIwasawa at this head (§§0.5, 0.8, 0.16, 0.17, F.1). Neither removed gap token remains in the README; the five remaining tokens are the inherited ones of C01.
- Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line. NoncommutativeAndEquivariantIwasawa is line 32 of the merge order, this roadmap line 287; both are on `main`.
- Record: no heading, layer, item or Lean declaration is removed or renumbered; the diff touches only citations and two contract bullets.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings (lines 103, 133, 145, 163, 178, 192, 214) and the deprecation at line 239 (N01). The file is unchanged by this pull request.
- Pull request text: what the description says of this roadmap (two gaps closed by §§0.16 and 0.17, every cited roadmap on `main`) agrees with this head. Its counts of files and units describe a later tip of the branch (`dbe097a`, ten commits on, none touching this folder or NoncommutativeAndEquivariantIwasawa), so no remark is made of them.

Overlap check: read HilbertModularVarietiesAndShimuraCurvesPartII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, LocallyAnalyticRepresentationsOfLocalGroups (on main and open), PadicLocalLanglandsForGL2Qp (open revision). The objects the change touches, the equality of filtered and graded grades and the Auslander regularity of enveloping algebras, have one owner, NoncommutativeAndEquivariantIwasawa §§0.16–0.17; nothing else is shared.

Source independence: changed passages only. 5 passages compared (the §4.2 route, the §4.4 route, the Layer 4 Dependencies, the §0.16 and §0.17 contract bullets) with 1 source, BHHMS23 (proofs of Lemma 5.1.3 and Theorem 5.3.4), none shared beyond formulas the mathematics forces; largest share BHHMS23; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 4 is the Gelfand–Kirillov dimension theory of Breuil–Herzig–Hu–Morra–Schraen (BHHMS23), whose bound `dim ≤ f` (Layer 7) feeds their results on the mod `p` cohomology of Shimura curves for `GL₂(F)`, `F` unramified; Layers 0–2 carry the finiteness theory of Colmez–Dospinescu–Nizioł (CDN23) and Shotton (SHOTTON20). Rests on the README summary and BHHMS23 §5.

## Not verifiable

- Venjakob 2002, Theorem 3.21, the source of the supplier's §0.16: not among this roadmap's sources; the consumer's use was checked against BHHMS23's proof of Lemma 5.1.3.
- Li–Van Oystaeyen, §§III.2.4.4, III.2.5 and III.4.1, which BHHMS23 cites for the facts of §§0.16, 0.17 and C02: not among this roadmap's sources and not read.

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reported a failure, but the module compiles: its one hit is a deprecation warning (`continuous_subtype_val`, renamed `continuous_subtypeVal` at the pinned Mathlib) at line 239 of `Suggested.lean`, in a file this pull request does not change. No declaration fails to elaborate, so the build does not fail; the deprecated name is the format note N01.

## Source issues

- none

## For the human reviewers

- none
