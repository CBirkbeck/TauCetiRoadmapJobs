# Review of RightAngledArtinGroupsAndSpecialCubeComplexes (pull request #7239 at ceb1aa4)
**Verdict:** accepted

**Summary.** Accepted: I found no false statement in the README or in `Suggested.lean`, and the one finding of the previous review is repaired, since the new Layer 0 states in this roadmap what the later layers use of the five roadmaps that are not on main, and every `*Needs:*` line now resolves. There is one small correction and there are three format notes, none blocking. One deferred correction stands (`core = true` in `metadata.toml`), and nothing else is left for a human to decide.

## C01 — 8.3 identifies the face group of `X_Γ` with its fundamental group and cites nothing for it

The second item of 8.3 (line 1864) gets `W'_Γ ≅ S⁺(5, 0)` from "FreeGroupsAndLimitGroups §6.1a, the face group of the square complex `X_Γ` being its fundamental group". §6.1a computes the face group of a polygonal surface model and says of itself that no comparison with a topological fundamental group is required, while `W'_Γ ≅ π₁(X_Γ)` in 2.2 is the fundamental group of the space. So the step from one to the other has no owner in the cited sections, and an implementer has to find it.

It is the presentation of `π₁` of a 2-complex, which 0.4 already cites for the Salvetti complex (Hatcher, Proposition 1.26). Adding that locator here, with 0.2 for the cube complex as a CW complex, would close it. The item also uses that `X_Γ` is orientable, which 2.2 states only in a Check; a clause saying why (each square of `X_Γ` can be oriented so that every edge is traversed once in each direction, the criterion of §6.0a) would make the item self-contained.

## N01 — `davisJanuszkiewicz` is declared in `Suggested.lean` and used by no statement there

`exists_injective_toGL` is stated on `V × Bool` without it, so the definition serves no headline in the file. Either state the Davis–Januszkiewicz embedding of 0.1 with it, or leave the graph to the README.

## N02 — The Conventions say that convex sets of `W_Γ` are the wall-convex sets for every Γ, and 0.10 proves it for finite Γ

Line 100 cites 0.10, whose second item is for a finite graph (the Davis complex is defined for finite Γ). Every use (4.5, 6.1, 8.2) has Γ finite; "for finite Γ" in the Conventions would match.

## N03 — Three Dependencies paragraphs disagree with the needs of their sections

Layer 6 omits Layer 1, though 6.1 needs 1.4; Layers 2 and 3 name Layer 1, which no section of theirs needs; Layer 5 omits 0.3 and 0.4, which 5.1 needs.

## Verified sound

Previous findings, each checked at this head:

- R01 (needs citing five roadmaps not on main) — repaired. Layer 0 (0.1–0.10) states the inputs, each section ending "This section belongs to …"; the later layers cite 0.x. The section check reports 0 findings.
- C01 (route of 7.1, third item) — repaired. Lines 1553–1555 read "the cover sought is that of its normal core `N` … `N ∩ g Λ bᵢ Λ g⁻¹ = g (N ∩ Λ bᵢ Λ) g⁻¹` is empty"; recomputed below.
- C02 — not repaired: deferred (D01).
- C03 (needs of 2.2 and 6.5) — repaired. Line 846 reads "*Needs:* 2.1, 4.4; …", line 1526 "*Needs:* 2.3, 4.3, 4.4, 6.2; …"; no cycle reported.
- N01 (singular in 7.3) — repaired. Line 1614 reads "hyperplane double cosets".

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.1 Davis–Januszkiewicz graph and `β` | two vertices no edge; conjugation by `s (v, false)` | path `(v,t) – (w,f) – (v,f) – (w,t)`; `s_f s_t s_f · s_f = s_f s_t = β(v)⁻¹`; `s (v,t) = β(v) s (v,f)` so range normal | holds | none |
| 0.2 cube complexes and maps | HW08 Definitions 2.1, 2.9, Lemma 2.11 (1) | cubes `[−1,1]^k` there; immersion, full image; proof of (1) uses only flag links | matches source | none |
| 0.3 Checks | one-square torus; Klein-bottle square `a b a b⁻¹`; Möbius band | links 4-cycles; `a ∥ ā` one-sided, direct at `(v; a, ā)`; link at `p` a path `d – c – e`, core has one germ, other wall `{d, e}` vs `{d̄, ē}` indirect | holds | none |
| 0.4 Checks | cover with squares `a₀ b₁ a₁ b₀⁻¹`, `a₁ b₀ a₀ b₁⁻¹`; `∂[0,1]³` | oriented walls `{a₀, ā₁}`, `{a₁, ā₀}`; link at `v₀` 4-cycle `a₀, b₀⁺, ā₁, b₀⁻`, `a₀`, `ā₁` not adjacent; link a triangle graph, not flag | holds | none |
| 0.5 median graph, hull of a finite set | Roller Theorem 10.3 (i)–(iii), (v), (vi); `n` separating hyperplanes | two components, `d = |Δ|`, squares at crossing edges, nonempty triple intersection; a hull vertex is fixed by its sides, at most `2ⁿ` | holds | none |
| 0.6 bounded hulls | chain `m ≥ n/D`; infinite cube `{0} ∪ {eᵢ}` | `d(p, μ) ≥ m`, `n ≤ d(x, μ) + R` gives `m ≤ R`, `n ≤ D·R`; `e₁ + ⋯ + e_n` at distance `n − 1`, no halfspace contains the set | holds | none |
| 0.7 broken lines, Morse, finite subgroups | Minasyan Lemma 2.4; DK18 Theorems 11.40, 11.49, 11.50, 11.212, 8.37, Lemma 7.62, Remark 11.128 | `C₀ ≥ 14δ`, pieces of length `≥ (C₁ + c̄)/λ̄`; `D(L, A, δ)`; statements as cited | matches sources | none |
| 0.8 cocompact with finite vertex stabilizers | vertex of infinite valence | infinitely many `gᵢ` carry one end of one edge to `v`, `gᵢ g₁⁻¹` in the stabilizer: contradiction | holds | none |
| 0.8 fixed points | Roller Theorem 11.9; `ZMod 2` on `[0,1]` | bounded invariant set gives a finite invariant cube; midpoint fixed, no vertex | matches source | none |
| 0.9 `GL(n, ℤ)`, retracts, finite index | entry `k ≠ 0` of `g − 1` | `k ≢ 0` mod `|k| + 1`; `{g | g⁻¹ρ(g) = 1}` closed; `H` finite union of cosets of `H ∩ G₀` | holds | none |
| 0.10 folding and separation | residue `{w, wsᵢ, wsⱼ, wsᵢsⱼ}`; `D_∞`, `H = ⟨s₁⟩`, `E = {s₁s₂, s₁, 1, s₂}` | three present forces the fourth (gallery `wsᵢ, wsᵢsⱼ, wsⱼ`); `1 ⋆ (kk′) = h (1 ⋆ k′)`; `|H \ E| = 2`, `s₂ ∉ K` | holds | none |
| 1.3 `centralizer_of`, `center_eq` | path `a – b – c`; one vertex; Charney §2.3 | `C(a) = ⟨a, b⟩`, centre `⟨b⟩`; `Z = {v}`, centre `ℤ`; Servatius's centralizers stated there | holds | none |
| 2.1 linearity | `D_∞`, matrix `[[2, −2], [−2, 2]]` | `s₁s₂ = [[3, −2], [2, −1]]`, trace 2, det 1, not `I` | holds | none |
| 2.2 moment-angle complex | 5-cycle | 32, 80, 40 cells, `χ = −8 = 32·(1 − 5/2 + 5/4)`, genus 5 | holds | none |
| 3.1 residual torsion-free nilpotence | HW08 before Theorem 1.5; `(1 + x)^k` | Droms cited there; `k x ≡ 0` in a torsion-free degree part | holds | none |
| 3.3 linearity and residual finiteness | `g ≠ 1` with letters in finite `T` | `ρ_T(g) = g ≠ 1` in `A_T ≤ GL(2|T|, ℤ)` | holds | none |
| 4.1 stability | HW08 Lemmas 3.5, 3.7, Corollaries 3.6, 3.8, 3.9 | six product properties; five pullback cases, same side conditions | matches source | none |
| 4.2 parity covers | Klein-bottle square, kernel of the map to `(ZMod 2)²`; HW08 Lemma 3.11, Proposition 3.10, Remark 6.8 | walls `{a₀₀, a₁₁}`, `{a₁₀, a₀₁}`; at `(0,0)` the two `a`-edges lie in different walls; two-sided | holds | none |
| 4.3 Salvetti characterization | HW08 Definition 3.14, Lemma 3.15, Corollary 3.16, Lemma 4.1, Theorem 4.2; `∂[0,1]³` | immersion iff no direct self-osculation; triangle onto a full subgraph, but the 2-simplex has no preimage | matches source | none |
| 4.4 compact special = convex in `A_Γ` | `H = 1`; `H = A_Γ`; `⟨a⟩ ≤ ℤ²` | point; `S_Γ`; circle | holds | none |
| 4.6 algebraic consequences | HW08 Theorems 1.1, 1.5, 4.4, Lemma 4.5; Klein bottle group; `ZMod 2` | `SL_n(ℤ)`; `b a b⁻¹ = a⁻¹` forbids a bi-order; torsion | holds | none |
| 5.1 clean and special maps | HW08 Definitions 6.1, 6.2, Lemma 6.3, Remark 6.4, Lemmas 8.2, 8.4, Remark 8.3; carrier of a fully clean hyperplane | `e, f, f′` pairwise adjacent in a flag link span a 3-cube, so the square of `f, f′` lies in the carrier | holds | none |
| 5.2 canonical completion | HW08 Proposition 6.5, Remark 6.6 (1), Corollary 6.7; `A` a vertex | vertex set `A⁰ × B⁰`, degree `|A⁰|`; `b · v = v`, `C = B` | matches source | none |
| 5.3 retraction of `π₁` | HW08 proof of Theorem 7.3 | `j_* r_*` a retraction of `Γ′` onto `H`; `H = f⁻¹(1)` for `g ↦ g⁻¹ρ(g)` | matches source | none |
| 6.1 double cosets | `g = kr`; `ρ_T(A_U)` | `g⁻¹ḡ = r⁻¹r̄`; `A_{T ∩ U} ⊆ A_U` | holds | none |
| 6.2 quasiconvex subgroups | HW08 Theorems 1.3, 7.3, Corollaries 7.4, 7.9, Lemma 7.5; `⟨ab⟩ ≤ ℤ²` | `(R + D)` estimate; `aⁿ` at distance `n` for `{a, b}` | holds | none |
| 6.3 hyperplane double cosets | HW08 Definition 9.5, Lemma 9.6, Proposition 9.7 | `r(N(H_b′)) = N(H_b′) ∩ N(H_a′)`; `ρ(K_b′) ⊆ K_b′` | matches source | none |
| 6.4 largeness | Agol 2013 Corollary 1.2; `ℤ`, finite groups | non-elementary there; rank `1 + [F : F′] ≥ 2`; excluded by `¬ IsVirtuallyCyclic` | holds | none |
| 6.5 graph products | `ZMod 3`; `ZMod 3 ∗ ZMod 3` | tripod, `K = 1`; index 9, `χ = 9·(−1/3) = −3`, rank 4 | holds (Hag08 unread) | none |
| 7.1 self-interaction radius | lift `g H̃` in the cover of the normal core `N`; `2 × 2` torus | bad elements `g Λ bᵢ Λ g⁻¹`, `N ∩ Λ bᵢ Λ ⊆ Γ′ ∩ Λ bᵢ Λ = ∅`; carriers `[2k, 2k+1] × ℝ` at distance 1 | holds | none (earlier C01 repaired) |
| 7.2 converse (HW08 Theorems 8.13, 1.4, Lemma 8.11, Corollary 8.9) | Möbius band; genus `g` surface cut into `4g` squares | one-sided core, annulus cover special; links of lengths `4g`, 4, `4g` | holds | none |
| 7.4 iff (AGM Remark 2.2; Lean) | finite `G` on a point; infinite `G` on a point; `ℤ` on the line | `⊥ ≅ ⊥ ≤ A_∅` and every subset closed; not proper, excluded; circle | holds | none |
| 7.5 Minasyan | Lemmas 2.3–2.5; `A = 2ℤ`, `B = 3ℤ` | `Θ`, `C₀ = max|x| + ε`; `N₁ = (N + c + 2C₁)/λ`; `A′ = B′ = 6ℤ` admissible | holds | none |
| 8.1 RFRS groups | Agol 2008 Definition 2.1 and after, proof of Corollary 2.3; Heisenberg | `g (Gᵢ)_r g⁻¹ = (g Gᵢ g⁻¹)_r`; `z^{m²} = [xᵐ, yᵐ]` | holds | none |
| 8.2 Agol for right-angled Coxeter groups | `D_∞` tower | `|Eᵢ| = 2ⁱ`; `K_{E₁} = ⟨s₂, s₁s₂s₁⟩ ∋ (s₂s₁)²`; `Gᵢ = ⟨(s₁s₂)^{2ⁱ}⟩` | holds | none |
| 8.3 virtually RFRS | `S⁺(g, 0)`, `S⁻(g, 0)`; Klein bottle group | `4(2 − 2g) = (g − 1)(−8)`, genus `4g − 3`; `2(2 − g) = 2 − 2(g − 1)`; `G_r = ⟨a⟩ ≤ G₁ = ⟨a, b²⟩`, `b a² b⁻¹ = a⁻²` | holds | C01 (locator) |

Supplier citations (every section is new to main; each cited section was opened on main):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 0.7 | CoarseGeometryOfGroupsDictionary §§3.1, 4.1, 4.2 | yes | yes | `IsHyperbolicWith`, `IsQuasiconvex` identical to its `Suggested.lean`; independence of the generating family in §4.2 |
| 6.5 | CoarseGeometryOfGroupsDictionary §4.2 | yes | yes | `IsQuasiconvex P H K` for any family `P` |
| 0.9 | FreeGroupsAndLimitGroups §§4.7, 4.8 | yes | yes | §4.8: a free action gives a free group |
| 8.1 | FreeGroupsAndLimitGroups §4.11 | yes | yes | Kurosh, item (1) |
| 8.3 | FreeGroupsAndLimitGroups §§6.0a, 6.1a, 6.4 | yes | yes | `χ′ = n·χ`, orientability kept; face group, not `π₁` (C01) |
| 1.1 | FinitenessAndDualityOfGroups §5.2 | yes | yes | `cd_R G ≤ gd G`, for `G : Type` |
| 1.1 | ClassifyingSpaces Layer 2 | yes | yes | Hausdorff CW `K(G, 1)` |

- **Source locators checked against the text:** more than 60 in HW08 (authors' corrected preprint; §§1–4, 6–9 and Appendix 13), 8 in DK18, 3 in Roller (Proposition 10.2, Theorem 10.3 items (i)–(iii), (v), (vi), Theorem 11.9), 3 in Minasyan, 3 in Agol 2008, 1 each in Agol 2013, AGM and Charney; all support the statements as written.
- **Library and roadmap declarations opened:** `IsHyperbolicWith` and `IsQuasiconvex` in `TauCetiRoadmap/CoarseGeometryOfGroupsDictionary/Suggested.lean`, identical to the copies here; the name resolver reports no Mathlib or Tau Ceti name of the README missing at the pins, and the file elaborates against them.
- **Cross-roadmap citations:** 11 section citations into 4 roadmaps on main, all resolved; the five roadmaps named in Layer 0 are open pull requests and are not cited on any `*Needs:*` line.
- **Automatic checks:** the dependency check prints `depcheck: 54 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line; the section check prints `sections: 0 finding(s)`.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits with 35 `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide`) closes none of the 35 theorems.
- **Signatures:** the 78 elaborated types were compared with the README statements; no binder is lost, and `[Finite V]` or `[Fintype V]` stands where the README says finite Γ.
- **Description and other changes:** the title and description agree with the head (a new roadmap, four roadmap suppliers on main, five theories stated in Layer 0, four consumers); nothing outside the folder changes.
- Downstream use: "virtually compact special groups are virtually RFRS" (VirtualFibering, VirtualPropertiesOfThreeManifoldGroups), 4 clauses: virtually compact special → `IsVirtuallyConvexInRAAG` (4.4); convex subgroup → `IsConvexSubgroup` (1.4); RFRS → `IsRFRS`, `rationalDerivedSubgroup` (8.1); route → 4.4, 8.1, 8.2, 0.1.
- Downstream use: 7.4 (CubulatedHyperbolicGroupsAreVirtuallySpecial), 5 clauses: hyperbolic → `IsHyperbolicGroup` (0.7, CoarseGeometryOfGroupsDictionary §4.1); CAT(0) cube complex → `CubeComplex.IsCAT0` (0.2); proper cocompact cubical action → 0.8; quasiconvex → `IsQuasiconvex` (CoarseGeometryOfGroupsDictionary §4.2); separable → `IsSeparable` (0.9).
- Downstream use: 6.2 in group form (CubicalHierarchiesAndCombination), 4 clauses: hyperbolic → as above; virtually compact special → 4.4; quasiconvex for any finite family → 0.7; separable → 0.9.

Overlap check: read CATZeroCubeComplexes, CubicalHierarchiesAndCombination, PolyhedralAndCubicalComplexesDictionary, ResidualFinitenessAndSubgroupSeparability, CubulatedHyperbolicGroupsAreVirtuallySpecial, VirtualPropertiesOfThreeManifoldGroups, RightAngledArtinGroups, VirtualFibering (open) and CoarseGeometryOfGroupsDictionary, FreeGroupsAndLimitGroups (main); GraphsOfSpaces (main) has no cube complex or right-angled group content. Shared objects: `A_Γ`, normal forms and the Davis–Januszkiewicz embedding, owner RightAngledArtinGroups (which leaves linearity, residual finiteness and the Salvetti complex out of its scope); cube complexes, hyperplanes and the definitions of special, owner PolyhedralAndCubicalComplexesDictionary; CAT(0) cube complexes and the Davis complex, owner CATZeroCubeComplexes; separability and Haglund's separation, owner ResidualFinitenessAndSubgroupSeparability; hyperbolic groups and quasiconvexity, owner CoarseGeometryOfGroupsDictionary. Layer 0 states these without owning them; no object has two owners.

Source independence: 14 passages compared with 8 sources (HW08, Agol 2008, Agol 2013, AGM, Minasyan, Roller, DK18, Charney), none shared beyond formulas and lists of hypotheses; largest share HW08, 82 of 162 source mentions; contents compared with HW08: Layers 4–7 meet its §§3–4, 6, 7, 8–9 in the order the needs force (5.2 needs 4.3; 6.2 and 6.3 need 5.2 and 5.3; 7.3 needs 6.3), its §§5 and 10 absent, each layer mixing in Hag08, Minasyan or AGM: independent. Hag08 could not be read.

Research link: Layers 4–7 are Haglund–Wise's special cube complexes (2008) and Layer 8 the RFRS groups of Agol's fibering criterion (2008), the group theory behind Agol's virtual Haken theorem (2013, Corollary 1.2) and Agol–Groves–Manning (2016, Remark 2.2); rests on the README overview and on those texts as read.

Scope: mainstream mathematics — Haglund–Wise, Geom. Funct. Anal. 17 (2008); Agol, J. Topol. 1 (2008); Agol, Doc. Math. 18 (2013); Minasyan, J. Algebra 304 (2006); Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund, Geom. Dedicata 135 (2008). Venues as on the arXiv records and publisher pages; texts read from arXiv and Haglund's page.

## Deferred findings

- D01 — stands

## Not verifiable

- Hag08 (Geom. Dedicata 135): paywalled, no author or arXiv copy found. Theorem B, Lemmas 4.23 and 4.25, Corollary 4.24, Theorem H and §§1.6, 4.4 are unchecked; the mathematics of 6.5, 0.6 (bounded hulls) and 0.10 (separation) was checked by hand.
- Duchamp–Krob (Semigroup Forum 45), cited in 3.1 without a locator: not read; the route of 3.1 was checked by hand.
- GMRS Lemma 2.7 (through Agol 2013, Remark A.6), Hatcher Proposition 1.26, and Servatius, Droms, Davis–Januszkiewicz and Wise (CBMS), cited through other texts: not opened.

## Source issues

- **Misprint** in HW08 at Corollary 6.7, p. 23: the source says the embedding goes from A to B and the cellular map from B to A; it should be j from A to C(A, B) and r from C(A, B) to A; affects nothing.
- **Gap** in HW08 at Lemma 9.6, p. 35: the source states it for any nonpositively curved virtually special complex, but its proof uses Remark 6.8, which assumes compactness; it should assume X compact; affects a stated result.
- **Gap** in HW08 at Corollary 7.9, p. 27: the source reduces to the C-special case by Lemma 7.5, which is about quasiconvex subgroups of hyperbolic groups; it should use a combinatorial analogue without hyperbolicity; affects the proof.
- **Gap** in AGM at Remark 2.2, p. 3: the source cites HW08 Theorems 1.3 and 1.4, stated for fundamental groups of compact complexes, for groups that may have torsion; it should first pass to a torsion-free finite-index subgroup; affects the proof.
- **Misprint** in Agol 2013 at Corollary 1.2, p. 1: the source says "The G is"; it should be "Then G is"; affects nothing.

## For the human reviewers

- none
