<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48284#issuecomment-8146114676 -->
Red team round 2 pass a (claude) of 8d7c958

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (OAI26lib: the module docstring of `WeakCompletion/Noetherian.lean` against the route of the added unit, the docstrings of `H1Surj`, `h1_descend`, `GoodTest` and the statements of `glue_closed`, `exists_joint_quotient`, `h1` against 1.1(b), 1.1(d), the Conventions, 2.2(a) and 1.1(c); Stacks, Tag 01Q3 (5) against the reference entry; OAI26TCD Definition 13.10 against the manuscript contact), none shared beyond a formula and standard names (longest run six words, in the statement of 01Q3 (5), which the mathematics forces); largest share OAI26lib, 26 of 29 locator groups; contents compared with OAI26lib's folders: independent (the folder `WeakCompletion` serves Layer 1 and the added unit, `CrystallineCohomology` is divided over Layers 2, 3 and 4 by what the weak logarithm needs, and the order 2, 3 before 4 is forced by the needs of 4.4).

**Research link:** The layers are steps of the formal proof, in OpenAI's mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm (Katz; Mattuck, as HeightsRationalPointsAndObstructions §1.16 cites them). Rests on the README's Summary and on OAI26lib as opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `universal`, `h1`, `h1_descend`, `GoodTest` were opened. Field: arithmetic geometry. Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti abelian schemes, congruence subgroups, weak completions, Čech cohomology.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Two small corrections and two format notes, none blocking. Every remark of
round 1 is repaired at this head and no repair introduced an error. The full pass was run again: every
stated result I could recompute holds on the instances below, the six theorems of `Suggested.lean` are
true as typed by the README's own routes, and every supplier section cited exists and states what is
used. New in this round: the four family suppliers were read as written packages (not designs), twelve
files of the formal library that round 1 left unopened were opened and their locators confirmed, and
the question both round-1 passes left open on Noetherianity of `B†` for composite `p` is settled by
the library's file.

Source independence: 9 passages compared with 3 sources (OAI26lib: the module docstring of `WeakCompletion/Noetherian.lean` against the route of the added unit, the docstrings of `H1Surj`, `h1_descend`, `GoodTest` and the statements of `glue_closed`, `exists_joint_quotient`, `h1` against 1.1(b), 1.1(d), the Conventions, 2.2(a) and 1.1(c); Stacks, Tag 01Q3 (5) against the reference entry; OAI26TCD Definition 13.10 against the manuscript contact), none shared beyond a formula and standard names (longest run six words, in the statement of 01Q3 (5), which the mathematics forces); largest share OAI26lib, 26 of 29 locator groups; contents compared with OAI26lib's folders: independent (the folder `WeakCompletion` serves Layer 1 and the added unit, `CrystallineCohomology` is divided over Layers 2, 3 and 4 by what the weak logarithm needs, and the order 2, 3 before 4 is forced by the needs of 4.4).

Research link: The layers are steps of the formal proof, in OpenAI's mathematics collection (2026), that the leading-coefficient formula for abelian varieties over global function fields follows from finiteness of one primary part of Ш; the weak logarithm is compared with the formal-group logarithm (Katz; Mattuck, as HeightsRationalPointsAndObstructions §1.16 cites them). Rests on the README's Summary and on OAI26lib as opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and of personal mathematics for OAI26lib (github.com/openai/math, not refereed), where `WeakUniversality`, `universal`, `h1`, `h1_descend`, `GoodTest` were opened. Field: arithmetic geometry. Fit: Mathlib `DualNumber`, `GrpObj`; Tau Ceti abelian schemes, congruence subgroups, weak completions, Čech cohomology.

## Round 1, remark by remark

| round-1 remark | state | witness at this head |
| --- | --- | --- |
| pass b, F01 (P2): four facts on weak completions cited from a section that does not state them | repaired | Conventions (line 65): "They are clause (a) of the section on weak completeness relative to a subring that AbelianDualityAndLiftingPartII adds to AdicSpacesPartIV Layer F1"; the same citation in 1.5 step (3) (line 346), the first Check of 1.5 (line 364), 4.4(b)(i) (line 697), 4.4(c) (lines 713 and 717), 4.7 (line 851) and 1.1(c) (line 245); the *Needs:* lines of 1.1, 1.5, 4.4 and 4.7 and the Dependencies of Layers 1 and 4 name the section; the contract "From TauCetiRoadmap.AbelianDualityAndLiftingPartII" lists only the definitions and clauses (i), (iii). I read that unit at the head of its package (01471a9): its clause (a) states `W/pⁿW ≅ A/pⁿA`, weak completeness of `W`, the unique extension, regularity of `p` on `W`, and `1 − pa` a unit with `p` in the Jacobson radical, for every `p ∈ ℕ`. The remaining citations of §1.1(a) hold: its clause (iii) gives Noetherianity and dagger-finiteness of `R′†` for every `p`, clause (i) the complete rings. |
| pass a, C01: good test rings handed to Part IV | repaired | Scope, last bullet (line 949): "the crystal of a universal vector extension, its data and its laws: CrystalsAndSyntomicWindowsPartIV, stated over the good test rings of the Conventions above". |
| pass b, C01: the Check of 1.5 over `𝔽_p(t)` | repaired | Checks of 1.5 (lines 363–375): over `𝔽_p(t)` "1.5 is the definition of a universal vector extension"; the new Check at `K = R = ℤ_p[[t]]` is correct (`𝔽_p[[t]]` uncountable, a finitely generated `𝔽_p`-algebra countable; `p` a unit of `ℤ_p[[t]][1/p]`). |
| pass b, C02 and pass a, N02: two adders of F1.19 | repaired as far as this package can | every fact from the other unit is cited by that unit's title, never by the id; the collision itself stands (N01 below). |
| pass b, C03: 4.7(i) kept the prime | repaired | 4.7(i) (line 847): "if the natural number `p` lies in the Jacobson radical of `R`"; route recomputed below; the Check at `p = 6`, `m = 4` is correct (`1296 = 4·324 = 5·259 + 1`). |
| pass a, N01: `Hom.commGroup` without namespace | repaired | docstring of `Points`: "Mathlib's `CategoryTheory.Hom.commGroup`"; the declaration is in `Mathlib/CategoryTheory/Monoidal/Cartesian/Grp.lean` at the pin. |
| pass b, N01: ReductiveGroupsPartII §RG2.0.3 missing from the *Needs:* of 2.2 | repaired | line 564: "ReductiveGroupsPartII §RG2.0.3 (the name *congruence subgroup* in (c), for the name only)"; also in the Dependencies of Layer 2. |

No repair changed a statement other than 4.7(i), which I recomputed for `p = 0, 1, 2, 4, 6`.

## C01 — The module docstring says abelian schemes are absent from the pins as group objects; the pinned Tau Ceti has them

A reader of the docstring of `Suggested.lean` who wants to know why weak universality is not stated is
given two missing carriers; the second is not missing in the form the sentence gives it. The docstring
says that absent from the pins "are the projective abelian schemes of that roadmap's conventions as a
class of commutative group objects". The pinned Tau Ceti has
`TauCeti.AlgebraicGeometry.AbelianScheme` (`TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean`): a
structure over a scheme `S` with a group object of `Over S` whose structure morphism is proper and
smooth with geometrically connected fibres, the same carrier (`Over (Spec K)` with `GrpObj`) on which
this file states its other theorems. What the pins lack is the closed immersion into `S × ℙ^N_ℤ` of
the family's conventions and, above all, universal vector extensions in cocycle form; the README's own
sentence on the acceptance test (Conventions, line 134) names only the latter, correctly.

The smallest change: in the docstring, say that the pins have abelian schemes as group objects of
`Over S` (`TauCeti.AlgebraicGeometry.AbelianScheme`) and lack universal vector extensions in cocycle
form (vector extensions with coordinates, normalised cocycles and splittings over a class of rings).
With the carrier named exactly, the reader can also judge the question both passes of round 1 asked,
whether that carrier is a few definitions on `Points` or a long encoding.

## C02 — The added unit defines weak completeness, the dagger ring and dagger-finite rings a second time in the layer

After both additions reach AdicSpacesPartIV, Layer F1 will end with two consecutive sections that each
define linear growth, sums, weak completeness at `p`, `A†` and dagger-finite rings: the unit *weak
completeness relative to a subring* of AbelianDualityAndLiftingPartII (which is earlier in the merge
order, and defines them over a subring `C`, with `C` the image of `ℤ` as the case "at `p`"), and this
package's unit, which defines them "relative to `ℤ`" and re-argues in its route the facts that are
clauses (a) and (b) of the other. Neither says that the notions agree, so a reader of the supplier has
to compare two definitions word by word. This README knows that they agree (the contract "From
TauCetiRoadmap.AdicSpacesPartIV" says "the notions of AbelianDualityAndLiftingPartII §1.1(a)" and "the
facts on dagger rings it argues there … are … the clauses (a) and (b) of the section on weak
completeness relative to a subring above").

Nothing can be changed in the unit while the other section is not on main, since a unit cites only
what its supplier has. At the port, when the other unit is on main, one sentence in this unit's
setting would settle it: that these are the notions of that section for `C` the image of `ℤ`, and that
the three facts of its route's first step are its clause (a).

## N01 — Two packages still give the id F1.19 to different sections of AdicSpacesPartIV Layer F1

The package of AbelianDualityAndLiftingPartII (its `additions.json` at 01471a9) adds *weak completeness
relative to a subring* as F1.19, and this package adds the Čech comparison as F1.19. The second to
merge renumbers its addition and its citations. This README cites the other unit by its title only.

## N02 — A Check of 4.7 says "in `ℚ`, `p` is a unit" for an unrestricted `p`

4.7(ii) is stated for every natural number `p`, and its third Check (line 869) opens "in `ℚ`, `p` is a
unit". That holds for `p ≥ 1`; at `p = 0` the ring `ℚ` falls under the first case of (ii) and
uniqueness holds. Write "for `p ≥ 1`".

## Verified sound

**Counts.** Declarations read: 18 of 18, each compared with its elaborated type. README targets read:
7 sections (1.1, 1.5, 2.2, 3.3, 3.6, 4.4, 4.7) with all clauses, and the unit added to
AdicSpacesPartIV. Locators verified: 29 groups in the README; in this round the declarations named
for 12 further files of OAI26lib were found by name (`Noetherian.lean`: `DagFinite.daggerRing_of_ft`,
`DagFinite.flat_unit`; `Relation.lean`: `Match`, `Transition`, `Scalar`, `Cocycle`, `H1Surj`; `H1.lean`:
`h1`; `Split.lean`: `Triv`, `exists_triv`, `algebraize`, `pickCocy`, `split`; `H1Descend.lean`:
`transition`, `reflect`, `h1_descend`; `Unique.lean`: `FunctionOn`, `add`, `extend`, `wc_nil`,
`eq_zero_nil`, `eq_zero`, `split_unique`, `constant`, `universal`; `Discrepancy.lean`: `detect`,
`detect_weak`, `Theorem.weak_glue`, `Discrepancy`, `Sections`, `Primitive`, `exists_primitive`,
`realize`, `algebraize`; `MilnorPt.lean`: `at_ext_closed`, `glue_closed`, `exists_joint_quotient`;
`Point.lean`: `GoodTest`; `TanOver.lean`: `coord_tanMapPt`, `over_tanI`, `tan_p_mapOver`,
`tan_mapOver_tanI`; `FFree.lean`: `FFree`, `FFree.pid`; `Model.lean`: `Model`), and the statements of
`h1` (`DagFinite p R`, conclusion `H1Surj (WC p) s`), `h1_descend` (`DagFinite p K`, `WTest p R`, the
hypothesis at every dagger-finite `B`), `H1Surj`, `glue_closed`, `exists_joint_quotient` and
`universal` (`DagFinite p K`) agree with 1.1(c), 1.1(d), 1.1(b), 2.2(a) and 1.1(g). Stacks Tag 01Q3
(5) (Stacks line 1951) and OAI26TCD §13.3.1, Definition 13.10 (OAI26TCD lines 3399–3401) read again.
Checks tested: 28 (24 of the README, 4 of the unit). Sibling citations checked: 30 (table below).
Library declarations opened at the pins: 20.

**The question of round 1 on composite `p`, settled.** Both passes asked how the unit's route obtains
Noetherianity of `B†` "from the faithful flatness of the `p`-adic completion of `B` over it" without
assuming it. The library's `WeakCompletion/Noetherian.lean` (its module docstring and the lemmas
`stage`, `noetherian`; OAI26lib lines 11–29 and 111–168 of that file's extraction) does it for every
`p ∈ ℕ`: finitely many elements of `B†` lie in a Noetherian subring with the same quotients modulo
`pⁿ`, over which the completion is flat; the equational criterion gives flatness over the union `B†`;
`p` lies in the Jacobson radical, so the map is faithfully flat; and a ring with a faithfully flat
Noetherian algebra is Noetherian. The unit's sentence describes that route correctly and it is not
circular.

**Declarations of `Suggested.lean`.** No `variable`, `include` or `set_option`; every binder stands in
each signature. Context of all: `namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII`,
`noncomputable section`, `universe u`, `open CategoryTheory AlgebraicGeometry`, `open scoped MonObj`.

| declaration | binders that carry hypotheses | README | values compared |
| --- | --- | --- | --- |
| `Points`, `Points.map` | `K R T : Type u`, `[Algebra K R]`, `φ : R →ₐ[K] T` | Conventions | morphisms `Spec R → G` over `Spec K`; precomposition with `Spec φ` |
| `dualMap`, `scaleEps`, `evalEps` | `φ`; `r`; `a` with `ha : a * a = 0` | 2.2(b) | `x + yε ↦ φx + φy·ε`; `x + ryε` (`(inr r)² = 0`); `x + ya` |
| `TangentBasis` | `[GrpObj G]`, `I : Type u`, 7 fields, none `sorry` | 2.2(b) | additive, injective, reduces to `1`, onto the kernel of `fstHom`, natural, linear; the zero map fails `jet_injective` (for `I ≠ ∅`, `R ≠ 0`), a rescaling by a non-unit fails `exists_jet` |
| `TangentBasis.tiny`, `IsTrivialMod` | `ha`; all `K`-algebras `T : Type u` | 2.2(b), (c) | `G(ev_a)(jet v)`; `R/aR` lies in `Type u`, so equivalent to dying in `G(R/aR)` |
| `isTrivialMod_iff_exists_tiny`, `tiny_eq_tiny_iff` | `[IsCommMonObj G]`, `ha` | 2.2(c) | route recomputed for a group object of `Over (Spec K)`: `ker q = Ann(a)ε`, `ker f ∩ ker j = 0` |
| `IsWeaklyComplete`, `IsTestRing` | `p : ℕ` | Conventions | `p = 0`: every ring (`n = 1` gives `a ∈ (0)`; `x 0` is a sum); `p = 1`: only `0`; the empty product is allowed, the same class as adjoining `1` to `s`; agrees with the definition of AbelianDualityAndLiftingPartII §1.1(a) for `C` the image of `ℤ` |
| `IsArcLiftable` | `T P : Type u`, `IsWeaklyComplete p T`, `ker q ≤ span {p}` | 4.4(d) | agrees |
| `TangentBasis.IsWeakLog` | `x ^ p ^ (m + 1)`, `(p : T) ^ (2 * m + 2) = 0` | 4.4(a) | agrees |
| `exists_isWeakLog` | `Nat.Prime p`, `IsArcLiftable G p`, `IsTestRing p R`, `IsTrivialMod x ↑p` | 4.4(f) | route recomputed; the arc `(R[X])†` and the joint quotient stay in `Type u` and are `K`-algebras through `ι∘s` |
| `IsWeakLog.unique` | `IsTestRing p R`, every `p` | 4.4(f) | `(p : R) = 0`: `p ∣ vᵢ` gives `v = 0 = w`; `p` regular: `p^(m+1) ∣ v − w` for all `m` |
| `IsWeakLog.mul`, `IsWeakLog.map` | `[IsCommMonObj G]`; `φ : R →ₐ[K] T` | 4.4(f) | `(xy)ⁿ = xⁿyⁿ` needs commutativity, which is there |

**Headline theorems and padding.** Headlines: weak universality (1.1, 1.5), points near zero (2.2(c)),
the weak logarithm (4.4(f)). The second and third are stated; the first is named in the module
docstring as not statable (C01 is about the wording of its reason). One-tactic probe: none of the six
theorems follows by one tactic or one library lemma (`Points.map` and `TangentBasis.tiny` are this
file's, so even functoriality is not in the library). No `example`, `#check`, `True`, `sorry`'d data
or `lemma`.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions Check, `𝔾_m` over `ℤ/4`, `a = 2` | `v, w ∈ {0, 1}` | `1 + 2·1 = 3`; `(1+2v)(1+2w) = 1 + 2(v+w) + 4vw` | holds | none |
| normalisation, `4 ∈ 𝔾_m(ℤ_3)` | `m = 1, 2`; rescaled `3v` | `4³ = 64`, `4⁶ ≡ 46`, `4⁹ ≡ 46·64 = 2944 ≡ 28 (mod 81)`; `4⁹ ≡ 433`, `433² ≡ 136`, `136·433 ≡ 568 = 1 + 27·21 (mod 729)`; `log 4 ≡ 12 − 9·14 ≡ 12 − 18 ≡ 21 (mod 27)`; `1 + 9·9 ≡ 1 ≠ 28` | holds | none |
| 1.1 Checks | `p = 0`; `A = Spec K` | `A† ⊂ A/A × A × ⋯` is `A`; the only point is `0`, so `c = 0 = f` | hold | none |
| 1.1(a), every probe Taylor-good | a probe `P → A` | smooth over `K`; the zero section lifts; `P_k` connected (open onto `A_k`, connected fibres), smooth with a rational point | holds | none |
| 1.1(f) | `T/pᵐ` for a test ring `T` | `T/pᵐ` is weakly complete, not a test ring, so (i) is needed before (ii) | consistent | none |
| 1.5 route | steps (2), (4), (5), (6) | `1 = Σ a_j f_j` puts `Spec K₀` in the open locus; `P₀ ×_(K₀) K = P₀ ×_(A₀) A`; maps from `B`, `B₀`, `B₁` to `T` correspond; 1.1(c) asks nothing of `K`, 1.1(d) asks `K` dagger-finite (through CrystalsAndSyntomicWindows §1.2(h)(ii)), 1.1(e), (f) ask nothing | sound | none |
| 1.5 Checks | `𝔽_p(t)`; `ℤ_p[[t]]`; `ℚ` | every ring under `𝔽_p(t)` has `p = 0`; `𝔽_p[[t]]` uncountable; `p` a unit gives `R = 0` | hold | none |
| 2.2(a) | joint quotient; a local ring | kernel of `R → A ×_(C₀) B` is `ker f ∩ ker g`; lift `r + e`; two local maps agreeing modulo `I` and `J` with `I ∩ J = 0` agree | holds for every scheme | none |
| 2.2(b) laws | four ring identities | `ev_a∘(ε ↦ rε) = ev_(ar)`; `φ∘ev_a = ev_(φa)∘φ[ε]`; `ev_0 =` reduction; `ev_ε∘c′ : x + yε′ ↦ x + yε` | hold | none |
| 2.2(c) | `a = 0`; `𝔾_a`; `ℤ/4`; `ℤ/8`, `a = 2` | `q(ε) = (0, a)` forces `k(a) = 0`; `(ℤ/8)^×` of type `ℤ/2 × ℤ/2`, `2ℤ/8` cyclic of order 4 | both directions hold; `a² = 0` needed | none |
| 2.2(d) | `a = p·b`; induction | `a² = (pa)·b`; `φ(a)·p·v = φ(pa)·v = 0`; `ε ↦ φ(a)φ(ε) = 0` | holds | none |
| 2.2(e) | `d = 1`; `ℤ[y]/(2y)`, `𝔾_a`, `d = 2` | zero ring; `2φ(y) = 0`, `y ≠ 0` in `𝔽₂[y]` | (iv) needs regularity, as stated | none |
| 2.2(f) | `𝔾_m`, `ℤ[[t]]`, `x = 1 + dt`, `v = t` | `e_δ(d²) = d²`; `tiny_d(εu) = tiny_(dε)(u) = tiny_ε(du) = jet(du)`; `d/(1+dt) − d = −d²t/(1+dt)` | holds | none |
| 3.3(c) | `R` Noetherian, `p ∈ J(R)`, `R/pR` a principal ideal domain | finite flat is projective; a lifted basis is onto by Nakayama; the kernel `N` has `N = pN`, so `N = 0` | holds | none |
| 3.6 | `K = 0`; a field; an infinite basis | both sides hold; free; base change to a residue field forces `n` elements | holds | none |
| 4.4(b)(i), 4.7(i) | `(p, m, l) = (2,1,2), (2,3,4), (3,2,3), (2,2,3), (6,4,4), (6,4,5), (4,2,3), (0,2,3), (0,0,1)`; `ℤ` with `(3,1,2)` | `2∣2`; `4∣8`; `3∣9`; `3 = 1 − 2·(−1)`; `4∣1296`; `5` a unit away from `2, 3`; `−3 = 1 − 4`; `3∣0`; `1∣1`; `2∤3` in `ℤ`; `ord_q(l₁) ≤ log₂(m+1) ≤ m` at `m = 0, 1, 2, 3` | holds; Jacobson radical needed | none |
| 4.4(b)(ii), 4.4(c) | `ℤ_p`, `z = X²`; `S = (R[X])†` | `L(2X) = p`, `p·p = p²`; `S = R[X] + pⁿS`, so two additive maps to a separated ring agreeing on `R[X]` agree | holds | none |
| 4.4(e) | `d = p·t` | `ρ(d) = p²`, `λ(d) = 0`, `ker q ⊂ dS ⊂ pS` | holds | none |
| 4.4(f) existence | the chain | `e·vᵢ − e(ρwᵢ − λwᵢ) = e·p·d·L(u)`; cancel the regular `e`; `d ∣ λ(wᵢ)` | holds | none |
| 4.4(f) uniqueness, 4.7(ii) | `p = 0`; `ℚ` with `p ≥ 1`; `ℤ/4` at `2` | `0 ∣ v` gives `v = 0`; only `T = 0`; `1 + 2^(m+1)·2 = 1` in `ℤ/4` for `v = 2` | hypotheses needed, as stated | N02 |
| 4.4(g) | (i) with `D = p^(m+1)`; (ii) `a = ε` | `tiny_(φa)(Dφv) = tiny_(Dφa)(φv) = tiny_D(φa·φv)`; `ε·(c∘v) = εv` | holds | none |
| Comparison | `n = 2`; `n ≥ 3`; `p = 3`, `e` arbitrary | `(n−2)(m+2) + 2 − ord_p(n)`: `2`; `≥ 2n − 2 − ord_p(n) > 0`; `e > e/2` | holds for odd `p` | none |
| torsion Check | `−1 ∈ 𝔾_m(ℤ₂)` | `(−1)^(2^(m+1)) = 1 = tiny_d(0)` | holds | none |
| unit F1.19 (i) from (iii) | `H⁰`, `H¹` | natural functions on weakly complete points of an affine `U` are `O(U)†` (Yoneda with the extension property); surjectivity on `H⁰`, `H¹` gives the two clauses | holds | none |
| unit F1.19 Checks | `ι` a point; `ℙ¹_R`; `p = 0`; `p = 1` | `R′ = R′†`; kernel the constants, onto by the two projectors; `A† = A`; `A† = 0` | hold | none |

**Supplier citations.** The family's four suppliers were read at the heads of their packages
(AbelianDualityAndLifting 3cd0646, AbelianDualityAndLiftingPartII 01471a9, CrystalsAndSyntomicWindows
f5e8ba6, CrystalsAndSyntomicWindowsPartII e5b8db3); the others on the roadmap repository's main.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | AbelianDualityAndLifting 1.1 | yes, package | yes | groups over a base; projective abelian schemes |
| 1.1 | AbelianDualityAndLiftingPartII 1.1 | yes, package | yes | (a)(iii): `R′†` dagger-finite for every `p` |
| 1.1 | AbelianDualityAndLiftingPartII 1.2 | yes, package | yes | (b), (c): the three clauses of universality for a class, as restated in 1.1 |
| 1.1 | CrystalsAndSyntomicWindows 1.2 | yes, package | yes | (d) testers, no hypothesis on `K`; (h)(i), (ii), `K` dagger-finite in (ii); (i) |
| 1.1 | SchemeAndStackFoundations §0.8 | yes, main | yes | `rational_point_component` |
| 1.1 | SchemeAndStackFoundations Layer 4 (Jouanolou's device) | as the unit of the CrystalsAndSyntomicWindows package (`additions.json` there) | yes | not on main yet |
| 1.1 | AdicSpacesPartIV Layer F1 (Čech cochains) | this package's unit | yes | (i), with (ii) as Tau Ceti's |
| 1.1 | AdicSpacesPartIV Layer F1 (relative weak completeness) | as the unit of the AbelianDualityAndLiftingPartII package | yes | clause (a): `W/pⁿW ≅ A/pⁿA` |
| 1.5 | AbelianDualityAndLifting 1.1 | yes | yes | |
| 1.5 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | (a)(i): rings with `p = 0`, complete rings; dagger-finite rings |
| 1.5 | AdicSpacesPartIV Layer F1 (relative weak completeness) | as above | yes | clause (a): extension of `s₀`; `B†/pB† = B/pB` |
| 1.5 | CrystalsAndSyntomicWindows 1.2 | yes | yes | (d) |
| 1.5 | SchemeAndStackFoundations §§0.8 and 0.9 | yes, main | yes | `flat_proper_fibre_loci`; `finite_presentation_limits` with smooth, proper, closed immersion |
| 2.2 | AbelianDualityAndLifting 1.1 | yes | yes | tangent modules through dual numbers |
| 2.2 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (g): tangent bases, natural `R`-linear isomorphisms |
| 2.2 | CrystalsAndSyntomicWindowsPartII 1.1 | yes, package | yes | (c)–(e): `dlog_D = G(edge_D) − G(edge_0)`; `D∘s = 0` is "fixes `s`"; `x⁻¹Dx` on `𝔾_m` |
| 2.2 | NeronModelsAndSemistableAbelianVarietiesPartII §1.1 | yes, main | yes | finite pinching for `B → C` onto, `A′ → C` finite; unique map from a Ferrand square |
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | yes, main | yes | the name only |
| 3.3 | AbelianDualityAndLiftingPartII 1.1 | yes | yes | (b) reductions; (d) principal ideal domains |
| 3.3 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | (c) |
| 3.3 | AbelianDualityAndLiftingPartII 3.5 | yes | yes | (e): the fields 3.3(c) lists are fields there |
| 3.3 | AdicSpacesPartIV Layer F1 (relative weak completeness) | as above | yes | clauses (b), (c) |
| 3.3 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (a), (e), (f), (g) |
| 3.6 | CrystalsAndSyntomicWindows 2.3 | yes | yes | (f); (g): a finite basis at the identity extends, for `G` smooth |
| 3.6 | AbelianDualityAndLiftingPartII 1.2 | yes | yes | |
| 4.4 | AbelianDualityAndLifting 1.1; AbelianDualityAndLiftingPartII 1.1 | yes | yes | (a)(i) for `O` in the Comparison |
| 4.4 | AdicSpacesPartIV Layer F1 (relative weak completeness) | as above | yes | clause (a): `1 − pa` a unit; `p` regular on `W`; `W/pⁿW` |
| 4.4 | CrystalsAndSyntomicWindows 1.2, 1.6, 2.3, 1.1 | yes | yes | (i): kernel in the radical of `pR`, total spaces included; 1.6: derivations with `d(C) ⊂ C`, every `p`; (g); 1.1(e), (f) |
| 4.4 | CrystalsAndSyntomicWindowsPartII 1.1; HeightsRationalPointsAndObstructions §§1.15b and 1.16 | yes | yes | charts on `(𝔪^r)^g`; `r > e/(p−1)`; denominators dividing `n` |
| 4.7 | AbelianDualityAndLiftingPartII 1.1; AdicSpacesPartIV Layer F1 (relative weak completeness) | yes | yes | separation by definition; Jacobson radical by clause (a) |

**Library declarations at the pins.** Mathlib: `DualNumber.lift`, `TrivSqZeroExt.fstHom`,
`TrivSqZeroExt.inlAlgHom`, `Ring.jacobson`, `CategoryTheory.Hom.commGroup`,
`AdicCompletion.flat_of_isNoetherian`. Tau Ceti:
`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology`,
`AlgebraicGeometry.Scheme.Modules.subsingleton_cohomologyOn_succ_of_isAffineOpen`,
`TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.HopfAlgebra.congruenceQuotientEquiv`,
`TauCeti.HopfAlgebra.congruenceCotangentHom`,
`TauCeti.HopfAlgebra.pow_pow_mem_congruenceSubgroup_pow_succ` (`(p : R) ∈ I`, conclusion at
`I ^ (n + 1)`), `TauCeti.IsTestRing`, `TauCeti.Dagger.weakCompletion.quotientPowEquiv`,
`TauCeti.Dagger.weakCompletion.quotientAlgEquiv`, `TauCeti.Dagger.weakCompletion.algHom_ext`,
`AdicCompletion.faithfullyFlat_of_le_jacobson`,
`AlgebraicGeometry.Proj.eventually_exists_epi_free_tensor_twistingSheaf`,
`TauCeti.SymmetricAlgebra.LaurentCech.isZero_homology`,
`TauCeti.SymmetricAlgebra.LaurentCech.topHomologyIso`. No pinned declaration states 2.2(c) or 4.4(f)
for groups that are not affine, and none states a vector extension or a cocycle splitting.

**The supplier addition.** AdicSpacesPartIV on main ends Layer F1 at §F1.18 and names no F1.19, so the
unit takes the next free id, in the form of §F1.18; the layer string of `additions.json` is the
supplier's heading; no record line, no gap; its one source is cited with the locator this README
gives.

**Policy.** The pull request changes only this package's folder. No pull-request number, process
narrative, machine path or extraction line number in the README, the unit or the Lean file.

**Dependency check.**

```
depcheck: 161 roadmaps, 1041 edges, 0 problem(s)
```

**Section check.**

```
sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Settled earlier and not raised again.** The unsigned form of the family citations on the *Needs:*
lines (the earlier repair found the signed form refused while those roadmaps cannot be read from main,
and left it to the port); I could not show that reason wrong, and the six edges among this roadmap's
own sections are the right ones.

**Ownership.** Searched by object on main and in the open roadmaps: tiny points, weak logarithm,
probes of abelian schemes, weak universality have no other owner; congruence subgroups, Ferrand
pushouts, the formal logarithm and weak completions are cited from their owners.

**Fidelity to the filed text** (board issue 45403). Compared again section by section: the preamble
(scope, statuses, owned elsewhere, notation), §1 with (a)–(g), its addition and Check, §2 (a)–(f) with
its Check, §3 (a)–(d), §4 (a)–(g) with the Comparison, the manuscript contact and Check, and "Why it
matters". Every statement and status is carried. Carried as citations of their owners, as the earlier
repairs record: the facts on dagger rings (now clause (a) of the unit AbelianDualityAndLiftingPartII
adds), the extension of derivations (CrystalsAndSyntomicWindows §1.6), Jouanolou's device, and the
place of the addition (end of Layer F1). 1.5, 3.6 and 4.7 are added targets beside 1.1, 3.3 and 4.4.

Filed text: 4 sections and the preamble compared; departures: none

## Not verifiable

- Elaboration: no Lean was run in this pass. The elaborated types were read as recorded for this
  head and compared with the source of each signature.
- The unit on Jouanolou's device was not opened as text; only its record in the
  CrystalsAndSyntomicWindows package (title, layer) and the use of it in that package's §1.2(i), (j)
  were read. The contract's summary of it agrees with that use.
- OAI26lib files still not opened: `Assembly/BirchSwinnertonDyer.lean` (the closed term), the files
  `MilnorLocal`, `MilnorAffine`, `MilnorNear`, `Milnor`, the files behind clause (iii) of the unit
  (`ProjectiveComparison.lean` to `TwistAcyclic.lean`, the `Scaling` files, `Geo/Cx/Basic.lean`), and
  `Geo/Proj/BaseChange.lean`, `Geo/Point/Yoneda.lean`, `AffineLift.lean`, `WeakRing.lean`.
- The Downstream consumers lines for CrystalsAndSyntomicWindowsPartV and
  FunctionFieldLeadingTermsPartIV (targets only on the board, no text to compare) and the Summary's
  sentence on DivisorClassesOnSurfacesOverFiniteFields. The lines for Parts IV and VI agree with the
  citations in those packages.
- Whether weak universality becomes statable by adding a structure for vector extensions with
  coordinates and predicates for normalised cocycles and splittings on `Points` was not tested, since
  that needs elaboration (C01 gives what the pins have).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` parallels `tiny_eq_iff`, `exists_tiny`, `ArcLiftable`, `HasLog`, `exists_log` of github.com/openai/math (`CrystallineCohomology/TinyExact.lean`, `Interpolate.lean`, `HasLog.lean`; Apache-2.0), on Mathlib carriers and under other names.
- 1.5, 3.6, 4.7 and the Comparison of 4.4 are not in the collection; their only source is the route written in the README. Each was recomputed here.
- Merge order: CrystalsAndSyntomicWindowsPartVI stands before this roadmap in `merge-order/ORDER.txt`, and its package cites this roadmap's §1 and its convention of good test rings.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8d7c95870ccc1021926ba5fdc6ce0ae76ddea483", "job": "RT-CrystalsAndSyntomicWindowsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
