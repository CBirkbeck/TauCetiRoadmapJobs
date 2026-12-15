# Review of ReductiveGroups (pull request #6318 at 1664d81)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `7466abf`. The change is the one new section §9D.10 (inner twists over an arbitrary field); we recomputed its cocycle, equivalence and composition identities, the bijection with `H¹(F, G_ad)`, both halves of the route to the quasi-split inner form and its four tests, and read every section it cites in SchemeAndStackFoundations, ModularCurves and Layers 7 and 9D. The previous review of this head had no finding to repair, and this one has none. Accepted, with three small corrections and three format notes, none blocking: another open pull request adds a different §9D.10; the route uses the exact sequence of torsor classes, which the *Needs:* line does not cite; and EndoscopicTransferAndUnitaryTraceComparison §1.6 states the characteristic-zero case. Nothing is left for a human to decide.

## C01 — Another open pull request adds a different section under the same id §9D.10

The pull request #3027 (RiemannHypothesisForDirichletLFunctions) appends `### 9D.10 Unitary groups of Hermitian spaces` at the same place, right after §9D.9, and cites it from the overview of this README. The two heads conflict in this file, and one id would name two sections. The second to merge renumbers its addition and its citations: if #3027 merges first, the section added here becomes §9D.11, and with it the citations in LanglandsParametersAndPacketsDictionary (README lines 232, 236, 245, 278, 282, 449, 545, 1189 and 1268). The description already says this; nothing else is decided here.

## C02 — The route to the quasi-split inner form uses the exact sequence of torsor classes, which the *Needs:* line does not cite

An implementer who follows the *Needs:* line of §9D.10 (lines 5877–5879) finds torsor classes and the twisting bijection but not the exactness the route rests on. The existence half says that the class of G in `H¹(F, Aut(G*))`, lying over the base point of `H¹(F, Out(G*))`, comes from `H¹(F, G*_ad)`: exactness at the middle term, which the twisting bijection of SchemeAndStackFoundations §1.16 (to which the sentence attributes it) transports but does not state. The uniqueness half reads the fibre of `H¹(F, G*_ad) → H¹(F, Aut(G*))` over the base point as the image of `Out(G*)(F)` under the connecting map: exactness one term earlier.

Both are in SchemeAndStackFoundations §2.3, on main: `connecting`, and `exact_sequence` (`1 → A(C) → B(C) → Q(C) → H¹(A) → H¹(B) → H¹(Q)`, exact as pointed sets). §1.15 defines its torsor classes as §2.3's carrier, so the supply exists; only the citation is missing. Add "§2.3 for the exact sequence of torsor classes and its connecting map" to the *Needs:* line, and a sentence naming §2.3 at the end of the contract *From TauCetiRoadmap.SchemeAndStackFoundations*.

## C03 — EndoscopicTransferAndUnitaryTraceComparison §1.6, on main, states the characteristic-zero case of §9D.10

After this change two roadmaps on main state the definition of an inner twist, its classification by `H¹(F, G_ad)`, the composition cocycle `c_{ηψ}(σ) = ψ⁻¹ c_η(σ) ψ · c_ψ(σ)` and the quasi-split inner form, and the earlier text does not point at the later one. EndoscopicTransferAndUnitaryTraceComparison §1.6 has them for a field of characteristic 0 (README line 237 on main), with Checks on `GL₂` and `D^×`, tori and `U(n)`.

§9D.10 is the owner: it is the general statement, ReductiveGroups supplies that roadmap (its §1.6 *Needs:* line cites ReductiveGroups Layers 7 and 9B), and a citation in the other direction would close a cycle. The consumer of this pull request already records the relation in its scope ("inner twists in characteristic 0 are stated by EndoscopicTransferAndUnitaryTraceComparison §1.6, a special case"). Nothing in this folder needs to change. A separate pull request on EndoscopicTransferAndUnitaryTraceComparison would cite §9D.10 for the definition, the classification, the composition and the quasi-split inner form, and keep its own transfer statements (i)–(iii).

## N01 — No test separates equivalence classes of inner twists from isomorphism classes of groups

One that would: for `GL₃` over a p-adic field, `H¹(F, PGL₃) = ℤ/3` gives three classes (`M₃(F)`, D and `D^op` for D of invariant 1/3) but only two groups, since `x ↦ x⁻¹` is an F-isomorphism `D^× ≅ (D^op)^×`, outer over `F^sep`. The same pair is a negative control for the last sentence of the route: an inner twist between two isomorphic groups that are not quasi-split can have a nontrivial class.

## N02 — §9D.10 cites no source

The derivation in the route is complete, so none is required. Conrad, *Reductive Group Schemes*, which the README already uses for §§9D.3–9D.5, would give locators: Proposition 7.2.2 (p. 252) for the fibres of `H¹(k, Aut) → H¹(k, Out)` as the classes of mutual inner forms, Proposition 7.2.11 (p. 258) for the existence of a quasi-split inner form and Proposition 7.2.12 (pp. 258–259) for its uniqueness up to isomorphism. The finer uniqueness up to an inner automorphism is not there and stays derived.

## N03 — The Downstream consumers section does not name the consumer of §9D.10

LanglandsParametersAndPacketsDictionary uses §9D.10 in its §§1.1–1.2. One sentence under Downstream consumers would let a reader of this roadmap find it.

## Verified sound

### Adversarial table (the statements the change adds)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Definition of inner twist and equivalence; values in `G_ad(F^sep)` | SU(2)/ℝ with `ψ : SL₂,ℂ → SU(2)_ℂ`; `SL_p`, F imperfect separably closed | `c(σ) = Int(J)`, `J·J̄ = −I`: cocycle in `PGL₂(ℂ)`, not `SL₂(ℂ)`; cokernel of `SL_p(F) → PGL_p(F)` is `F^×/(F^×)^p ≠ 1` | holds; `G_ad` needed | none |
| `c_ψ(σ)` determined by ψ, σ | `G = 𝔾_m`; `G = SL₂` | `G_ad = 1`, `c = 1`; kernel of `PGL₂ → Aut(SL₂)` trivial | holds | none |
| Bullet 1: continuous cocycle, class depends on equivalence class only | symbolic; `ψ′ = f ψ Int(g)⁻¹` | `ψ⁻¹στ(ψ) = Int(c(σ)·σ(c(τ)))`; `c = 1` on `Gal(F^sep/F′)`; `c′(σ) = g c(σ) σ(g)⁻¹` | holds | none |
| Bullet 2: bijection onto `H¹(F, G_ad)`; inverse `P ×^(G_ad) G` | cohomologous cocycles; torus; `GL₂`/ℝ; F separably closed | `f = ψ′ Int(g) ψ⁻¹` satisfies `σ(f) = f`, descends; one point; `{GL₂, ℍ^×}` ↔ `ℤ/2`; one point | holds | none |
| Bullet 3: `c_(η∘ψ)(σ) = ψ⁻¹(c_η(σ))·c_ψ(σ)`; `ψ⁻¹` inner | symbolic; reversed product as wrong variant | `ψ⁻¹η⁻¹σ(η)σ(ψ) = Int(ψ⁻¹c_η)·Int(c_ψ)`; `c_(ψ⁻¹)(σ) = ψ(c_ψ(σ))⁻¹`; reversed order fails for noncommuting values | holds | none |
| Bullet 4: quasi-split inner form; `f⁻¹ψ₂⁻¹ψ₁` inner | SU(2)/ℝ → `SL₂`; `GL₂` with `ψ₂` = transpose-inverse, `ψ₁ = id` | `G* = SL₂,ℝ`; `f` = transpose-inverse gives `f⁻¹ψ₂⁻¹ψ₁ = id`; `f = id` would give an outer map | holds; f must vary, as stated | none |
| Route, existence: twist by pinned splitting has an F-Borel; class of G from `H¹(F, G*_ad)` | U(3)/ℝ compact; `G₀ = GL₃` | Out-class = the nontrivial class of `H¹(ℝ, ℤ/2)`; `G* = U(2,1)`, Borel over ℝ; exactness at `H¹(Aut G*)` | holds, uses §2.3 exactness | C02 |
| Route, uniqueness: F-pinning; kernel of `H¹(G*_ad) → H¹(Aut G*)` trivial | quasi-split `SU₃`, E/F; `GL₂`/ℝ; `D^×`, invariant 1/3 | simple roots one Γ-orbit, `X_α₂ = σ(X_α₁)` Γ-stable; `Aut(F) → Out(F) = ℤ/2` onto, kernel a point; for `D^×` kernel has 2 points | holds for quasi-split only | N01 |
| Borel pair `(B, T)` over F from Layer 7 | Borel `B = T ⋉ U` of `GL₂` | §7.3: parabolic k-subgroup has a Levi k-subgroup; for a Borel it is a maximal k-torus | supplied by §7.3 | none |
| Test: `GL₂`, `H¹(F, PGL₂) = ℤ/2` in every characteristic | `ℚ_p`; `𝔽₂((t))` | `H¹(F, PGL₂) ↪ Br(F)[2] = ℤ/2`, both classes of degree 2: `M₂(F)` and the quaternion division algebra | holds | none |
| Test: torus has only the trivial inner twist | `𝔾_m`; norm-one torus | `T_ad = 1`, `H¹` a point; ψ is Γ-equivariant, defined over F | holds | none |
| Test: unitary group is outer for every `n ≥ 1` | n = 1; n = 2; characteristic 2 | centre U(1), Γ acts by −1 on `X* = ℤ`, anisotropic; inner forms of `GL_n` have centre `𝔾_m` | holds | none |
| Test: `SL_p`, F separably closed, `F ≠ F^p` | p = 2, `F = 𝔽₂(t)^sep` | a lift `λ·diag(t,1)` in `SL₂(F)` needs `λ² t = 1`, so `t ∈ F²`: none | holds | none |

### Supplier citations of the changed section

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9D.10 | SchemeAndStackFoundations §1.13 | yes, on main | yes: group algebraic spaces and actions | |
| §9D.10 | SchemeAndStackFoundations §1.14 | yes, on main | not used directly | inside the cited range |
| §9D.10 | SchemeAndStackFoundations §1.15 | yes, on main | yes: `torsorClasses G := NonabelianH1 h_G` for G flat, locally of finite presentation; `G_ad` is smooth affine | |
| §9D.10 | SchemeAndStackFoundations §1.16 | yes, on main | yes: `innerForm G P := P ×^G G`, `twistingBijection`, forms ↔ `H¹(Aut)` | exactness is §2.3's, see C02 |
| §9D.10 | ModularCurves §0.5 | yes, on main | yes: descent of morphisms and of affine schemes along affine flat maps; finite Galois descent is a case | |
| §9D.10 (route) | SchemeAndStackFoundations §2.3 (not cited) | yes, on main | yes: `connecting`, `exact_sequence` | C02 |

- Previous review's findings: it had none (three small corrections, three format notes); the head is unchanged, and the three small corrections stand as C01–C03.
- Source locators checked: the change cites none. Conrad, *Reductive Group Schemes*, Propositions 7.2.2, 7.2.11, 7.2.12 read for N02 (conrad-rgs lines 10427, 10671, 10701; printed pages read from the running heads at lines 10423, 10666, 10706).
- Cross-roadmap citations resolved on main (d750872): the six of the table. Internal: §§7.1–7.3, 9D.3–9D.5, 9D.8.
- Library: the pinned Mathlib and Tau Ceti were searched for inner twists and inner forms of group schemes; none. `Suggested.lean` is unchanged, and Layer 9D carries no signatures there, so the addition needs none.
- Ownership: EndoscopicTransferAndUnitaryTraceComparison §1.6 on main (C03); the §9D.10 of #3027 (C01); among the open roadmap pull requests whose files were given, only LanglandsParametersAndPacketsDictionary, the consumer, speaks of inner twists.
- Placement and form: §9D.10 follows §9D.9, the layer's last unit, before `### Examples`; next free id; `###` heading like its neighbours; a *Needs:* line; no record line, no gap wording, no hidden text; no old line changed; no list line added.
- Dependency check: `depcheck: 27 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 13 `sorry` warnings and nothing else. Seeded sample (§§1.1, 3.1, 3.3–3.5, 4.1–4.3, 6.3, 7.1–7.4, 8.1–8.2): untouched and unaffected by the change, not re-verified, except §7.3, read for the Borel pair over F.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties; nothing shared with §9D.10. Outside those lists, inner twists and the quasi-split inner form are stated in characteristic 0 by EndoscopicTransferAndUnitaryTraceComparison §1.6; the owner of the general statement is ReductiveGroups §9D.10 (C03).

Downstream use: LanglandsParametersAndPacketsDictionary §1.1 (an inner twist over a local field induces a Γ-equivariant isomorphism of based root data, compatible with equivalences), 4 clauses: inner twist and equivalence → §9D.10; conjugation by `G_ad(F^sep)` → §§9D.4–9D.5; based root datum with Γ-action → §7.2 and ReductiveGroupsPartII §RG2.5.1; local field of any characteristic → §9D.10's arbitrary F.

Source independence: changed passages only; 7 passages of §9D.10 (definition, four claims, route, tests) compared with 1 source (conrad-rgs §7.2, pp. 250–259) and with EndoscopicTransferAndUnitaryTraceComparison §1.6, none shared beyond a formula-forced phrase of about nine words; §9D.10 cites no source, so no source has a share of its locators; arrangement not compared (no layer added, removed or reordered).

Research link: §9D.10 states over every field the inner forms and quasi-split inner form of Conrad, Reductive Group Schemes (2014), §7.2, which Kaletha's rigid inner forms (2016) and the local Langlands vocabulary of LanglandsParametersAndPacketsDictionary refine. Rests on conrad-rgs §7.2, read here, and on that README's citations of Kaletha.

## Not verifiable

- Kaletha, *Rigid inner forms of real and p-adic groups*, and Labesse, *Cohomologie, stabilisation et changement de base*, cited by the neighbouring roadmaps for inner twists, are not in the sources cache; §9D.10 was not compared with their wording. It cites neither.

## Source issues

- none

## For the human reviewers

- none
