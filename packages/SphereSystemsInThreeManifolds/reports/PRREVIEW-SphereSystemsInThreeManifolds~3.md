# Review of SphereSystemsInThreeManifolds (pull request #7149 at 4c34310)
**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both P2, both in text the previous round left untouched. In 8.3 the stabilizer of a simplex is identified with `Γ_{n−k,s}` for the complex `X_{n,s}` as well as for `W_{n,s}`; for `X` it is `Γ_{n−k,s+2k}`, and for `s = 0` the stated map does not exist. In 7.3 the surjectivity step says that the boundary of a regular neighbourhood of a graph is a sphere system; it is a surface of genus `n`. All six findings and all twelve small corrections of the previous review are repaired. There are four small corrections and three format notes, none blocking, one question for the author, and one fact for the human reviewers about marked graphs in TrainTracks.

## R01 (P2) — 8.3 gives the stabilizer of a simplex of `X_{n,s}` as `Γ_{n−k,s}`; it is `Γ_{n−k,s+2k}`

An implementer of 8.3 is asked to prove a stabilizer identification that is false for one of the two complexes it is stated for. The last paragraph of 8.3 (line 1094) begins "For `Γ_{n,s}` acting on `W_{n,s}` and on `X_{n,s}` (8.2), prove …: if a simplex has `k` distinct spheres, its stabilizer is the image of `Γ_{n−k,s}`", coming from the far side of an enveloping sphere. That is right for `W`, whose simplices carry an enveloping sphere. A simplex of `X_{n,s} = Δ(Y^±_{n,s})` has none: its stabilizer comes from `M_{n,s}` cut along the `k` spheres, which is `M_{n−k,s+2k}`, so it is the image of `Γ_{n−k,s+2k}`.

Two instances. For `n = 2`, `s = 1`, `k = 1`, with the sphere dual to `x₂`: the stabilizer in `Γ_{2,1} = Aut(F₂)` contains the automorphisms `x₁ ↦ x₁`, `x₂ ↦ x₁^a x₂ x₁^b`, a copy of `ℤ²`, in agreement with `Γ_{1,3} ≅ ℤ² ⋊ ℤ/2` (5.5), while `Γ_{1,1} = ℤ/2`. For `s = 0`, the case 8.6 uses, `M_{n−k,0}` is closed and there is no inclusion into `M_{n,0}` to induce a map at all. Hatcher–Vogtmann 2004, proof of Theorem 6 (p. 1270), works with `H_q(Γ_{n+1−k,2k})` for the stabilizers in `X_{n+1,0}`, and the second item of 8.6 here ("untwisted by choosing enveloping spheres and using the surjectivity of iterated `μ_*`") already presupposes that form.

The smallest repair is to split the sentence: for `W_{n,s}` as written; for `X_{n,s}`, the stabilizer of a simplex with `k` distinct spheres is the isomorphic image of `Γ_{n−k,s+2k}`, from `M_{n,s}` cut along the spheres (Hatcher 1995, Lemma 3.3), and the image of `Γ_{n−k,s+1}` behind a chosen enveloping sphere is a subgroup of it, which is what 8.6 compares with it through iterated `μ`.

## R02 (P2) — In 7.3, the boundary of a regular neighbourhood of an embedded graph is not a sphere system

The surjectivity step of Hatcher's identification rests on a sentence that is false, so the route as written does not produce the system it needs. 7.3 (lines 938–939) says "surjectivity realizes a marked graph by thickening it in `M_n` (the boundary of a regular neighbourhood of a graph embedded with `π₁`-isomorphism is a sphere system, by 1.3)". A regular neighbourhood of a connected graph of rank `n` in a 3-manifold is a handlebody of genus `n`, and its boundary is one closed surface of genus `n`: for the standard rose `R_n ⊂ M_n` it is a Heegaard surface, and for `n = 1` a torus in `S¹ × S²`. Nothing in 1.3 says otherwise.

A route that works with what the roadmap already has: a marked rose is the image under `Φ` of the system of core spheres (1.3) moved by a diffeomorphism realizing the marking, which exists by the surjectivity of `ρ_n` (5.2). A marked graph `(Γ, m)` with a maximal tree `T` collapses to a marked rose; its system is obtained from that rose's system by adding, for each edge of `T`, a sphere in the complementary `2n`-punctured 3-sphere that separates the punctures as the edge separates the half-edges of `Γ ∖ T`. Equivalently, `M_n` is the double of a handlebody neighbourhood of `Γ`, and the spheres are the doubles of the meridian discs dual to the edges. Either sentence in place of the parenthesis repairs it; for `s ≥ 1` the same with thorns.

## C01 — 8.4's needs line omits 8.5

The Theorem of 8.4 is an isomorphism, and its route ends "injectivity follows by passing back to finite `n` with 8.5 and `α = ημ`" (line 1132); the surjectivity of `(μη)_*` at finite `n` also uses that `α_*` is an isomorphism for large `n`, as in Hatcher–Vogtmann–Wahl, p. 6. Line 1134 lists §§4.2, 5.5, 8.2, 8.3 only. Add §8.5; no cycle arises, since 8.5 needs only §§5.5, 8.2, 8.3.

## C02 — 8.4 reads as if `Γ_∞` were transitive on the `k`-simplices of `U_∞`

"so `Γ_∞` acts on `Z_∞` and on `U_∞`, transitively on `k`-simplices" (line 1122) holds for `Z_∞` only: in `U_∞ = Δ(Z_∞)` the 1-simplices `(v, v)` and `(v, w)` with `v ≠ w` lie in different orbits (Hatcher–Vogtmann 2004, p. 1268, count two orbits of 1-cells for `W`). Say "transitively on the `k`-simplices of `Z_∞`".

## C03 — The added CerfTheory §6.3 lists §6.2 as a need, while §6.2's route uses §6.3

This lies in the CerfTheory part of the pull request, on which 4.3 and 5.4 here rest. §6.3 says it is "the step of §6.2's route that homotopic sphere systems of `M_k` are isotopic", and its needs line begins "§6.2". Its route uses from §6.2 only the definition of `M_k`, which §6.2 itself takes from GeometricTopology §1.4. As written, a reader scheduling from the needs lines places §6.3 after §6.2, although Laudenbach's theorem in §6.2 cannot be finished before §6.3. Writing "Let `M_k = #ₖ(S¹ × S²)` (GeometricTopology §1.4)" in §6.3 and dropping §6.2 from its needs line gives the true order.

## C04 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is geometric topology and group theory, core areas; CerfTheory, GeometricTopology and AutomorphismsOfFreeGroups on main all carry the key. Add the line `core = true` after the topic.

## N01 — 8.2's needs line cites "Layer 5" where only 5.5 is used

Line 1063: the groups `Γ_{n,s}` and their action come from §5.5 (with §6.1 for the action on the complex); cite the section.

## N02 — The definition of an enveloping sphere in 8.2 follows the source's sentence closely

Lines 1017–1019 share a run of about fourteen consecutive words with Hatcher–Vogtmann 2004, §6 (the clause from "into two pieces" to "boundary consists of"). The mathematics forces most of it, but the sentence can be said otherwise, for example: "a sphere `S_e` disjoint from `S` that cuts off from `M_{n,s}` cut along `S` a punctured ball containing `∂₀` and both sides of every member of `S`, and no other boundary sphere".

## N03 — The Check of 6.2 calls a boundary-parallel sphere essential

Line 843: "every essential sphere of `M_{1,1}` is either nonseparating … or … is then boundary-parallel", while 6.1 defines essential as neither bounding a ball nor boundary-parallel. "Every sphere of `M_{1,1}` that bounds no ball" is what is meant.

## Questions for the author

- 7.5 cites Baumslag–Taylor, Proposition 1, for "the outer automorphisms acting trivially on `H₁(F_n)` form a torsion-free group". My recollection is that their statement is about the automorphisms acting trivially on `F/F′`, a subgroup of `Aut(F_n)`; the outer form needs one more step (if `φ` acts trivially on `H₁` and `φ^k` is inner, then `φ` is inner). Does Proposition 1 cover the outer form, or should the route name that step? The paper is behind a paywall and I could not read it.

## Previous findings

- R01 (orientability of `M_n`): repaired. Conventions now read "with `n` orientable prime summands `P i` that are not irreducible", and `IsSumOfS1S2` carries `Orientable (𝓡 3) (P i)`; 1.3 has the negative-control Check.
- R02 (circular normal form): repaired. 4.2 has the passing-tubes item as its own target and says "the previous item makes it an isotopy; 4.3 is not used".
- R03 (mutual supply with CerfTheory): repaired by the new CerfTheory §6.3, cited by 4.3 for `s = 0`; see C03 for its needs line.
- R04 (marked graphs owned twice): repaired on this side as the review offered. Scope now says "Marked graphs, which its §4.3 also defines, are owned by 7.1 here". TrainTracks at its head still lists them as owned there (see the human reviewers' section).
- R05 (6.2 for `s ≥ 2`): repaired. The flow is for `s ≤ 1`, with Hatcher's Lemma 2.2 for the induction on `s`.
- R06 (`E¹` for `E²` in 8.4): repaired: "so `E²` vanishes there".
- C01–C12: all repaired (locators of 4.3, 5.3, 7.1, 7.2, 7.4; Lemma 6.1 and Corollary 6.2 in 5.4's route; `SA_n` against `L_{n,s}`; 8.1's needs; the enveloping sphere cuts `M_{n,s}` cut along `S`; 8.3 cites CohomologyOfGroups §3.2; the docstring names Singer's theorem; thin subgraphs may have fat endpoints; `n = 1` in 5.5; the description's supplier list; no roadmap named for the positivity theorem; the connectivity convention).
- N01, N02: repaired (no pull-request numbers or time narrative; Gluck in the References; Baumslag–Taylor with its Proposition).
- The question on the topology of `CV_n`: settled, 7.2 now defines the topology by the length map and derives the simplices' topology from it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 spheres and discs | `S¹ × S²` core; `ℝP³ # ℝP³` | core nonseparating, cut `S² × I`, capped `S³`; `H₁(;ℤ/2) = (ℤ/2)²`, `H₂(;ℤ) = 0`, all separate | holds | none |
| 1.2 systems, labels | empty system; member bounding a ball | one piece labelled `M`, uncapped; punctured-ball piece, label `S³` | holds | none |
| 1.3 `M_{n,s}`, maximal systems | `(n,s)` = (2,0), (1,1), (0,4), (0,3), (1,0) | `3n−3+s` = 3, 1, 1, 0; `M_{1,0}`: one sphere against formula 0, excluded by `2n+s ≥ 3` | holds | none |
| 1.4 surgery | core and pushed parallel copy, one circle | `E ∪ A₁` bounds a ball, `E ∪ A₂` parallel to core; circles 1 → 0 | holds | none |
| 2.1 classification, `sumGraphEquiv_iff_of_connected` | loop at fat `P` vs loop at fat `Q`, edge `P–Q` | expand at `P` (thin `t` takes loop and edge), contract `t` into `Q`: equivalent; `E−V = 1` both | holds | none |
| 2.3 realization, Lemma 3.14 | `S¹ × S²`: empty, core, core + parallel | label `S¹ × S²` not irreducible; one thin vertex, one loop, `b₁ = 1`; two vertices, two edges, one contraction | holds | none |
| 2.4 existence route | compression along separating curve, genus `g = g₁ + g₂` | `g² > g₁² + g₂²` for `g_i ≥ 1`; nonseparating: `g² > (g−1)²` | holds | none |
| 3.1 surgery reduction | pants `P` and piece `N` across `T` | `P` has one side of `T`, so `N ≠ P`; label `N̂ # S³ = N̂`; circles drop by at least `∂E` | holds | none |
| 3.2 Check | `#₂(S¹ × S²)`: cores, theta, barbell | (V,E) = (1,2), (2,3), (2,3); `b₁ = 2` each | holds | none |
| 3.3 relative theorem | CFW Theorem 3.16; added disc in adequate system | source compares graphs without decorations; disc cuts off ball with disc-sides, thin half vertex | holds | none |
| 4.1, `nullhomotopic_iff_boundsBall` | `S² × I` boundary-parallel sphere; `S¹ × S²` core | class of boundary sphere nonzero, bounds no ball; core class `1 ∈ ℤ` | holds | none |
| 4.3 orientation step | `g∘h ≃ g`, `h` reversing; ends of the three regions | `γ = 1`: `2[g̃] = 0`; else `χ_A + χ_{A∪W}` constant forces `W` compact, then `[γg̃] = [g̃]` | holds | none |
| 4.3 Check 3 | `#₂`, `(A,B)`, `(A,B′)` | `Φ₁` fixes `A` pointwise, preserves orientation, so preserves sides; `B ⊂ X`, `B′ ⊂ Y` | holds | none |
| `laudenbach_isotopic_of_homotopic`, `laudenbach_system_isotopic` | `n = 0`; `n = 1` | `S³`: hypothesis never holds; `S¹ × S²`: index set of at most one member | holds | none |
| 5.1 sphere twists | separating sphere in `M_n`; `S³` | side `M_{a,1}` cut along `a` cores: each core twist twice, product trivial; `Twist(S³) = 1` | holds | none |
| 5.2 surjectivity | `n = 1`, `(θ̄, r(x))` | degree `(−1)(−1) = +1`, induces `−1` on `ℤ` | holds | none |
| 5.4, `nonempty_ker_rho_mulEquiv`, `exists_rho_splitting` | `n = 0, 1` | kernel `(ℤ/2)⁰`, `Mod⁺(S³) = 1`; `ℤ/2 × ℤ/2 → ℤ/2`, kernel `ℤ/2`; BBP Theorems 5.3 and A | holds | none |
| 5.5 `Γ ≅ G` | `(0,s)`; `(1,1)`; `(1,3)` | `1 = F₀^{s−1} ⋊ 1`; `ℤ/2` both; `ℤ² ⋊ ℤ/2` | holds | none |
| 6.1, 6.2, `contractibleSpace_sphereComplex` | `M_{1,0}`, `M_{0,3}`, `M_{0,4}`, `M_{1,1}` | one vertex; empty; three vertices, no edge, dimension `0 = s − 4`; one vertex | holds | N03 |
| 7.1 marked graphs | valence ≥ 3; based graphs | `V ≤ 2n−2`, `E ≤ 3n−3`; `2E ≥ 3V−1` gives `V ≤ 2n−1`, `E ≤ 3n−2`; dimensions `2n−3`, `2n−2` | holds | none |
| 7.3 Hatcher's identification | regular neighbourhood of rose in `M_n`, `n = 1` | handlebody of genus `n`; boundary a torus, not spheres | false sentence | R02 |
| 7.4 contractibility | `K₂` | dimension 1, contractible: a tree; needs 6.2, 7.2, 7.3 as listed | holds | none |
| 7.5 vcd | Minkowski step `p = 3`, `p ≠ 3`; transvections | `B + 3^k B² + 3^{2k−1}B³ = 0` gives `B ≡ 0`; `pB ≡ 0 mod 3^k`; ranks `2n−2`, `2n−3` | holds | question |
| 8.2 complexes | `Y_{1,s}`, `s ≤ 1`; fibres of `f` | one vertex, `n − 2 = −1`; fibre `A_{n−k,s}` with `n − k ≥ 1` or a point | holds | N01, N02 |
| 8.3 stabilizers | `X`: `n = 2, s = 1, k = 1`; `s = 0` | stabilizer ⊇ `ℤ²` = `Γ_{1,3}` up to index 2; `Γ_{1,1} = ℤ/2`; no map `Γ_{n−k,0} → Γ_{n,0}` | false for `X` | R01 |
| 8.3 vanishing | shift by one of augmented chains | `m`-acyclic gives `H_i = 0` for `i ≤ m+1` after shift, total degree `≤ m` before | holds | none |
| 8.4 route | `U_∞` 1-simplices; injectivity | orbits of `(v,v)` and `(v,w)` differ; injectivity uses 8.5 | wording, needs | C01, C02 |
| 8.5, `autFreeGroup_homology_stable` | `i = 0, 1` | `ℤ → ℤ`; `H₁`: `(ℤ/2)²` at `n = 2`, `ℤ/2` for `n ≥ 3`; range `n ≥ 4` | holds | none |
| 8.6, `autToOut_homology_bijective` | `i = 1`; ranges | `ℤ/2` both for `n ≥ 3`, range `n ≥ 6`; `β` iso for `n − 1 ≥ 2i + 3` gives `n ≥ 2i + 4` | holds | none |
| `SumGraphEquiv.invariants` | one thin contraction | `#V`, `#GeomEdge` each −1; merged vertex keeps source label; fat counts equal | holds | none |
| `rho_surjective` | `n = 1` | `Out(ℤ) = ℤ/2`, hit by the reflection class | holds | none |

- Source locators checked against the text, 31: CFW Definitions 3.11 and 3.15, Theorems 3.13 and 3.16, Lemma 3.14, Remark 3.17, Figure 4; BBP §1, (1.1), Theorem A, Remark 1.1, Lemma 5.1, Corollary 5.2, Theorem 5.3, Lemma 6.1, Corollary 6.2; Hatcher–Wahl §2 (I); Hatcher–Vogtmann 2004 §2, §3, Proposition 1, Lemma 1, Theorems 2–6, Proposition 2, Corollaries 1–2; Hatcher–Vogtmann–Wahl Lemma, Theorem, Corollary; Laudenbach, Astérisque 12, Théorèmes III.1.3, III.1.4 (first case), III.4.3, Lemme V.4.2.
- Library declarations opened at the pin: `TauCeti.Diffeotopy` (`TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean`, starts at the identity), `TauCeti.PreAbstractSimplicialComplex.ofGenerators` and `TauCeti.AbstractSimplicialComplex.ofGenerators` (`TauCeti/AlgebraicTopology/SimplicialComplex/Basic.lean`), `TauCeti.IsIteratedConnectedSum` (`TauCeti/Geometry/Manifold/ConnectedSum/Prime.lean`). No virtual cohomological dimension of an abstract group exists in Mathlib or Tau Ceti at the pins, so the docstring's reason for not stating 7.5 holds.
- Cross-roadmap citations resolved: 44 cited sections of 8 suppliers, all found on main, CerfTheory §6.3 in this pull request (table below).
- Automatic checks: all passed at this head; the note on `import Mathlib` is not a remark.
- Elaboration: `lake env lean` on `Suggested.lean` gives 11 `sorry` warnings and nothing else. The elaborated types of the 11 theorems carry every section binder (`IsManifold`, `T2Space`, `CompactSpace`, `ConnectedSpace`, and `PathConnectedSpace` in Layer 5); the binders reported as dropped are on definitions that do not use them.
- Padding probe: `first | rfl | simp | infer_instance | trivial | exact?` closes none of the 11 sorried theorems.
- Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Outside the folder the pull request changes only `TauCetiRoadmap/CerfTheory/README.md`: the new §6.3, one sentence in its downstream consumers and one in its references.

Downstream use: Calegari–Freedman–Walker Theorem 3.13 in system form (3.2; named by the Summary and by Downstream consumers), 7 clauses: closed orientable `M`, possibly disconnected → Conventions, 2.3; sphere system → 1.2; pieces and capped labels → 1.1, 1.2, GeometricTopology §1.3; adequacy → 2.3 with `TauCeti.IsSphereBoundsBall`; sum graph → 2.3; moves → 2.1; isotopy of systems → 1.2, `TauCeti.Diffeotopy`. Not statable in Lean (no carrier for capped pieces), as the docstring says.

Downstream use: Laudenbach's sequence with the splitting (5.4; Summary), 6 clauses: `M_n` → Conventions, `IsSumOfS1S2`; `Mod⁺` → `TauCeti.MappingClassGroup.orientationPreserving`; `ρ` → `TauCeti.mappingClassOuterAction` ∘ `toMappingClassGroupFull`; `F_n ≅ π₁` → 1.3; `Twist` and exactness → 5.1, CerfTheory §§6.2, 6.3; framing stabilizer → 5.3, BBP Lemma 6.1. In Lean: `rho_surjective`, `nonempty_ker_rho_mulEquiv`, `exists_rho_splitting`.

Downstream use: stability of `Aut(F_n) → Out(F_n)` (8.6; Summary), 4 clauses: `H_i` → Mathlib `groupHomology`; quotient map → `TauCeti.OuterAut.mk`; `Γ_{n,s}` and stabilizations → 5.5, 8.3 (R01 for the stabilizers in `X`); connectivity → 8.2, 8.4. In Lean: `autToOut_homology_bijective`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, 1.4, 2.x | GeometricTopology §1.1 | yes | yes | collars |
| 1.1, 1.2, 1.3 | GeometricTopology §1.2 | yes | yes | complements of balls |
| 1.1, 1.2, 1.3 | GeometricTopology §1.3 | yes | yes | gluing, capping |
| 1.1, 1.3, 2.3, 5.3 | GeometricTopology §1.4 | yes | yes | connected sum |
| 1.1, 1.4, 5.3 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 5.5 | GeometricTopology §3.1 | yes | yes | topology of `Diff` |
| 1.2, 1.3, 1.4, 4.2, 4.3, 5.5 | GeometricTopology §3.3 | yes | yes | isotopy extension |
| 1.1, 4.3, 5.1 | GeometricTopology §3.4 | yes | yes | Smale for `S²` |
| 1.1, 2.4, 4.1 | GeometricTopology §8.1 | yes | yes | Alexander, Dehn, loop, sphere theorems |
| 1.3, 2.3, 2.4, Conventions | GeometricTopology §8.2 | yes | yes, orientable primes | now matched by the Conventions |
| 2.4, 3.4 | GeometricTopology §9.1.2 | yes | yes | disc systems |
| 1.1 | GeometricTopology §11.2 | yes | yes | smoothing |
| 1.1, 4.1 | Poincare3D §13.1 | yes | yes | simply connected closed is `S³` |
| 5.1 | CerfTheory §4.2 | yes | yes | rotation twists |
| 5.1 Check, 5.5 | CerfTheory §5.3 | yes | yes | Cerf's theorem |
| 5.1, 5.2, 5.4 | CerfTheory §6.2 | yes | yes | twists, Nielsen moves, twist theorem |
| 4.3 | CerfTheory §6.3 | yes, added by this pull request | yes: isotopy of images, closed case | C03 |
| 1.3, 7.1 | AutomorphismsOfFreeGroups §1.1 | yes | yes | |
| 3.4, 5.2, 5.4 | AutomorphismsOfFreeGroups §1.2 | yes | yes | Nielsen automorphisms |
| 5.2, 5.4 | AutomorphismsOfFreeGroups §1.4 | yes | yes | generation |
| 7.5 | AutomorphismsOfFreeGroups §2.4 | yes | yes | `Out(F_n) → GL_n(ℤ)` |
| 7.2 | FreeGroupsAndLimitGroups §1.1 | yes | yes | cyclic reduction |
| 2.1, 7.1 | FreeGroupsAndLimitGroups §2.1 | yes | yes | Serre graphs |
| 2.1, 7.1, 7.2 | FreeGroupsAndLimitGroups §2.2 | yes | yes | maximal trees, free `π₁` |
| 7.2 | FreeGroupsAndLimitGroups §4.6 | yes | yes | actions on trees |
| 4.2 | FreeGroupsAndLimitGroups §4.7 | yes | yes | Bass–Serre tree |
| 6.1 | FreeGroupsAndLimitGroups §4.8 | yes | yes | structure theorem |
| 4.1 | AlgebraicTopology §8.3 | yes | yes | Hurewicz |
| 6.2 | AlgebraicTopology §8.5 | yes | yes | Whitehead |
| 5.4 | AlgebraicTopology §8.9 | yes | yes | obstruction theory |
| 5.4 | AlgebraicTopology §8.10 | yes | yes | `[X, K(A,n)] ≅ Hⁿ(X; A)` for CW `X` |
| 1.4 | AlgebraicTopology §8.13 | yes | compact targets only | local form proved in 1.4, as stated |
| 7.5 | FinitenessAndDualityOfGroups §2.2 | yes | yes | `cd ℤⁿ = n` |
| 7.5 | FinitenessAndDualityOfGroups §2.3 | yes | yes | subgroups |
| 7.5 | FinitenessAndDualityOfGroups §4.1 | yes | yes | vcd |
| 7.5 | FinitenessAndDualityOfGroups §5.2 | yes | yes | `cd ≤ gd` |
| 8.3 | CohomologyOfGroups §2.3 | yes | yes: `Hᵢ(C) = 0` for `i ≤ t` gives `Hₙ(G; C) = 0` for `n ≤ t` | complexes indexed by `ℕ`; the shift in 8.3 handles degree −1 |
| 8.3 | CohomologyOfGroups §3.1 | yes | yes | equivariant homology |
| 8.3 | CohomologyOfGroups §3.2 | yes | yes | orbit spectral sequence |

Overlap check: read CerfTheory and GeometricTopology on main, SurfaceBundlesAndMappingClassGroupsOfSpheres on main, and the open TrainTracks, PositivityOfUniversalPairings and GeometrizationAndItsConsequences. Laudenbach's twist theorem and the closed isotopy theorem: CerfTheory §§6.2, 6.3, cited here. Marked graphs: 7.1 here, which is in the merge order; TrainTracks §4.3 at its head also defines and owns them and is not in the merge order. Sum graphs, Singer moves, normal form, `M_{n,s}`: owned here; the two other open roadmaps cite them. Nothing else shared.

Source independence: 14 passages compared with 6 sources (CFW, BBP, Hatcher–Vogtmann 2004, Hatcher–Vogtmann–Wahl, Hatcher–Wahl, Laudenbach's Astérisque 12); one close run, the enveloping sphere of 8.2 (N02); largest share Hatcher–Vogtmann 2004, about 20 of 99 locators; contents compared with its §§1–8: 8.1, 8.2, 8.5, 8.6 follow its §§4–8 in the order their needs lines force (8.2 needs 8.1; 8.5 needs 8.2, 8.3; 8.6 needs 8.4, 8.5), Layers 1–7 arranged independently: independent. Hatcher 1995 and Culler–Vogtmann could not be read this round.

Research link: Layers 2–3 are Laudenbach's sum-graph theorems as Calegari–Freedman–Walker (2010) state and use them for the complexity `c₂` of their positivity theorem; Layers 5–8 are Brendle–Broaddus–Putman (2023), Hatcher (1995), Culler–Vogtmann (1986) and Hatcher–Vogtmann (2004, with Wahl 2006) on `Out(F_n)`. Rests on the README's sources, read.

Scope: mainstream mathematics — headline targets in J. Amer. Math. Soc. 23 (2010), Trans. Amer. Math. Soc. (2023), Comment. Math. Helv. 70 (1995), Invent. Math. 84 (1986), Algebr. Geom. Topol. 4 (2004) and 6 (2006), Astérisque 12 (1974); venues read from article headers, the Numdam volume and EuDML records; no author is the pull request's.

## Not verifiable

- Hatcher 1995 (4.2, 6.2, 7.3, 8.2, 8.3): the publisher's page is paywalled and the EuDML record gives no full text; its statements were checked only as Hatcher–Vogtmann 2004 and Hatcher–Vogtmann–Wahl restate them.
- Culler–Vogtmann 1986, §0, §1.1, Corollaries 6.1.2 and 6.1.3 (7.1, 7.2, 7.4, 7.5): paywalled; the EuDML record gives the bibliographic data only.
- Baumslag–Taylor, Proposition 1 (7.5): paywalled (see the question).
- Vogtmann's survey §§2–3 (7.1, 7.2, 7.5), Culler–Morgan §3 (7.2), Quillen Proposition 1.6 and Spanier Theorem 4.6.8 (8.2), Brown Chapter VII (8.3): paywalled or books not openly available. Hatcher–Vogtmann 2004 cites the same numbers for Spanier and Brown.
- Laudenbach, Ann. of Math. 97, pp. 71–73 (4.2): no legal copy found.
- Hatcher–Vogtmann 1998, Singer 1933, Gluck 1962, McCullough: not fetched; outside the sample.

## Source issues

- **Misprint** in CFW at Definition 3.15, p. 13 (arXiv v3): the source says a half-vertex label caps the sphere components of the piece's boundary disjoint from ∂S; it should be those disjoint from ∂A; affects nothing.
- **Misprint** in HVW at the proof of the Theorem, p. 6 (arXiv v1): the source says the whole E¹ page below row i is zero; it should be E², the homology of those rows; affects nothing.
- **Error** in HV04 at the proof of Theorem 5, p. 1269: the source says a composite in the square vanishes as two consecutive maps of one long exact sequence; it should not, the two copies of Γ_{n,s+2} being different subgroups; affects the proof; corrected in print at Hatcher–Vogtmann–Wahl, Algebr. Geom. Topol. 6 (2006).

## For the human reviewers

- TrainTracks (an open new roadmap by another author) defines marked graphs in its §4.3 and lists them as owned there; 7.1 here defines the same object and its Scope claims ownership. This roadmap is in the merge order and TrainTracks is not.
