# Review of Resultants (pull request #8345 at d60d7d4)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding about ownership; no stated result came out false, and every value I recomputed (terms and ranks of the complexes, signs, degrees, dimension counts, the Lean statements at their degenerate cases) agrees with the text. The base change for complexes of flat modules that §0.1 states and the scope section says it owns is now stated, with the same hypotheses, by HomogeneousBorelWeilBott §0.5 on main, so it has two owners and the one on main comes first. The four remarks of the previous review are repaired. There are one small correction and three format notes, none blocking; for the human reviewers there is only the list of sources that could not be read.

## R01 (P2) — The last statement of §0.1 is now stated by HomogeneousBorelWeilBott §0.5 on main, and the scope section still claims it for this roadmap

Two roadmaps that each set the same lemma as a target get it formalised twice, and a reader of the scope section is told the wrong owner. *Scope and ownership* (lines 1785–1788) says: "§0.1 owns the isomorphism `H^i(C) ⊗_R M ≅ H^i(C ⊗_R M)` … HomogeneousBorelWeilBott, an open proposal, needs it in its §0.5". That roadmap has since been merged: on main, `TauCetiRoadmap/HomogeneousBorelWeilBott/README.md` has "### 0.5 Base change for complexes of flat modules", whose first bullet is this statement with the same hypotheses (`C^n = 0` for `n` large, `C^j` and `H^j(C)` flat for `j > i`, every `R`-module `M`), the same descending induction, and the same Tau Ceti lemma for the last step. Its second bullet is the form for a quasi-coherent sheaf flat over `R` on a quasi-compact separated scheme, which is exactly what §2.4 takes from §0.1 (line 586, "By §0.1, applied to the Čech complex of each `⋀^aξ ⊗ W`"). Neither text cites the other. A roadmap on main precedes every open one, so the citation goes from here to there. (The previous review suggested keeping the statement here; that was while the other roadmap was still open, and the merge has reversed the order.)

The smallest change: replace the fourth bullet of §0.1 and its route (lines 154–168) by one sentence citing `HomogeneousBorelWeilBott §0.5`; put that citation on the `*Needs:*` lines of §0.1 and §2.4 and in the fourth bullet of §2.4; rewrite the scope paragraph to say that HomogeneousBorelWeilBott §0.5 owns it; add a `### From TauCetiRoadmap.HomogeneousBorelWeilBott` entry to the supplier contracts and drop "§0.1 adds the reindexing, the extension step and the comparison for modules" from the Tau Ceti entry (line 1931). The last two Checks of §0.1 repeat the two Checks of that section and can go with the bullet. HomogeneousBorelWeilBott does not cite this roadmap, so the new edge creates no cycle.

## C01 — The description's paragraph on §0.1 describes the state before HomogeneousBorelWeilBott was merged

The description says: "§0.1 owns the base change of cohomology for complexes of flat modules. HomogeneousBorelWeilBott §0.5 (#8424) needs it. That section still states the theorem too, and will cite §0.1 at its next revision." With R01 repaired the right text is that §§0.1 and 2.4 cite HomogeneousBorelWeilBott §0.5 for it, and that this adds one supplier.

## N01 — "an open proposal" will not stay true

Line 1809 calls MultivariateResultantsAndDiscriminants "an open proposal" (line 1787 says the same of HomogeneousBorelWeilBott, already false). The roadmap's name and section are the citation; would you drop the two words?

## N02 — §4.6 and the principal case of §4.11 carry no source locator for the degree

The route of §4.6 is complete, so nothing rests on this; a reader would still be helped by the locators the README already uses elsewhere for the same degrees: [GKZ], Chapter 3, Theorem 3.10 (cited in §4.5) and [Bu], Proposition 2.3 and Remark 2.4 (cited in §4.11).

## N03 — Eleven auxiliary declarations of `Suggested.lean` are named nowhere in the README

The comultiplication on exterior powers, the contraction on duals of symmetric powers, the terms and the two kinds of differential, `genericMap`, `Homotopy.oddToEven`, the direct-sum equivalence and the two unfolding lemmas appear only in the Lean file; one sentence in the *Lean* paragraphs of §§3.3 and 4.1 naming them would let a prose statement be matched to its definitions. The two unfolding lemmas have no docstring.

## Earlier findings

- R01 of the previous review (three Tau Ceti declarations absent at the pin): repaired. The README no longer names a Koszul complex of a sheaf of modules or a base change of contractions; §1.1 now says "This section adds the differential of sheaves, its compatibility with these maps, and the gluing" and cites only declarations I found at the pin.
- R02 (base change for flat complexes stated twice, no owner): repaired as that review asked ("§0.1 owns the isomorphism …", in the generality of the other text, with the two Tau Ceti lemmas on the `*Needs:*` line). The other roadmap has been merged since, which is R01 above.
- C01 (sentences about Tau Ceti "after the pin"): repaired. §0.2 and §4.5 now say only "The pinned Tau Ceti doesn't state this".
- N01 (a pull-request number in the README): repaired; none remains.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 fourth statement | `ℤ →2 ℤ`, `i = 0, 1`; `k[t]/(t²)`, all `d = t`; induction rerun | `H⁰(C ⊗ 𝔽_2) = 𝔽_2 ≠ 0`; exact, reduction not exact; `B^j` flat for `j > i`, kernel of `(C^i/B^i) ⊗ M → C^{i+1} ⊗ M` | true; owned on main | R01 |
| 0.1 first three statements; Lean `exists_hom_homologyComplex` | `ℤ →2 ℤ`; `⊕_ℚ ℤ → ℚ`; section `σ_i` of `Z^i → H^i` | no map `ℤ/2 → ℤ`; `B¹ = ℚ` not projective; `d σ = 0`, `π σ = 1` | agrees | none |
| 0.2; Lean `exact_koszulDifferential_of_split` | `N = M`; `N = 0`; zero map | resolves `R`; `Sym M` alone; `H_1 ≠ 0`, excluded by the retraction | agrees | none |
| 0.3 assembly and weights (sample) | `s = 2`, `M = 3`; indices of a component | `w = (10, 12)`; `w·α < (d+1)M^s` gives `|β+γ| ≤ d`, digits give `β+γ = α`; `j' = j − |α−β| + 1` | agrees | none |
| 0.4 explicit differential (sample) | two-term lift `ιx − h d_h ιx`; `h ↦ −h` | `d_v h d_h ι = (1 − ιπ) d_h ι`, so signs `(−1)^ℓ`; all `+`, as [Cr] with `ip = 1 + bh + hb` | agrees | none |
| 0.5; Lean `isIso_hom_of_isGradedMinimal` | identity `A → A`; `ℤ[x] →2`; `𝒜` with negative degrees; lowest term | not minimal; `2A ⊄ A_+`; `(A_{>0})^j M_{≥b} ⊆ M_{≥b+j}`; `F_i = A_+F_i ⇒ 0` | agrees | none |
| Conventions, total complex | rescaling by `(−1)^{aj}` | `d_K` gets `(−1)^j`, `d_Č` gets `(−1)^a(−1)^a = +` | agrees | none |
| 1.3 Koszul-regular (sample) | `σ = 0`; `σ = t` on `𝔸¹`; its pullback to `t = 0` | `H_1 ≠ 0`; `tx` nonzerodivisor; zero map | agrees | none |
| 2.3 base change | `V = Spec ℤ/2` over `ℤ`, `R' = ℤ/2` | `Tor_0`, `Tor_1` both nonzero against one degree | agrees | none |
| 2.4 minimal complex (headline 1, sample) | `ℙ¹`, `ξ = 𝒪(−1)`, `W = 𝒪(−2)`; `ξ = 𝒪`, `σ = 1`, `W = 𝒪 ⊕ 𝒪(−2)` | `F_{−1} = A`, `F_0 = A(−1)²`; `A(−1) → A ⊕ A(−1) → A`, `1 + N` chain map, `N = dh + hd` | agrees | none |
| 2.5 homology | blow-up of `𝔸²`, `W = 𝒪(−2)` | `⊕_d H¹(𝒪(d−2)) = R` in degree 0 = `coker(A(−1)² → A)` | agrees | none |
| 3.1 terms (sample) | `(m, n) = (3, 2)`; `n = 1`; `m = n` | `a = n + i − 1`, `j = n − 1`; ranks `1, 3, 2`, twists `0, 2, 3`; Koszul; `A(−n) → A` | agrees with SchemeKTheoryOperations §5.3 | none |
| 3.2 resolution (headline 2); Lean `exactAt_…genericMap`, `…_d_mem` | `n = 0`; `m < n`; `ℤ/4` | `A → A` identity; positive terms zero; same ranks, `A/I_n` free in each degree | agrees | none |
| 3.3 differentials (sample); Lean `…D_comp…`, `range_…FirstDifferential` | `d_1d_2` on `x ⊗ l ⊗ μ`; `n = 0`; automorphism of `I_n` | `μ(ι_l ⋀^{n+1}φ(x)) = 0`; range `⊤`; fraction `c` with `cI = I` integral, unit of degree 0, `±1` | agrees; `minorsIdeal` uses products of functionals, equal for `G` finite projective | none |
| 3.4 (sample); Lean `one_le_depth_homology`, `…of_isWeaklyRegular`, `projectiveDimension_…` | `k[[x]]`: `R →x R`, `R →0 R`; `m < n`; `n = 0`; unit `1 × 1` | depth `⊤`, depth 1; `m − n + 1 = 1` in `ℕ` forces `0` regular, `R = 0`; `I_0 = ⊤`; quotient `0`, excluded | agrees; depth lemma reproved: `depth B_j ≥ j + 1` | none |
| 4.1; Lean `IsDeterminant` and its theorems, `bijective_oddToEven` | `[B →a B]` in degrees 1, 0 and 2, 1; `(d+h')(d+h)`; zero ring | `a`; `a^{−1}`; `1 + kd + h'h`, `dkd = 0`; `(d+h)² = 1 + h²`, `h²` locally nilpotent | agrees; torsion at the pin is the inverse | none |
| 4.2 order (sample) | diagonal `π^{a_i}`; degrees 2, 1; depth-one module | `Σ a_i`; `−ord(a)`; `pd = 1 − depth`, free excluded by the annihilator | agrees | none |
| 4.3 resultant divisor (headline 3, sample) | `X = S`; `k'/k`; `S ⊔ S`; `k[ε]`; depth count | `t`; norm form, `t^{[k':k]}`; `t_1t_2`; `a²`; `dim Z_s ≤ dim 𝕍_s − 1`, finite fibre at depth-one points | agrees; EnhancedDerivedSheaves §E1.9 applies with `G• = 𝒪` | none |
| 4.4 multiplicity (sample) | curve, `𝒪 ⊕ L`; surface, `𝒪² ⊕ L` | `∇ = {c = 0}`, degree `deg L`, `c^d` on `ℙ¹`; codimension 2, empty | agrees | none |
| 4.5 multiplicity one (sample) | counts; `r = 1`, `X = Spec k'`; `ζ` two points and `k[ε]` | `N−2`, `N−3`, `N−2` against `N−1`; distinct hyperplanes; `ψ` surjective in both cases | agrees | none |
| 4.6 degree (sample) | `ℙ^{r−1}`, `𝒪(1)^r`; `ℙ¹`, `𝒪(d_1) ⊕ 𝒪(d_2)`; `w = (1, 2)` | `(−1)^{r+1} r (−1)^{r−1} = r`; `(1−d_1) − (1−d_1−d_2) = d_2`; `(2,0)`, `(0,1)` both degree 2 | agrees | none |
| 4.7 forms | `r = 1`; all `d_i = 1`; `d_1 = 0` | `c`; `A(−r) → A`; `± c^{d_2⋯d_r}` | agrees | none |
| 4.8 binary forms (sample) | `W = 𝒪(m+n−1)`, `𝒪(d−1)`, `𝒪(m−1)`; `(x^m, y^n)` | `A(−1)^{m+n} → A^{m+n}`; `A(−2)^d → A^d`; `A(−2)^n ⊕ A(−1)^{m−n} → A^m`; resultant of `X^m`, `1` is `1` | agrees | none |
| 4.9 rank locus (sample) | `m = n = 2`, `r = 1`; `n = 2`, `m = 3`, `r = 1` | six minors `ad−bc, a, −c, b, −d, −1`, Plücker relation sums to 0; `3·6 = 18` of 21, plus 3 | agrees | none |
| 4.10 determinantal resultant (headline 4) | `ℙ¹`, `𝒪(−2)² → 𝒪`; `k² → k`; `dim D_s` | `(ab'−a'b)²`, degree of `D → ∇` is 2; kernel line; `(c−1) + rank 𝒱 − c` | agrees | none |
| 4.11 principal case (sample) | `ℙ¹`, `𝒪(−1)³ → 𝒪²`; `𝒪³ → 𝒪(1)²`; rank `< r` stratum | `2·(−3) − 3·(−4) = 6`, Thom–Porteous class `h² + 6hH`; `2·3 = 6`; `(m−r+1)(n−r+1) ≥ c + 3` | agrees with [Bu] Remark 2.4 | none |
| 4.12 rules | composition of degree `h`; `ℓ = y^d`; product sequence | rank `h^{r−1}`; `g(1,0)^d`; `0 → 𝒪/ℓ → 𝒪/ℓμ → 𝒪/μ → 0` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SchemeAndStackFoundations §0.7 | yes | yes | dimension over a field |
| 2.1 | SchemeAndStackFoundations §2.6 | yes | yes | quasi-coherent cohomology |
| 2.2 | SchemeAndStackFoundations §2.18 | yes | yes | `DQCoh` and direct images |
| 3.1 | SchemeKTheoryOperations §5.3 | yes | yes | `R^{r−1}π_*𝒪(n) = (Sym^{−r−n}E)^∨ ⊗ (det E)^∨` |
| 3.3 | SchemeKTheoryOperations §5.3 | yes | yes | same formula |
| 3.4 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.1 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.2 | SchemeAndStackFoundations §0.17 | yes | yes | depth |
| 4.3 | EnhancedDerivedSheaves §E1.9 | yes | yes | perfect direct image and every base change, used with the flat module `𝒪` |
| 4.3 | SchemeAndStackFoundations §§0.7, 0.9, 0.17 | yes | yes | dimension, Noetherian approximation, depth |
| 4.4 | SchemeAndStackFoundations §0.7 | yes | yes | dimension |
| 4.5 | SchemeAndStackFoundations §§0.7, 0.11, 0.17 | yes | yes | dimension, descent along field extensions, depth |
| 4.7 | SchemeAndStackFoundations §2.6 | yes | yes | cohomology of `𝒪(d)` on projective space |
| 4.8 | ArithmeticDynamics §0.4 | yes | yes | binary resultant at formal degrees |
| 4.10 | AlgebraicModuliForArithmeticGeometry §1.7 | yes | yes | rank locus by `(r+1)`-minors, base change |

- Source locators checked against the text: 15 in 6 sources ([Cr] §§2.1, 2.3(iii), 2.4, 3.2; [Ji] Construction 2.23, p. 22; [Bu] Theorem 2.1 with its proof, Proposition 2.3, Remark 2.4, Proposition 5.5; [GZ] Proposition 1.3 and equation (8); [Ha] Remark at the end of §3; [St] 00N0, 00MF, 02UP, 062D).
- Library declarations: every backticked name on a `*Needs:*` line or in the contracts (about 110) searched at the pinned Mathlib and Tau Ceti, all found; opened: `Submodule.minorsIdeal` in `TauCeti/RingTheory/FittingIdeal/Basic.lean`, `HomologicalComplex.reidemeisterTorsion_eq_det_zpow` in `TauCeti/Algebra/Homology/ReidemeisterTorsion/Basic.lean`, `SymmetricAlgebra.ker_map_of_surjective` in `TauCeti/LinearAlgebra/SymmetricAlgebra/Functoriality.lean`. No library statement duplicates a Lean target.
- Cross-roadmap citations resolved on main (980cf6c): the 15 supplier citations above and the 19 boundary sections of *Scope and ownership* and *Downstream consumers*, each heading found; MultivariateResultantsAndDiscriminants §3.7 read at its open head.
- Automatic checks: the dependency check gives `depcheck: 169 roadmaps, 954 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s)`; the supplier-gap check and the targeted build did not fail; the pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` gives 19 `sorry` warnings and no error, with no `set_option` and no sorried data. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 19 closes. Signatures compared with the README: the Lean forms of §3.4 drop `m ≥ n` and `rank G = n`, and the README says so; no binder is lost.
- Downstream use: resultant divisor of §4.3, 8 clauses: proper flat finitely presented `X → S` → Mathlib; fibre dimension → SchemeAndStackFoundations §0.7; bundles and total space → Tau Ceti `totalSpaceScheme`; Koszul complex and zero scheme → §§1.1–1.3; perfect direct image and base change → EnhancedDerivedSheaves §E1.9; determinant class and effectiveness → §§4.1–4.2; relative effective Cartier → Tau Ceti `IsRelativeEffectiveCartier` with its fibre criterion; arbitrary base → SchemeAndStackFoundations §0.9. Not in Lean; the docstring says why.
- Downstream use: Eagon–Northcott resolution, 6 clauses: finite projective `F`, `G` → Mathlib `rankAtStalk`; terms → §3.1, SchemeKTheoryOperations §5.3; exactness and minimality → §§2.5, 3.2, 0.5; differentials → §3.3; specialization → §3.4, Mathlib `IsWeaklyRegular`; ideal of minors → Tau Ceti `Submodule.minorsIdeal`. In Lean. Complex `F(σ, W)` of §2.4, 6 clauses: data → Conventions; projective cohomology → hypothesis; Čech model → §2.1; graded derived category → Tau Ceti `GradedModuleCat`, Mathlib `DerivedCategory`; assembly → §0.3; uniqueness → §0.5. Not in Lean; the docstring says why.
- Filed text: none found.

Overlap check: read MultivariateResultantsAndDiscriminants (open), HomogeneousBorelWeilBott, SchemeAndStackFoundations and PurityForFlatCohomology (main); shared: base change of cohomology for a bounded above complex of flat modules, owner HomogeneousBorelWeilBott §0.5 on main, claimed here too (R01); the degree-zero inertia ideal, owner MultivariateResultantsAndDiscriminants §3.7, named here; nothing else shared.

Source independence: 13 passages compared with 6 sources, none shared (longest run, five words, in the acyclicity lemma of §3.4 against [St] 00N0, a statement that can be written one way); largest share [W], 17 of 60 locators; contents not compared with [W], whose text and table of contents could not be read: by the locators alone Layers 2, 3 and 4 use its Chapters 5, 6 and 9, in an order the needs §2.4 → §3.1 and §3.3 → §4.11 force, and Layers 0, 1 and §§4.1–4.3, 4.10–4.12 have no counterpart chapter.

Research link: The determinant of a Koszul direct image as resultant is the method of Gelfand–Kapranov–Zelevinsky (1994), Weyman (2003), Busé (2004) and Groh–Zach (2026); the divisor of a perfect complex is Knudsen–Mumford (1976). Rests on the README's citations and on [Bu], [GZ] as read.

Scope: mainstream mathematics — Gelfand–Kapranov–Zelevinsky (Birkhäuser 1994), Weyman (Cambridge Tracts 149, CUP 2003), Knudsen–Mumford (Math. Scand. 39, 1976), Jouanolou (Adv. Math. 90, 1991), Busé (J. Pure Appl. Algebra 193, 2004); venues from the DOIs, which resolve to those publishers; no cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- [W] (Cambridge University Press): no open copy; (1.2.12), (1.3.4), (5.1.1), (5.1.2), (5.2.5), (5.5.1)–(5.5.2), (6.1.6)–(6.1.9), (9.1.1), (9.1.3) not checked, so the source side of 0.4, 1.3, 2.4, 3.3, 3.4, 4.2, 4.3 and 4.4 rests on [Cr], [St], [Bu] and [GZ] alone, and what §4.5 says of the proof of (9.1.1)(b) is unchecked.
- [GKZ] (Birkhäuser): no open copy; Chapter 2, Proposition 1.4, Lemmas 5.6–5.7 and Theorem 5.5, Chapter 3, Proposition 3.1, §3C, Theorems 3.10 and 4.11, Appendix A, Theorem 30 not checked (0.3, 1.3, 2.4, 4.2, 4.5, 4.8). In particular the report in §4.5 of its definition of very ample is unchecked; the computation on the README's side (`∇ = {c = 0}` of degree 1 against `∫ c_1(E) = deg L`) is right.
- [KM]: the journal's page is not classified as open by the sources service; Chapter II (Theorem 3, Proposition 9, Lemma 2) not checked (4.1–4.3).
- [BV] (Springer): paywalled; (4.1)(a), (4.11), (5.3), (5.12)(a), (6.3) not checked (4.9); the two Checks of §4.9 were recomputed.
- [J] (Elsevier), [Del] (AMS), [M] (CUP), [D]: not readable; Propositions 2.3 and 2.7, (3.3.8)–(3.3.9), Lemma 4.8.9, §§5.7 and 5.12 of [J] (4.7, 4.12), (7.1.1) and Construction 7.2 of [Del] (4.3), Définition 3 of [D] (4.7) not checked.
- The historical sentences of the Summary attributed to Jouanolou's introduction and to the preface of [GKZ]: not checked, same reason.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged lines 961 and 1624–1625 of the README, which stand inside fenced code blocks indented under list items, where such syntax is allowed; the scan of backticked names took nine library declarations cited on `*Needs:*` lines and in the routes (the flat-cokernel and flat-quotient lemmas of §0.1, the homotopy equivalence with a complex with zero differential and its splitting lemma, the determinant formula for Reidemeister torsion, the Auslander–Buchsbaum formula, and three Mathlib lemmas on projective dimension and `Ext`) for names of this roadmap's own, and all nine are in the pinned Tau Ceti or Mathlib.

## Source issues

- **Error** in Bu at Theorem 2.1, proof (arXiv v1, pp. 4–5): the source says the maps of rank at most `r` along a tangent vector are the pairs with value and derivative both of rank at most `r`, of codimension `2(m−r)(n−r)`; it should be that this set contains every jet whose value has rank below `r`, of codimension `(m−r+1)(n−r+1)`, smaller when `m−r = n−r = 3`; affects the proof.
- **Misprint** in GZ at §1.2, before Proposition 1.3 (p. 4): the source says the multiplicity `[K(W) : K(∇)]` is the transcendence degree of the function fields; it should be the degree of the finite extension of function fields; affects nothing.

## For the human reviewers

- Not tested: [W] carries the largest share of the locators (17 of 60) and neither its text nor its table of contents could be read; the wording and arrangement checks were not made against it.
- Not tested: [GKZ], the second source by share (10 of 60), could not be read either; the README's statement in §4.5 that its notion of very ample (Chapter 3, §3C) is too weak for its Theorem 3.10 is unchecked.
