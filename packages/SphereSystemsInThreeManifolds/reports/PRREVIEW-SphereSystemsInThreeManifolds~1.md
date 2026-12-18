# Review of SphereSystemsInThreeManifolds (pull request #7149 at 12cd179)
**Verdict:** needs changes

**Summary.** Changes are needed: six findings, two of them P1. First, `M_n` is defined without orientability (in the Conventions and in the Lean predicate `IsSumOfS1S2`), so it also admits the non-orientable S²-bundle over S¹. That makes 1.3's "`M_{n,s}` is orientable" false and stretches three Lean headlines beyond what their sources cover. Second, the route to Laudenbach's theorem (4.3) is circular: it needs Hatcher's normal form (4.2), and Hatcher's §1 proves normal form using Laudenbach's theorem. The four P2 findings are: CerfTheory §6.2 and 4.3 are made to supply each other; marked graphs are owned both here and by TrainTracks §4.3; Hatcher's contraction route in 6.2 is claimed for every `s` but works only for `s ≤ 1`; and 8.4's route asserts a false vanishing of `E¹`. There are twelve small corrections (mostly locators and needs lines) and two format notes. The human reviewers have two facts to note about neighbouring roadmaps.

## R01 (P1) — The model manifold `M_n` is not required to be orientable, so it also covers connected sums of the non-orientable S²-bundle over S¹

As written, the defined class is larger than the one the sources treat, so a stated target is false and three Lean headlines claim more than any cited proof gives. The Conventions (line 98) present `M_n` as an iterated connected sum of `n` prime summands that are not irreducible, "(each is `S¹ × S²` by GeometricTopology §8.2)". `IsSumOfS1S2` in `Suggested.lean` (lines 142–149) does the same. But GeometricTopology §8.2 proves "the only non-irreducible prime is `S¹ × S²`" only for closed *orientable* manifolds. The twisted bundle `S¹ ×̃ S²` is closed and prime, and it is not irreducible, since its fibre sphere bounds no ball. Neither `TauCeti.IsPrimeManifold` nor `TauCeti.IsIteratedConnectedSum` (`TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`, lines 217–225 and 277–285 at the pin) mentions orientability.

So for `n = 1` the class contains `S¹ ×̃ S²`, and the first item of 1.3 (line 212, "`M_{n,s}` is orientable") is false. `laudenbach_isotopic_of_homotopic`, `laudenbach_system_isotopic` and `contractibleSpace_sphereComplex` are then asserted for `#ₙ(S¹ ×̃ S²)`, which none of the cited sources treat. Brendle–Broaddus–Putman, Hatcher and Hatcher–Vogtmann work with oriented or orientable `M_{n,s}`, and Laudenbach (Astérisque 12, footnote to Théorème III.4.3, p. 80) records that twisted summands change the statement. The three theorems about ρ are merely vacuous there, since they take an orientation. The smallest repair is to require orientable summands, or an orientable `M_n`, in the Conventions. In Lean, add `Orientable (𝓡 3) (P i)` to the summand conditions of `IsSumOfS1S2` (this elaborates at the pins) and correct its docstring.

## R02 (P1) — The route to Laudenbach's theorem in 4.3 is circular: the normal form of 4.2 that it rests on is proved in Hatcher's §1 using Laudenbach's theorem

An implementer of 4.3 has to prove 4.2's existence statement first, and the cited proof of that statement uses 4.3. 4.2 (line 547) states that every sphere is isotopic to one in normal form, cites Hatcher 1995 §1 and gives no route. Hatcher's proof of Proposition 1.1 (p. 44) ends by producing "a new sphere system S′ homotopic and therefore isotopic to S", which is Laudenbach's theorem. His Remark after Proposition 1.2 (pp. 46–47) says that only one special case is used: passing one nested family of tubes through another. He reduces that case to the light-bulb trick by Laudenbach's induction in Ann. of Math. 97, pp. 71–73. The route of 4.3 (lines 585–587) then derives Laudenbach's theorem from 4.2. The uniqueness half of 4.2 is unaffected: Hatcher's argument for Proposition 1.2 works from the homology class of the lift.

The repair is to make the tube-passing statement a target of 4.2. It says that a homotopy of a sphere system which passes one nested family of tubes through another is realized by an isotopy (Hatcher 1995, Remark after Proposition 1.2, and the Laudenbach pages it cites). The existence route then uses this target instead of 4.3. Alternatively, route 4.3 through Laudenbach's own proof (Astérisque 12, Chapter III, §§2–3) rather than through normal form.

## R03 (P2) — This roadmap and CerfTheory are made to supply each other

CerfTheory precedes this roadmap in the merge order and is on main, so it cannot cite 4.3. Yet 4.3 (lines 580–583) and the Scope bullet (lines 1159–1161) declare that one step of CerfTheory §6.2's route, that homotopic essential sphere systems of `#ₖ(S¹ × S²)` are isotopic, "is the one proved here". Meanwhile 5.1, 5.2 and 5.4 consume CerfTheory §6.2; in particular 5.4's exactness in the middle is CerfTheory §6.2's Laudenbach theorem. On main, CerfTheory §6.2 states that theorem with this step in its route ("homotopic sphere systems in `M_k` are isotopic"), and no owner of the step appears in its needs (CerfTheory §§4.2, 5.3, 6.1; GeometricTopology; AutomorphismsOfFreeGroups). So the twist theorem this roadmap consumes cannot be finished before this roadmap's 4.3. That is a cycle between the two roadmaps, which the single direction of supply excludes.

The cleaner repair moves the closed case down. Add it as a supplier addition at the end of CerfTheory's Layer 6: homotopic sphere systems of `M_k`, with no member bounding a ball and no two members parallel, are isotopic (Laudenbach, Astérisque 12, Théorème III.1.3 and Lemme V.4.2). 4.3 then cites that addition for `s = 0`. The alternative is to prove 5.4's exactness in the middle here, from 4.3, 5.1 and CerfTheory §§4.2 and 5.3, along Brendle–Broaddus–Putman §2 (Theorems 2.3 and 2.4, Lemma 2.5). CerfTheory §6.2 would then be cited only for the twist and the Nielsen realizations, but Laudenbach's theorem would be stated twice. In either case the sentence saying that CerfTheory's step is proved here should go, from the README and from the description.

## R04 (P2) — Marked graphs have two owners: 7.1 here and TrainTracks §4.3

Two roadmaps define the same object: a finite connected Serre graph with a vertex and an isomorphism from the free group onto its `PathGroup`. One of them will therefore restate the other. At its head, TrainTracks §4.3 defines marked graphs and its scope lists them as owned there. 7.1 here defines them too (line 810), "with the same shape so that one definition serves both when that roadmap lands" (line 1173). TrainTracks is not earlier in the merge order, so 7.1 cannot cite it. The repair is to settle one owner by merge order. As things stand that owner is 7.1: the Scope bullet would then say so and drop the sentence that defers to TrainTracks. If TrainTracks is to merge first, 7.1 cites TrainTracks §4.3 instead and names it as a dependency.

## R05 (P2) — The contraction route of 6.2 is stated for every `M_{n,s}`, but Hatcher's flow works only for `s ≤ 1`

An implementer who follows this route for `s ≥ 2` finds no contraction. The README route (lines 781–786) claims a deformation retraction of `|S(M)|` onto the star of `Σ` with no condition on `s`. In the proof of Theorem 2.1 (Hatcher 1995, p. 49), it is the hypothesis `s ≤ 1` that guarantees the surgery flow does not delete every sphere. For `s ≥ 2` every sphere can become boundary-parallel, and the path then leaves `S(M)`. Hatcher obtains `s ≥ 2` from Lemma 2.2 instead: if `S(M_{n,s})` is contractible for some `s ≥ 1`, so is `S(M_{n,s+1})`, by induction through the stars of the spheres that split off a 3-punctured sphere. (For `SS(M)` the flow does work for every `s`, Hatcher–Vogtmann 2004 §3.) The repair is to restrict the flow to `s ≤ 1` and add Lemma 2.2 as a step of the route.

## R06 (P2) — The route of 8.4's Theorem says `E¹` vanishes below row `i`; it is `E²` that vanishes

The sentence is false, and the argument it supports actually needs the homology of the rows. `E¹_{p,q} = ⊕ H_q(stabilizer)` contains `H₀ = ℤ` in every column. With constant coefficients, the `q`-th row of `E¹` is the chain complex of `U_∞/Γ_∞` with coefficients `H_q(Γ_∞)`, and its homology `E²` vanishes because the quotient is acyclic. Line 1071 nevertheless reads "so `E¹` vanishes there". The same slip occurs in the source (Hatcher–Vogtmann–Wahl, proof of the Theorem, p. 6). The repair is "so `E²` vanishes there"; the conclusion about `d¹` is unchanged.

## C01 — Several locators point at the wrong place

- 7.1 (line 817) cites Culler–Vogtmann §6 for the spine. Their spine `K` is defined in §1.1, from marked graphs without separating edges, which is not the full poset of 7.1. §6 proves that `K` is contractible (Corollary 6.1.2).
- 7.2 (line 855) cites Culler–Vogtmann §2, "The star of a rose", for the topology. They topologise `X_n` by length functions in §0 and describe the open simplices in §1.1.
- 7.4 (line 898) cites the "Theorem in §6". The Theorem is stated in §0; §6 contains Theorem 6.1.1 and Corollary 6.1.2.
- 5.3 (line 681) cites Brendle–Broaddus–Putman §§2–3 for the class of `c_S`. That is their Lemma 5.1 in §5, together with §4's derivative crossed homomorphism. Line 684 cites Lemma 5.1 for the module structure, which is their Corollary 5.2 and Theorem A.
- 4.3 (line 569) cites Théorème III.1.3 for isotopy *as maps*. III.1.3 is the unparametrized statement; the parametrized one is III.1.4, first case.

## C02 — The 5.4 route does not show that the stabilizer of the framing class maps onto `Out(F_n)`

"5.3's free action" (line 706) shows only that the stabilizer meets `Twist(M_n)` trivially. That every class of `Out(F_n)` has a representative fixing `[σ₀]` is Brendle–Broaddus–Putman Lemma 6.1 and Corollary 6.2: the kernel of the twisting crossed homomorphism fixes `[σ₀]`, by a degree argument in `[M_n, S³] ≅ ℤ`. Add it to 5.3's targets or name it in the route.

## C03 — `L_n` and `L_{n,s}` name different objects, and `A_{n,s}` is introduced as a spine

7.1 (line 820) calls the spine of Auter space `L_n`, which is contractible. 8.1 uses `L_{n,s}` for Hatcher–Vogtmann's subspace of graphs with a loop at the base vertex, which is only `(n − 3)/2`-connected. So `L_{n,1}` is not `L_n`. In addition, line 822 lists `A_{n,s}` among the spines, while 7.3, 7.4 and 8.1 use it as the space of thorned metric graphs. Renaming one of the two `L`s and saying that `A_{n,s}` is the space would fix both.

## C04 — 8.1's needs line omits 6.2 and 7.3

The degree theorem and Theorem 2 use the contractibility of `A_{n,s}` for every `s` (Hatcher–Vogtmann 2004 §§3–5). That is 6.2 with 7.3, since 7.4 states it only for `A_{n,1}`. Line 950 lists §§7.1, 7.2 and 7.4 only.

## C05 — The definition of an enveloping sphere (8.2, line 960) cuts the wrong manifold

Read literally it is empty for a nonempty system: a punctured ball cannot contain a nonseparating member of `S` together with both its sides. In Hatcher–Vogtmann 2004 §6, `S_e` separates `M_{n,s}` cut along `S`, and one piece is a punctured ball bounded by `S_e`, `∂₀` and the `S_i^±`. Say "separating `M_{n,s}` cut along `S`".

## C06 — 8.3 restates CohomologyOfGroups §3.2

CohomologyOfGroups §3.2 already states `E¹_{p,q} = ⊕ H_q(G_σ, k_σ ⊗ M)`, with `d¹` through Shapiro's lemma, for any monomial complex. That covers the augmented cellular chains of a Δ-complex whose cell stabilizers fix their cells (trivial `k_σ`). Cite it for the `E¹` page and keep as this section's own only the vanishing of `E^∞` and the reading of the rows. Correct "the orbit spectral sequence of a simplicial action" (line 1032) accordingly.

## C07 — The module docstring of `Suggested.lean` is silent about Singer's theorem (3.4)

The docstring names the geometric and relative sum graphs as not stated, but does not mention 3.4. A carrier exists at the pin (`TauCeti.handlebody`, `TauCeti/LowDimTopology/Handlebody/Basic.lean`). Say what meridian systems still lack, or state the theorem.

## C08 — A thin subgraph of 2.1 cannot "meet" fat vertices

Line 288 requires every endpoint of a thin subgraph's edges to be thin, which makes "rel the fat vertices it meets" (line 301) empty. Calegari–Freedman–Walker's thin subgraph (after Definition 3.11) allows edges with fat endpoints. Choose one reading; theirs makes the separate valence-one generator unnecessary.

## C09 — The route of 5.5 fails at `n = 1`, `s = 1`

The step from `s = 0` to `s = 1` (line 734) needs `F_n → Aut(F_n)` to be injective in the graph row. That fails for `n = 1`: `F₁ = ℤ` is abelian, so every inner automorphism is trivial. Hatcher–Vogtmann take `s ≤ 1` from Laudenbach instead. Treat `Γ_{1,1} ≅ ℤ/2` directly, or cite Laudenbach for `s ≤ 1`.

## C10 — The description omits suppliers and repeats R03's claim

"It builds on GeometricTopology …, Poincare3D …, CerfTheory §6.2 …, AutomorphismsOfFreeGroups and FreeGroupsAndLimitGroups" leaves out several suppliers:

- AlgebraicTopology §§8.3, 8.5 and 8.13;
- FinitenessAndDualityOfGroups §§2.2, 2.3, 4.1 and 5.2;
- CohomologyOfGroups §§3.1 and 3.2;
- CerfTheory §§4.2 and 5.3.

The clause "supplies the closed `#ₖ(S¹ × S²)` homotopy-implies-isotopy step that CerfTheory §6.2's route uses" changes with R03.

## C11 — The named downstream consumer does not exist

PositivityOfUniversalPairings (lines 55–57 and 1126–1130) is not on main, is not in any open pull request and is not on the board; another open roadmap also names it only as planned. Describe the use (Calegari–Freedman–Walker's complexity `c₂`) without naming a roadmap that does not exist, or name it once it does.

## C12 — The connectivity convention misreads the low degrees

As written (line 126), every space is `(−1)`-connected, the empty one included. The Check of 8.2 (line 1009), however, reads `(−1)`-connected as nonempty, and `(n − 3)/2` is a half-integer for even `n`. Say that `k`-connected includes nonempty for `k ≥ −1`, and that a fractional bound means its floor.

## N01 — Pull-request numbers and time narrative in the README

- "the open TrainTracks roadmap (TauCetiRoadmap pull request 6809 …)" (lines 810, 1133, 1171);
- "pull request 4019" (line 1162);
- "when that roadmap lands" (line 1173);
- Mathlib "pull requests 44028 … and 44611 … when they land" (lines 112–115).

Cite by name and section, and timelessly.

## N02 — References

Gluck is cited in 5.4's Check (line 711) but is missing from the References, and Baumslag–Taylor (line 913) is cited without a theorem or page.

## Questions for the author

- 7.2 claims that the map from `CV_n` to `ℝ^C` is a homeomorphism onto its image for the weak topology of the open simplices, citing Culler–Morgan §3. I could not read Culler–Morgan. Culler–Vogtmann define the topology through this embedding (§0). Which result shows that it agrees with the weak topology?

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 separation criterion | `ℝP³ # ℝP³`; `S¹ × S²` | `H₁(;ℤ/2) = (ℤ/2)²`, `H₂(;ℤ) = 0`: all separate; core nonseparating, cut `S²×I`, capped `S³` | holds | none |
| 1.2 pieces, labels | empty system; member bounding ball | one piece `M`, label `M`; innermost piece punctured ball, label `S³` | holds | none |
| 1.3 maximal systems | `M_{2,0}`, `M_{0,4}`, `M_{1,1}`, `M_{1,0}` | `2k+s = 3p`, `k−p+1 = n`: (k,p) = (3,2), (1,1), (1,1); `M_{1,0}` one sphere, excluded | holds | none |
| 1.3 orientability | summand `S¹ ×̃ S²`, `n = 1` | prime, not irreducible, non-orientable; Tau Ceti predicates carry no orientability | fails | R01 |
| 1.4 Check | parallel copy meeting core once | `E∪A₁` bounds ball, `E∪A₂` parallel to core; circles drop by one | holds | none |
| 2.1 equivalence | theta vs rose; loop | (V,E) (2,3)→(1,2), `E−V = 1` both; loop contraction would drop `b₁` 1→0 | holds | none |
| 2.1 thin subgraph | edge `P–t`, `P` fat | README forbids fat endpoints; CFW allows; "rel fat vertices" empty | wording | C08 |
| 2.2 Check | regular edge thin half `t`–fat regular `v` | merged label `v` minus a ball, a fat half label; rule excludes it | holds | none |
| 2.3 Lemma 3.14 | `S¹×S²` core; core + parallel | 1 thin vertex, 1 loop: `b₁=1, r=0, s=1`; two vertices, two edges → one contraction | holds | none |
| 3.2 (CFW Thm 3.13) | `#₂(S¹×S²)`: rose, theta, barbell | `b₁ = 2` each; maximal system of 4-punctured `S³` has 1 sphere, so `A`, `D` meet | holds | none |
| 3.3 (CFW Thm 3.16) | decorations | CFW compares relative graphs without boundary curves; 2.2 forgets them | holds | none |
| 3.4 Check | genus 2, slide `D₁` over `D₂` | dual `x₂` crosses `D₁′` once; new dual `x₂x₁^{±1}` | holds | none |
| 4.1, `nullhomotopic_iff_boundsBall` | `S³`; `S¹×S²` core | all spheres of `S³` bound balls, null-homotopic; core class `1 ∈ π₂ = ℤ`, bounds none | holds | none |
| 4.2 existence | Hatcher Prop. 1.1 proof, p. 44 | uses "homotopic and therefore isotopic", i.e. 4.3 | circular | R02 |
| 4.3 Check 2 | small `f`, `f∘r` in `S¹×S²` | `Φ₁(B) = B`; `Φ₁|∂B = f r f⁻¹` reverses, `Φ₁` preserves orientation | holds | none |
| 4.3 Check 3 | `#₂`, `(A,B)`, `(A,B′)` | `Φ₁` swaps `X`, `Y`, induces `x₁↔x₂`, not inner | holds | none |
| `laudenbach_isotopic_of_homotopic` | `S³`; `S¹ ×̃ S²` | `S³`: hypothesis `¬BoundsBall` never holds; twisted case admitted, outside sources | overclaim | R01 |
| 5.1 twists | `S` bounding a ball; `S³` | product over boundary of `D³₀` trivial ⇒ `τ_S = 1`; `Twist(S³) = 1` | holds | none |
| 5.2 Check | `(θ̄, r(x))` | determinant `(−1)(−1) = +1` | holds | none |
| 5.4, kernel and splitting | `n = 0`, `n = 1` | `Mod⁺(S³) = 1`, kernel `(ℤ/2)⁰`; `ℤ/2×ℤ/2 → ℤ/2`, kernel `ℤ/2`; BBP Thm A for every `[σ₀]` | holds | none |
| 5.4 Check, framing | `A = (u,v) ∈ SO(4)` | `A(q·e) = (Aq)(v e v̄)`: change by constant `R_v`, homotopic framing | holds | none |
| 5.5 `Γ ≅ G` | `(0,s)`; `(1,1)` | `Γ_{0,s} = 1` (BBP Lemma 2.5) = `F₀^{s−1}⋊1`; route needs `Z(F₁) = 1`, but `Z(ℤ) = ℤ` | route gap | C09 |
| 6.1 Check | `M_{0,4}` | 3 vertices (12∣34, 13∣24, 14∣23), no edge; `3·0−4+4 = 0`; not contractible | holds | none |
| `contractibleSpace_sphereComplex` | `S¹×S²`; `#₂(S¹ ×̃ S²)` | one vertex, contractible; twisted sum admitted, no source | overclaim | R01 |
| 6.2 route | `s = 2` | Hatcher p. 49: the flow may delete every sphere for `s ≥ 2`; Lemma 2.2 needed | false for `s ≥ 2` | R05 |
| 7.1 bounds | valence ≥ 3; based graphs | `V ≤ 2n−2`, `E ≤ 3n−3`; based `V ≤ 2n−1`, `E ≤ 3n−2`; dimensions `2n−3`, `2n−2` | holds | none |
| 7.2 Check | rose (½, ½), `y↦b` vs `y↦ab` | `ℓ[y]` = ½ vs 1 | holds | none |
| 7.4 Check | `K₂`, `−I` | tree; inversion realized by reversing all edges of rose, theta, barbell | holds | none |
| 7.5 vcd | `n = 1, 2`; transvections | `∏ αᵢβᵢ⁻¹` = conjugation by `x₁`; rank `2n−2` in Aut, `2n−3` in Out; `vcd Aut(ℤ) = 0` | holds | none |
| 8.1 Check | theta, base trivalent | `2n+s−1−|v₀| = 4+0−3 = 1`; `1 < 2/2` false, no loop | holds | none |
| 8.2 connectivity | `Y_{1,s}`, `s ≤ 1`; HV Thm 3, Prop. 2 | single vertex, `n−2 = −1`; ranges `n−2`, `(n−3)/2` match | holds | none |
| 8.2 enveloping sphere | literal reading | punctured ball containing nonseparating `S_i` would make `S_i` separate `M` | wording | C05 |
| 8.3 relations | `α = βμ²`, `α = ημ` | HV 2004 §2, Fig. 1; HVW p. 2 | holds | none |
| 8.4 route | `E¹` below row `i` | `E¹_{p,0} ⊇ H₀(stab) = ℤ ≠ 0`; `E²` vanishes | false sentence | R06 |
| 8.5, `autFreeGroup_homology_stable` | `i = 0, 1` | `i=0`: `n ≥ 2`, `ℤ → ℤ` identity; `i=1`: `(ℤ/2)² → ℤ/2` at `n=2`, outside range; iso from `n=4` | holds | none |
| 8.6, `autToOut_homology_bijective` | `i = 0, 1`; HV Cor. 1 | `i=1`: `n ≥ 6`, `ℤ/2` both; β iso for `n−1 ≥ 2i+3` gives `n ≥ 2i+4` | holds | none |
| `sumGraphEquiv_iff_of_connected` | empty graph; theta vs rose | `Connected` requires nonempty vertices; `E−V = 1` both, equivalent | holds | none |
| `SumGraphEquiv.invariants` | one thin contraction | `#V`, `#GeomEdge` each −1; merged vertex keeps source label, fat counts unchanged | holds | none |
| `IsSumOfS1S2` | `P = S¹ ×̃ S²` | satisfies `IsPrimeManifold ∧ ¬IsSphereBoundsBall`; docstring "each is `S¹ × S²`" false | fails | R01 |

- Source locators checked against the text, 36 in all:
  - CFW Defs 3.11 and 3.15, Thms 3.13 and 3.16, Lemma 3.14, Remark 3.17, Fig. 4;
  - BBP §1, (1.1), Thm A, Remark 1.1, Lemma 5.1;
  - Hatcher–Wahl §2 (I);
  - HV 2004 Prop. 1, Thms 1–6, Lemma 1, Prop. 2, Cors 1–2, §§2, 6;
  - HVW Lemma, Theorem, Corollary;
  - Hatcher 1995 §1 (Props 1.1–1.2, Remark), Thm 2.1, Prop. 3.1, Lemmas 3.3 and 3.5, Appendix;
  - Culler–Vogtmann §§0, 1.1, 6 (Cor. 6.1.3);
  - Laudenbach III.1.3, III.4.3, V.4.2.
- Library declarations opened at the pin:
  - `IsPrimeManifold` and `IsIteratedConnectedSum` (`ConnectedSum/Prime.lean` 217, 277);
  - `Diffeotopy` (`Diffeotopy/Basic.lean` 102);
  - `MappingClassGroup` (`Diffeomorphism/MappingClassGroup.lean` 81);
  - `SerreGraph.Connected` (`Serre/Basic.lean` 367), `collapse` (`Serre/Collapse.lean` 85), `Iso` (`Serre/Iso.lean` 50);
  - `AbstractSimplicialComplex.ofGenerators` (`SimplicialComplex/Basic.lean` 309), `UniversalCover` (`UniversalCover/Basic.lean` 70), `handlebody` (`Handlebody/Basic.lean` 86);
  - the 12 supplier-contract files, all present.
- Cross-roadmap citations resolved: 35 cited sections of 8 suppliers, all found on main (table below). CerfTheory §6.2 is unchanged at the heads of the two open pull requests that touch CerfTheory.
- Automatic checks: the targeted build passed; the dependency check is clean; the TeX hits are set aside (below); the `import Mathlib` note is not a finding.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `sorry` warnings (11 theorems). `#check @` of the 11 theorems, `IsSumOfS1S2` and `rho` matched the README except R01. No theorem lost a needed binder; the dropped binders are on definitions that do not use them.
- Padding probe: `first | rfl | simp | infer_instance | decide | trivial` failed on all 11 sorried theorems, so there is no padding.
- R01's repair (orientable summands in `IsSumOfS1S2`) elaborates at the pins.
- Dependency check output: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`.

Downstream use: Calegari–Freedman–Walker Theorem 3.13 in system form (3.2), 7 clauses: closed orientable `M`, possibly disconnected → Conventions and 2.3; sphere system → 1.2; pieces and capped labels → 1.1, 1.2, GeometricTopology §1.3; adequacy → 2.3 with `TauCeti.IsSphereBoundsBall`; sum graph labelled up to diffeomorphism → 2.3; moves → 2.1; isotopy of systems → 1.2 and `TauCeti.Diffeotopy`.

Downstream use: Laudenbach's sequence with the splitting (5.4), 6 clauses: `M_n` → Conventions (orientability missing, R01); `Mod⁺` → `TauCeti.MappingClassGroup.orientationPreserving`; ρ → `TauCeti.mappingClassOuterAction` ∘ `toMappingClassGroupFull`; `F_n ≅ π₁` → 1.3; `Twist` → 5.1 with CerfTheory §6.2 (R03); framings and stabilizer → 5.3 (C02).

Downstream use: stability of `Aut(F_n) → Out(F_n)` (8.6), 4 clauses: `H_i` → `groupHomology (Rep.trivial ℤ G ℤ) i`; quotient map → `TauCeti.OuterAut.mk`; `Γ_{n,s}` and the stabilizations → 5.5, 8.3; connectivity inputs → 8.2, 8.4.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.4 | GeometricTopology §1.1 | yes | yes | collars |
| 1.1, 1.2, 1.3 | GeometricTopology §1.2 | yes | yes | complements of balls |
| 1.1, 1.2, 1.3 | GeometricTopology §1.3 | yes | yes | gluing, capping |
| 1.1, 1.3, 2.3, 5.3 | GeometricTopology §1.4 | yes | yes | connected sum, cut-and-glue |
| 1.1, 1.4, 5.3 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 5.5 | GeometricTopology §3.1 | yes | yes | topology of `Diff` |
| 1.2, 1.3, 1.4, 4.3, 5.5 | GeometricTopology §3.3 | yes | yes | isotopy extension, disc theorem |
| 1.1, 4.3, 5.1 | GeometricTopology §3.4 | yes | yes | `Diff(S²) ≃ O(3)` |
| 1.1, 2.4, 4.1 | GeometricTopology §8.1 | yes | yes | Alexander, Dehn, loop, sphere theorems |
| 1.3, 2.3, 2.4 | GeometricTopology §8.2 | yes | yes, for orientable `M` only | see R01 |
| 2.4, 3.4 | GeometricTopology §9.1.2 | yes | yes | item 3: `g + 1` standard discs |
| 1.1 | GeometricTopology §11.2 | yes | yes | unique smoothing |
| 1.1, 4.1 | Poincare3D §13.1 | yes | yes | `nonempty_diffeomorph_sphere_three` |
| 5.1 | CerfTheory §4.2 | yes | yes | rotation twists |
| 5.1, 5.2, 5.4 | CerfTheory §6.2 | yes | yes; its route needs 4.3 | R03 |
| 1.3, 7.1 | AutomorphismsOfFreeGroups §1.1 | yes | yes | |
| 3.4, 5.2 | AutomorphismsOfFreeGroups §1.2 | yes | yes | Nielsen moves |
| 5.2 | AutomorphismsOfFreeGroups §1.4 | yes | yes | Nielsen generation |
| 7.5 | AutomorphismsOfFreeGroups §2.4 | yes | yes | `Out(F_n) → GL_n(ℤ)` |
| 7.2 | FreeGroupsAndLimitGroups §1.1 | yes | yes | cyclic reduction |
| 2.1, 7.1 | FreeGroupsAndLimitGroups §2.1 | yes | yes | Serre graphs |
| 2.1, 7.1, 7.2 | FreeGroupsAndLimitGroups §2.2 | yes | yes | `π₁` of a graph free |
| 7.2 | FreeGroupsAndLimitGroups §4.6 | yes | yes | actions on trees |
| 4.2 | FreeGroupsAndLimitGroups §4.7 | yes | yes | Bass–Serre tree |
| 6.1 | FreeGroupsAndLimitGroups §4.8 | yes | yes | structure theorem |
| 4.1 | AlgebraicTopology §8.3 | yes | yes | Hurewicz |
| 6.2 | AlgebraicTopology §8.5 | yes | yes | Whitehead |
| 1.4 | AlgebraicTopology §8.13 | yes | compact targets only | local version proved in 1.4, as stated |
| 7.5 | FinitenessAndDualityOfGroups §2.2 | yes | yes | `cd ℤⁿ = n` Check |
| 7.5 | FinitenessAndDualityOfGroups §2.3 | yes | yes | subgroups |
| 7.5 | FinitenessAndDualityOfGroups §4.1 | yes | yes | vcd |
| 7.5 | FinitenessAndDualityOfGroups §5.2 | yes | yes | finite classifying spaces |
| 8.3 | CohomologyOfGroups §3.1 | yes | yes | equivariant homology |
| 8.3 | CohomologyOfGroups §3.2 | yes | yes, and more | C06 |

Overlap check: read the following.

- CerfTheory, on main and at the heads of its two open revisions: Laudenbach's twist theorem is owned there (§6.2); R03.
- TrainTracks: marked graphs are owned twice; R04.
- GeometricTopology, on main and at its open revision: nothing shared beyond the cited sections.
- DiffeomorphismGroupsOfThreeManifolds: `π₀ Diff(S² × S¹)` is owned there (§8.1), and appears here only in 5.4's Check.
- SurfaceBundlesAndMappingClassGroupsOfSpheres: nothing shared.

Ownership against the open pull requests listed with their heads was checked by object (Outer space, sphere complex, sum graphs, Singer moves, Hatcher–Vogtmann stability, vcd of `Out(F_n)`). No other owner was found.

Source independence: 34 passages were compared with 8 sources. Three passages read close to the source: 5.5's `G_{n,s}` (Hatcher–Vogtmann 2004 §3), 8.4's `Z_{n,s}` (HVW p. 2) and 3.2's converse (CFW Theorem 3.13). Each is a definition or statement whose wording the mathematics fixes, so none is raised. The largest share of locators is Hatcher–Vogtmann 2004, about 20 of 85. Its contents (§§1–8) were compared with the README: 8.1, 8.2, 8.5 and 8.6 follow its §§4–5, 6, 7 and 8 in order. That order is forced by the needs lines (8.2 needs 8.1, 8.5 needs 8.2–8.3, 8.6 needs 8.4–8.5). 8.3 and 8.4 draw on §2, §7 and HVW, and Layers 1–7 are arranged independently. Result: independent.

Research link: Layers 2–3 are Laudenbach's sum-graph theorems as Calegari–Freedman–Walker (2010) state and use them for the complexity `c₂` in their positivity theorem. Layers 5–8 are Brendle–Broaddus–Putman (2023), Hatcher (1995), Culler–Vogtmann (1986) and Hatcher–Vogtmann (2004, with Wahl 2006) on `Out(F_n)` and `Aut(F_n)`. This rests on the README's sources, which I read.

Scope: mainstream mathematics — headline targets stated in J. Amer. Math. Soc. 23 (2010), Trans. Amer. Math. Soc. 376 (2023), Comment. Math. Helv. 70 (1995), Invent. Math. 84 (1986), Algebr. Geom. Topol. 4 (2004) and 6 (2006), Astérisque 12 (1974); verified from scan headers and arXiv journal references; no author is the pull request's.

## Not verifiable

- Quillen 1978, Proposition 1.6 (8.2): the publisher's page is paywalled.
- Spanier, Theorem 4.6.8 (8.2): a book, not openly available. Hatcher 1995 and Hatcher–Vogtmann 2004 cite the same number.
- Brown, Chapter VII §§7–8 (8.3): a book, not openly available.
- Culler–Morgan §3 (7.2): Proc. London Math. Soc., paywalled.
- Vogtmann's survey §§2–3 (7.1, 7.2, 7.5): Geom. Dedicata, paywalled; the only copies found are third-party.
- Baumslag–Taylor (7.5): no locator is given, so there was nothing to check.
- Laudenbach, Ann. of Math. 97, pp. 71–73 (named in R02's repair as Hatcher cites it): only third-party copies were found.
- Hatcher–Vogtmann 1998, Singer 1933, McCullough, Gluck: outside the sample; not fetched.

Automatic checks set aside as false positives: the TeX-syntax hits at lines 1015–1016 lie inside a code span that runs across a line break, which renders as code; the scanner reads each line separately.

## Source issues

- **Misprint** in CFW at Definition 3.15, p. 13 (arXiv v3): the source says the half-vertex label caps sphere components of ∂N disjoint from ∂S; it should be those disjoint from ∂A (the surface S is closed); affects nothing.
- **Misprint** in HVW at the proof of the Theorem, p. 6 (arXiv): the source says the whole E¹ page below row i is zero; it should be E², the homology of those rows; affects nothing.
- **Error** in Hatcher95 at §4, p. 56: the source says a diffeomorphism in the spectral sequence argument induces an inner automorphism; it should allow that it permutes boundary spheres and then need not; affects the proof; corrected in print at Hatcher–Vogtmann 2004, §§7–8.
- **Error** in HV04 at the proof of Theorem 5, p. 1269: the source says a composite in the diagram vanishes as two maps of one exact sequence; it should not, the two copies of Γ_{n,s+2} being different subgroups; affects the proof; corrected in print at Hatcher–Vogtmann–Wahl, Algebr. Geom. Topol. 6 (2006).

## For the human reviewers

- CerfTheory §6.2 on main proves Laudenbach's twist theorem by a route that includes the step "homotopic sphere systems in `M_k` are isotopic". No roadmap earlier in the merge order states that step (R03).
- TrainTracks, an open new roadmap by another author, defines marked graphs in its §4.3; 7.1 here defines the same object (R04).
