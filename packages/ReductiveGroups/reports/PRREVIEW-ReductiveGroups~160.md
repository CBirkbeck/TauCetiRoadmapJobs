# Review of ReductiveGroups (pull request #6318 at 1664d81)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `7466abf`. We checked the new §9D.10 (inner twists over an arbitrary field) by computation: the cocycle, equivalence and composition identities, the bijection with `H¹(F, G_ad)`, both halves of the route to the quasi-split inner form, and the four tests in characteristics 0, 2 and p. We also checked the sections of SchemeAndStackFoundations and ModularCurves it cites, who owns inner twists among the other roadmaps, the dependency check and the elaboration. There is no finding. Accepted, with three small corrections and three format notes, none blocking: another open pull request adds a different §9D.10; the route uses an exact sequence of torsor classes that no cited section supplies; and EndoscopicTransferAndUnitaryTraceComparison §1.6 already states the characteristic-zero case on main. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different section under the same id §9D.10

The RiemannHypothesisForDirichletLFunctions pull request (#3027) appends `### 9D.10 Unitary groups of Hermitian spaces` at the same place, right after §9D.9, so the two heads conflict in this README and one id names two sections. The second to merge renumbers its addition and its citations: if #3027 merges first, the section added here becomes §9D.11, and so do its citations in LanglandsParametersAndPacketsDictionary (README lines 232–282, 449, 545, 1189 and 1268). The generated merge-order paragraph of the description lists #3027 as a revision whose numbering this pull request cites. The only ReductiveGroups id the consumer cites that main lacks is §9D.10, and it means the section added here. So that entry records the collision, not a dependency on #3027's content.

## C02 — The route to the quasi-split inner form uses the exact sequence of torsor classes, which no cited section supplies

An implementer who follows the *Needs:* line (lines 5877–5879) finds torsor classes and the twisting bijection, but not the exactness and connecting map that both halves of the route rest on. The existence half identifies the fibre of `H¹(F, Aut(G*)) → H¹(F, Out(G*))` over the base point with the image of `H¹(F, G*_ad)`: that is exactness at the middle term. The uniqueness half reads the fibre of `H¹(F, G*_ad) → H¹(F, Aut(G*))` over the base point as the image of `Out(G*)(F)` under the connecting map. It then kills that image by the surjectivity of `Aut(G*)(F) → Out(G*)(F)`, which is exactness at `Out(G*)(F)`.

SchemeAndStackFoundations §1.15 defines torsor classes as §2.3's `NonabelianH1`. §1.16 gives contracted products, `twistingBijection` and the classification of forms. The `connecting` map and `exact_sequence` (`1 → A(C) → B(C) → Q(C) → H¹(A) → H¹(B) → H¹(Q)`, exact as pointed sets) are in §2.3. Neither the *Needs:* line nor the contract *From TauCetiRoadmap.SchemeAndStackFoundations* (lines 1180–1194) cites §2.3. The repair is to add "§2.3 for the exact sequence of torsor classes and its connecting map" to the *Needs:* line, and to add a sentence naming §2.3 at the end of that contract.

## C03 — EndoscopicTransferAndUnitaryTraceComparison §1.6, on main, states the characteristic-zero case of §9D.10

Once this change merges, two roadmaps on main state the definition of an inner twist, its bijection with `H¹(F, G_ad)`, the composition cocycle and the quasi-split inner form, and neither points to the other. EndoscopicTransferAndUnitaryTraceComparison §1.6 states them for a field of characteristic 0. Its composition formula is the same, `c_{ηψ}(σ)=ψ⁻¹ c_η(σ) ψ · c_ψ(σ)`, and its Checks cover the same ground (GL₂ and D^×, tori, U(n)). ReductiveGroupsPartIII §1.4 cites it for inner twists and their composition.

§9D.10 is the right owner, for three reasons. ReductiveGroups supplies that roadmap, whose scope says ReductiveGroups Layers 7 and 9 own pinned forms. The consumer needs positive characteristic. A citation from here to that roadmap would close a cycle. Nothing in this folder changes. A separate pull request on EndoscopicTransferAndUnitaryTraceComparison would cite §9D.10 for the definition, the classification, the composition and the quasi-split inner form, and keep its transfer statements (i)–(iii).

## N01 — No test separates equivalence classes of inner twists from isomorphism classes of the groups

A Check that would: for `GL₃` over a p-adic field, `H¹(F, PGL₃) = ℤ/3` gives three classes (`M₃`, D and `D^op` for D of invariant 1/3), but only two groups. `x ↦ x⁻¹` is an F-isomorphism `D^× ≅ (D^op)^×` that induces the outer automorphism over `F^sep`. The same pair is a negative control for "an inner twist between two quasi-split groups therefore has the trivial class": the inner twist from `D^×` to `(D^op)^×` joins two isomorphic, non-quasi-split groups and has a nontrivial class.

## N02 — §9D.10 cites no source

The README already uses Conrad, *Reductive Group Schemes*, for §§9D.3–9D.5, and its §7.2 would give locators here. Proposition 7.2.2 (p. 252) says the fibres of `H¹(k, Aut) → H¹(k, Out)` are the classes of mutual inner forms. Propositions 7.2.11 and 7.2.12 (p. 258) give existence of a quasi-split inner form, and its uniqueness up to isomorphism over a semi-local base. The finer uniqueness up to an inner automorphism stays derived in the route.

## N03 — The Downstream consumers section does not name LanglandsParametersAndPacketsDictionary as the consumer of §9D.10

That roadmap uses §9D.10 in its §§1.1–1.2 and its Layer 1 Dependencies. One sentence in Downstream consumers would let a reader of this roadmap find it.

## Verified sound

### Adversarial table (the statements the change adds)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Definition: inner twist with `c_ψ(σ) ∈ G_ad(F^sep)`; equivalence | SU(2) over ℝ, `ψ : SL₂,ℂ ≅ SU(2)_ℂ` | `c(σ) = Int(J)`, `J = [[0,1],[−1,0]]`; `J·J̄ = −I`: a cocycle in `PGL₂(ℂ)`, not in `SL₂(ℂ)` | holds; `G_ad` is needed | none |
| `G(F^sep) → G_ad(F^sep)` can fail to be onto only in characteristic p | char 0 (Z smooth); `SL_p`, F imperfect | `H¹(F^sep, Z) = 0`; cokernel `F^sep×/(F^sep×)^p ≠ 1` | holds | none |
| Bullet 1: continuous cocycle; class depends only on equivalence | general; σ fixing the field of definition F′ of ψ | `c(στ) = c(σ)σ(c(τ))`; `c = 1` on `Gal(F^sep/F′)`; `ψ′ = fψInt(g)⁻¹` gives `g c(σ) σ(g)⁻¹` | holds | none |
| Bullet 2: bijection onto `H¹(F, G_ad)`; inverse `P ×^(G_ad) G` | `G = 𝔾_m`; `G = 1`; F separably closed; `GL₂` over ℝ | point; point; point; two classes `M₂(ℝ)`, ℍ ↔ `GL₂`, `ℍ^×` | holds | none |
| Bullet 3: `c_(η∘ψ)(σ) = ψ⁻¹(c_η(σ))·c_ψ(σ)`; `ψ⁻¹` an inner twist | symbolic; product in reversed order as wrong variant | `ψ⁻¹η⁻¹σ(η)σ(ψ) = Int(ψ⁻¹c_η)Int(c_ψ)`; `c_(ψ⁻¹)(σ) = ψ(c_ψ(σ))⁻¹`; reversed order wrong for noncommuting values | holds | none |
| Bullet 4: quasi-split inner form, unique up to an inner automorphism | SU(2)/ℝ → `SL₂`; compact U(3)/ℝ → U(2,1); `GL₂`, `ψ₂ = ` transpose-inverse | `f = ψ₂⁻¹ψ₁` outer and `f⁻¹ψ₂⁻¹ψ₁ = id` | holds; f must range over all F-isomorphisms, as stated | none |
| Route: F-pinning by Γ-transport of root vectors | quasi-split `SU₃` for E/F | Δ = {α₁, α₂}, one Γ-orbit, field of definition E; `X_α₂ := σ(X_α₁)`; pinning Γ-stable | holds | none |
| Route: fibre of `H¹(F, G*_ad) → H¹(F, Aut G*)` over base point trivial | `GL₂`/ℝ; non-quasi-split `D^×`, D of invariant 1/3 over `ℚ_p` | `Aut(GL₂)(ℝ) → Out(GL₂)(ℝ) = ℤ/2` onto, fibre one point; D has no anti-automorphism, so fibre two points | holds under quasi-splitness | N01 |
| Test: `GL₂`, `H¹(F, PGL₂) = ℤ/2`, any characteristic | `F = ℚ_p`; `F = 𝔽₂((t))` | degree-2 central simple algebras: `M₂(F)` and the unique quaternion division algebra; `Br(F)[2] = ℤ/2` in both | holds | none |
| Test: a torus has only the trivial inner twist | `𝔾_m`; norm-one torus | `T_ad = 1`, `H¹` a point; ψ Γ-equivariant, hence defined over F | holds | none |
| Test: unitary group outer, not inner, for every `n ≥ 1` | n = 1, n = 2 | centre U(1), Galois acts by −1 on `X* ≅ ℤ`; inner forms of `GL_n` have centre `𝔾_m` | holds | none |
| Test: `SL_p`, F separably closed, `F ≠ F^p` | p = 2, `F = 𝔽₂(t)^sep` | lifts `λ·diag(t,1)` have determinant `λ²t ≠ 1`, as t is not a square | holds | none |

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9D.10 | SchemeAndStackFoundations §1.13 | yes, on main | yes: group algebraic spaces and actions | |
| §9D.10 | SchemeAndStackFoundations §1.14 | yes, on main | not used directly | inside the cited range |
| §9D.10 | SchemeAndStackFoundations §1.15 | yes, on main | yes: classes of fppf torsors as `NonabelianH1`; for smooth `G_ad` fppf equals étale | |
| §9D.10 | SchemeAndStackFoundations §1.16 | yes, on main | yes: contracted product with a G-space, `twistingBijection`, forms ↔ `H¹(Aut)` | |
| §9D.10 | ModularCurves §0.5 | yes, on main | yes: effective descent of affine schemes and group objects along affine flat maps; Galois descent is a case | |
| §9D.10 (route) | SchemeAndStackFoundations §2.3 (not cited) | yes, on main | yes: `connecting`, `exact_sequence` | C02 |

- Source locators checked: the change cites none. Conrad, *Reductive Group Schemes*, §7.2 (conrad-rgs lines 10360–10720: Propositions 7.2.2, 7.2.11, 7.2.12, pp. 250–259) was read for comparison, with its page numbers checked against Theorem 6.1.16 on p. 196.
- Cross-roadmap citations resolved on main (29d0e23): six, in the table above. Internal citations resolved: §§7.1–7.3, 9D.3–9D.5, 9D.8.
- Ownership read: EndoscopicTransferAndUnitaryTraceComparison §1.6 and its scope; ReductiveGroupsPartIII §1.4; ReductiveGroupsPartII RG2.1.1, RG2.5.1; LieHighestWeightPartII §0.2, which is about Lie-algebra inner twists, another object; the READMEs of the 28 open roadmap pull requests, where only LanglandsParametersAndPacketsDictionary mentions inner twists; and #3027's §9D.10.
- Lean: `Suggested.lean` is unchanged since the merge base. Layer 9D carries no signatures there, so the addition needs none.
- Automatic checks: all passed. The bare `import Mathlib` note is about form and is never a finding.
- Dependency check: `depcheck: 26 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else.
- Seeded sample (§§1.1, 3.1–3.5, 4.1–4.2, 6.1–6.3, 7.1–7.2, 8.1–8.2): none lies in the changed text or in text the change affects, so none was re-verified in this change review.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras and FlagVarieties; none states inner twists. One shared object lies outside those lists: inner twists and the quasi-split inner form, which EndoscopicTransferAndUnitaryTraceComparison §1.6 states in characteristic 0. Its owner is ReductiveGroups §9D.10 (C03).

Downstream use: LanglandsParametersAndPacketsDictionary §1.1 (an inner twist over a local field induces a Γ-equivariant isomorphism of based root data, compatible with equivalence), 4 clauses: inner twist and its equivalence → §9D.10; `G_ad(F^sep)` and its conjugation action → §§9D.4–9D.5; based root datum with Γ-action → §7.2 and ReductiveGroupsPartII RG2.5.1; local field of any characteristic → §9D.10's arbitrary F.

Source independence: changed passages only. Seven passages of §9D.10 (the definition, four claims, the route and the tests) were compared with one source (conrad-rgs §7.2, pp. 250–259) and with EndoscopicTransferAndUnitaryTraceComparison §1.6. The longest shared run is a formula-forced phrase of about nine words (the fibre of `H¹(Aut) → H¹(Out)` through the class of G). §9D.10 cites no source, so no source has a share. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: §9D.10 gives, over every field, the inner twists and quasi-split inner forms of Conrad, Reductive Group Schemes (2014), §7.2. Kaletha's rigid inner forms (2016) and the local Langlands vocabulary of LanglandsParametersAndPacketsDictionary are built on them. This rests on conrad-rgs §7.2, read here, and on that README's citation of Kaletha.

## Not verifiable

- Kaletha, *Rigid inner forms of real and p-adic groups*, §1, and Serre, *Galois Cohomology*, I §5, are not in the sources cache, so the wording of §9D.10 was not compared with them. The definitions there are forced by the mathematics.

## Source issues

- none

## For the human reviewers

- none
