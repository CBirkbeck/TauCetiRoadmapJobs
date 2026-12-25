# Review of ComplexComparisonPartII (pull request #8696 at 9f9093e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 168 changed lines since `15e52f0`. It checked the three supplier sections the pull request adds (§C-1.6, §C0.8 and §C1.10), their sources and supplier citations, and their Checks. Changes are needed for two findings. First, neither new section says which notion of a proper map it uses. Under the topological reading of its source, §C0.8 admits non-Hausdorff resolutions, to which §C1.10's coherence theorem does not apply. Second, §C0.8 defines blow-ups through the blow-up of a complex manifold along a submanifold, which nothing constructs. There are two small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — Neither new section says which properness it means, and under the topological reading §C0.8 admits non-Hausdorff resolutions to which §C1.10 does not apply

SeveralComplexVariablesDictionary §4.6 defines the geometric genus as `dim (R¹π_*O_Ṽ)_x` "for a resolution". It gets finiteness from §C1.10 and existence from §C0.8. With a non-Hausdorff resolution that stalk is infinite-dimensional, so a reader cannot tell whether the two sections fit together.

**What the README says.**
- §C-1.1 (line 270) defines a proper analytic morphism as relatively separated, with compact preimages over Hausdorff charts. It imposes no global Hausdorff axiom on analytic spaces.
- The Conventions (line 116) make manifolds Hausdorff only in C1, C5 and C7, not in C0.
- §C0.8 (line 888) asks for "a proper holomorphic map `π : Ṽ → V` from a complex manifold `Ṽ`", citing Popescu-Pampu, Definition 2.32. That definition calls a map proper when preimages of compact sets are compact.

**The witness.** Take `V = {xy = 0}` and `Ṽ = L ⊔ ℂ`, where `L` is two copies of `ℂ` glued along `ℂ*`. Map both copies of `L` by `t ↦ (t, 0)` and `ℂ` by `t ↦ (0, t)`.
- The map is topologically proper and biholomorphic over `V ∖ {0}`, and it matches the two components with the two components.
- Mayer–Vietoris gives `H¹(L ∩ π⁻¹(B), O) = O(D*)/O(D)` over small balls `B`, so `(R¹π_*O)_0` contains the independent classes `z⁻ⁿ`.
- The map is not relatively separated (the two origins), so it is not proper in §C-1.1's sense.

**The same split in §C1.10.** Its last Check (line 1621, "Hausdorffness cannot be dropped") holds for topological properness. Under §C-1.1's notion, the map from the glued `P¹`s to a point is not proper. Moreover, the Hausdorff hypothesis on `X` follows over the Hausdorff charts of `Y`.

**Smallest repair.**
- In §C0.8, write "from a Hausdorff complex manifold `Ṽ`", or "proper in the sense of §C-1.1".
- In §C1.10, write "proper holomorphic map (preimages of compact sets are compact)". The last Check then stands as written. This is also Shen–Yu's convention (§1.3) and Popescu-Pampu's.

## R02 (P2) — §C0.8 defines blow-ups through "the blow-up of `Ω` along `C`", which no section, supplier or library constructs

**Why it matters.** The resolution theorem of §C0.8 is stated as a composite of blow-ups along closed submanifolds of any dimension. Without an owner for the ambient blow-up, neither the definition nor the theorem can be written.

**How I know.**
- §C0.8 (lines 893–896) takes the strict transform "in the blow-up of `Ω` along `C`" and cites Popescu-Pampu, Definitions 2.38 and 2.41.
- Definition 2.41 characterises that blow-up by four properties and says only that one may show it exists (printed p. III–15).
- The `*Needs:*` line of §C0.8 cites ComplexKahlerGeometry §1.2 for submanifolds and nothing for blow-ups.
- Tau Ceti's `TauCeti/AlgebraicGeometry/Blowup/` is algebraic.
- No roadmap on main or in an open pull request constructs the blow-up along a submanifold of positive dimension. ComplexKahlerGeometry §7.4 constructs the incidence blowup of the origin of a complex vector space, and FourManifolds §6.1 the blow-up of a complex surface at a point.

**Smallest repair.** Add one sentence to §C0.8, and add ComplexKahlerGeometry §7.4 to its `*Needs:*` line:

> Construct the blow-up of `Ω` along `C`: in holomorphic coordinates with `C = U × {0} ⊂ U × ℂᵏ`, it is `U` times ComplexKahlerGeometry §7.4's incidence blowup of `0 ∈ ℂᵏ`; prove that it is independent of the coordinates and glues (Popescu-Pampu, Definition 2.41).

## C01 — The lists the change leaves as they were no longer describe what the roadmap uses and supplies

Four lists still describe the roadmap as it was before these sections:
- **Layer C-1 Dependencies (line 542).** It names ComplexKahlerGeometry K3–K4 only. §C-1.6 also uses ComplexKahlerGeometry §1.2, Mathlib `VectorField.mlieBracket`, `Manifold.IsSubmersion` and `ContinuousMap.compactOpen`, and Tau Ceti `TauCeti.holomorphicStructureSheaf`.
- **Layer C0 Dependencies (line 955).** It names neither ComplexKahlerGeometry §1.2 nor ResolutionOfSingularitiesCharacteristicZero, though §C0.8 uses §1.2 and §7.5.
- **The supplier contract (line 6945).** It still says ResolutionOfSingularitiesCharacteristicZero "Layers 1–6" supply this roadmap.
- **Downstream consumers (line 6010).** It does not name SeveralComplexVariablesDictionary, which uses §C-1.6 in §§2.1, 2.2 and 2.6, and §§C0.8 and C1.10 in §4.6.

A reader who plans from these lists misses the new edges. Appending the entries is allowed to a supplier addition and would fix it.

## C02 — The description does not say which sections it adds to ComplexComparisonPartII

The description says "Supplier additions: `TauCetiRoadmap/ComplexComparisonPartII` (new sections at the end of a layer…)". It adds three sections, at the ends of three layers. This would be accurate:

> adds §C-1.6 (holomorphic vector fields and holomorphic submersions of complex spaces), §C0.8 (resolution of complex analytic germs) and §C1.10 (Grauert's direct image theorem), each at the end of its layer; no existing line changes.

## Previous findings

The previous review was of another pull request, at `27aa4b1`, and raised no finding.
- **C01.** It concerned that pull request's description and does not apply here.
- **N01.** It noted that #3027 adds §C7.12 with a different `*Needs:*` line. That text is untouched by this change, and the description orders #3027 before this pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §C-1.6 bracket Check | `[∂_z, z∂_z]`, `[z∂_z, z²∂_z]`, `[∂_z, z²∂_z]` with Mathlib `lieBracket V W = DW·V − DV·W` | `1·1−0 = 1`; `2z·z − z² = z²`; `2z`; `e=∂_z, h=−2z∂_z, f=−z²∂_z`: `[h,e]=2e, [h,f]=−2f, [e,f]=h` | holds | none |
| §C-1.6 fields ↔ derivations | `Y = ℂ`: `a∂_z ↦ (f ↦ af′)`, inverse `D ↦ D(z)`; `c₀` with `v = (1,1,…) ∈ ℓ^∞` | on `f = ℓ ∈ ℓ¹`: `v(ℓ) = ℓ(V(x))` forces `v ∈ c₀`; `(1,1,…) ∉ c₀` | holds; Check correct | none |
| §C-1.6 vertical fields | `[V,W](f∘π)` for vertical `V, W`; `π = pr₂` on `ℂ²` | `V(0) − W(0) = 0`; `(a∂₁+b∂₂)(g(z₂)) = b g′ = 0 ∀g ⇒ b = 0` | holds | none |
| §C-1.6 submersion ⇔ `IsSubmersion` | `z ↦ z²` at `0`; Mathlib `IsSubmersion` (`Geometry/Manifold/Submersion.lean`), one global complement | `dπ(0) = 0`; fibres of 2 points near `0`, 1 at `0`; fixed models give constant fibre dimension | holds | none |
| §C-1.6 cusp Check | `(2x∂_x+3y∂_y)(y²−x³)`; `∂_x(y²−x³)` | `6y²−6x³ = 6(y²−x³)`; `−3x²`, not in the ideal (at `y=0`, `x² = −h·x³` impossible) | holds | none |
| §C0.8 resolution (definition) | Popescu-Pampu Definition 2.32 (1)–(4); `Ṽ = L ⊔ ℂ → {xy=0}`, `L` the doubled-origin line | matches 2.32; witness topologically proper, not relatively separated; `(R¹π_*O)_0 ⊇ span{z⁻ⁿ}` | R01 | Hausdorff `Ṽ` |
| §C0.8 blow-up of `V` along `C` | Definitions 2.38, 2.41; owners searched | strict transform matches 2.38; `Bl_C Ω` for `dim C > 0` constructed nowhere; ComplexKahlerGeometry §7.4 and FourManifolds §6.1 only blow up points | R02 | construct here |
| §C0.8 cusp Check | chart `y = vx`; chart `x = uy` | `x²(v²−x)` → `v² = x`, `t ↦ (t², t³)`; `y²(1−u³y)`, misses `E` | holds | none |
| §C0.8 node Check | charts of `Bl₀ℂ²` | strict transforms `v = 0`, `u = 0` meet `E` at `[1:0]`, `[0:1]`: disjoint, 2 components | holds | none |
| §C0.8 point blow-up Check | `Bl₀ℂ² → ℂ²`, `Sing ℂ² = ∅` | fibre over `0` is `P¹`, so not biholomorphic over the regular locus `ℂ²` | holds | none |
| §C0.8 theorem and route | ResolutionOfSingularitiesCharacteristicZero §7.5 hypotheses; Popescu-Pampu Theorem 2.40 and its later remark | `O_{V,x}` reduced, excellent, `ℚ`-algebra; centres disjoint from preimage of `Reg`; components biject (regular locus dense) | holds | none |
| §C1.10 theorem | Shen–Yu Theorem 0.1, §1.1 (Hausdorff spaces), §1.3 (topological properness) | as stated, with Hausdorff spaces and topological properness | holds; R01 on reading | none |
| §C1.10 `P¹ → pt`, `O(−2)` | Serre duality with `K = O(−2)` | `h¹ = h⁰(O) = 1`, `h⁰(O(−2)) = 0` | holds | none |
| §C1.10 `z ↦ z²` | even/odd split on `f⁻¹(W)` | `F = g(z²) + z h(z²)`, free of rank 2; finite map has `R^q = 0`, `q ≥ 1` | holds | none |
| §C1.10 `j : ℂ* → ℂ` | stalk `M` at `0` | `z` invertible on `M` (`1/z`), `M ≠ 0`, Nakayama gives not finitely generated | holds | none |
| §C1.10 Hausdorff Check | two `P¹` glued along `P¹∖{0}` to a point | Mayer–Vietoris: `H¹ = O(ℂ)/(ℂ+ℂ) = O(ℂ)/ℂ`; diagonal not closed `(0₁,0₂)` | true for topological properness only | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| C-1.6 | ComplexKahlerGeometry §1.2 | yes (main) | yes | joint holomorphic implicit map on complex manifolds, for the converse of the third bullet |
| C0.8 | ComplexKahlerGeometry §1.2 | yes (main) | yes | holomorphic submanifolds, regular zero sets |
| C0.8 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes (main) | yes | generically reduced noetherian quasi-excellent `ℚ`-schemes, regular centres off the preimage of `Reg(X)`, iso over `Reg(X)` |
| C1.10 | SchemeAndStackFoundations §2.1 | yes (main) | yes | `Sheaf.higherDirectImage`, the sheafification of `V ↦ H^i(u(V), F)`; used as §C0.5 already uses it |

- **Downstream use: SeveralComplexVariablesDictionary §2.2 (the density property and its fibred form), 6 clauses.** Complex manifold → Mathlib manifold on `𝓘(ℂ, E)`, as in §C-1.6. Lie algebra `𝔛_𝒪(Y)` → §C-1.6 (`VectorField.mlieBracket`). Compact-open topology → §C-1.6 (`ContinuousMap.compactOpen`). `ℂ`-complete fields → that roadmap's §2.1. Holomorphic submersion → §C-1.6. Vertical fields → §C-1.6.
- **Downstream use: SeveralComplexVariablesDictionary §4.6 (finiteness and existence of `p_g`), 6 clauses.**
  - Normal surface germ → that roadmap's §4.6 with Mathlib `IsIntegrallyClosed`.
  - Hausdorff representative `V` → §C0.8's hypothesis.
  - Resolution `π` → §C0.8; Hausdorffness of `Ṽ` has no provider (R01).
  - Existence by blow-ups → §C0.8's theorem; the blow-up of `Ω` along `C` has no provider (R02).
  - Coherence of `R¹π_*O` → §C1.10, which needs `Ṽ` Hausdorff (R01).
  - Support at `x` → §C0.8 (biholomorphic over the regular locus).
- **Source locators checked against the texts: 15.**
  - Kusakabe: §1 (the paragraph after Theorem 1.2), Definitions 2.1, 2.2 and 3.1.
  - Forstnerič–Kutzschebauch: §1, Definition 1.2.
  - Popescu-Pampu: Definitions 2.32, 2.38 and 2.41, Theorem 2.40 and the remark after Definition 2.41.
  - Shen–Yu: Theorem 0.1 and the two paragraphs after it, §§1.1 and 1.3.
  - All are correct. Two Kusakabe locators (Definition 2.1; the paragraph after Theorem 1.2) are finer than those the consumer's README gives for the same arXiv v2; checked, correct.
- **Library declarations opened at the pins.**
  - Mathlib: `VectorField.lieBracket` (`Analysis/Calculus/VectorField.lean`), `VectorField.mlieBracket` (`Geometry/Manifold/VectorField/LieBracket.lean`), `Manifold.IsSubmersion` (`Geometry/Manifold/Submersion.lean`), `ContinuousMap.compactOpen` (`Topology/CompactOpen.lean`).
  - Tau Ceti: `TauCeti.holomorphicStructureSheaf` in use, and the algebraic `TauCeti/AlgebraicGeometry/Blowup/`.
- **Cross-roadmap citations resolved: 5, on main.** ComplexKahlerGeometry §§1.2 and 7.4, ResolutionOfSingularitiesCharacteristicZero §7.5, SchemeAndStackFoundations §2.1, FourManifolds §6.1.
- **Automatic checks.**
  - Dependency check: `depcheck: 124 roadmaps, 569 edges, 0 problem(s)`; no UPWARD or CYCLE line.
  - Section check: `sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD block)`.
  - The worker's checks all passed. A run of the gate without the pull request's folder list flagged the consumer's three files as outside the folder. That folder is the pull request's own new roadmap, and the pull request changes nothing else outside the two folders.
- **Elaboration.** `Suggested.lean` is unchanged by this pull request. `lake env lean` gives 10 `declaration uses sorry` warnings and nothing else. The added sections introduce no Lean name of their own.
- **Record and overlaps.**
  - Layers at the merge base: 9, all kept with their ids and titles. 3 headings added, none removed. No fingerprint changes.
  - Open pull requests changing this README: #3027, which conflicts and is ordered first in the description, and #6810, which merges cleanly. No id this README cites is dropped by an open pull request, and no added id is added elsewhere.
  - The seeded sample lies wholly in untouched text and was not re-checked.
- **Filed text: none found.**

Overlap check: read SingularHermitianMetricsAndL2Methods, ComplexKahlerGeometry, RealAnalyticGeometry and ComplexManifolds; nothing shared with §§C-1.6, C0.8 and C1.10. §C5.4h (b)'s analytic principalisation on a manifold is a different statement from §C0.8. ComplexKahlerGeometry §7.4's incidence blowup of a point is the local model R02 asks §C0.8 to cite. FourManifolds §6.1 (point blow-ups of complex surfaces) is a special case of §C0.8's blow-ups, not a second owner of them.

Source independence: changed passages only; 8 passages compared with 4 sources (Kusakabe, Forstnerič–Kutzschebauch, Popescu-Pampu, Shen–Yu); at most 3 consecutive words shared (Shen–Yu's list of functional-analytic tools); largest share among the changed passages' locators: Popescu-Pampu, 5 of 15; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Serre's GAGA (1956), Grothendieck's algebraic de Rham theorem and Artin's comparison (SGA 4 XVI), used by LefschetzPencilsAndVanishingCycles and MotivesAndAlgebraicCycles; the added sections supply Grauert's direct image theorem (1960) and Hironaka's resolution of germs (1964) for genera of surface singularities, and the vector-field Lie algebras of Kusakabe's Oka theorem (2024); README and texts read.

Scope: mainstream mathematics — Grauert's theorem (Publ. Math. IHÉS 5, 1960; Springer Grundlehren 265, 1984) and Hironaka's resolution (Ann. of Math. 79, 1964), venues from Shen–Yu's and Popescu-Pampu's bibliographies; Popescu-Pampu, Winter Braids Lect. Notes 3 (2016), from its cover; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grauert–Remmert, Chapter 10: paywalled and not read. That it gives a proof of the theorem was taken from Shen–Yu's first paragraph after Theorem 0.1.
- Hironaka 1964: not read. The extension to analytic germs rests on Popescu-Pampu's remark after Definition 2.41.
- The journal venues of Kusakabe (Ann. of Math. 199, 2024) and Forstnerič–Kutzschebauch (Anal. Math. 48, 2022): taken from the READMEs, because the arXiv versions read do not print them.

## Source issues

- none

## For the human reviewers

- none
