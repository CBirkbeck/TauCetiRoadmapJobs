# Review of SmoothRepresentationsOfLocalGroupsPartII (pull request #5317 at 5c0b808)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 23 changed lines since `32c9f79`. It checked the new §4.10 (statement, route, Checks, *Needs:* line and its five citations), the sentence added to the downstream consumers, the pull request's text, the dependency check and the elaboration of `Suggested.lean`. One finding blocks: 4.10(i) is stated for every split connected reductive group, but its only support, Gan–Savin's proof of Lemma 10.3, asserts it for PGSp₆ alone; part (ii), its route and the four Checks are correct as computed. There are two format notes, neither blocking, and nothing is left for a human to decide.

## R01 (P2) — 4.10(i) is stated for every split connected reductive group, but its only support, Gan–Savin's proof of Lemma 10.3, asserts it for PGSp₆ alone

The unit says of (i): "This assertion rests on that source and is not derived here." So for any group other than PGSp₆ an implementer has neither a source nor a route, and (ii), the part the consumer uses, is derived from (i). In GS23 §10.1 (printed p. 27) the group is fixed as H = PGSp₆(F) over a p-adic field F. The proof of Lemma 10.3 (printed p. 28) takes a maximal unipotent subgroup of that H. It then states that the Steinberg representation of H restricts to the regular representation of that subgroup, and it takes this from another paper: Chan–Savin, *Iwahori model of Bessel model spaces*, Proc. AMS 148 (2020), Proposition 5. The statement is not in doubt, only its support. For GL₂, St = C^∞(ℙ¹)/ℂ restricted to U is C_c^∞(F): restriction to the point ∞ is onto ℂ, it is onto already on the constants, and its kernel is C_c^∞ of the big cell.

The smallest repair is one of two. Either write the derivation of (i) from SR.3.4 into the route, using the U-stable Bruhat cells of B∖G (ReductiveGroups Layer 7, already on the *Needs:* line). Or cite a source that states the case of split groups, with an entry under References, keeping GS23 p. 28 as the PGSp₆ instance that ExceptionalThetaCorrespondencesForG2 §9.5 needs. The natural candidate is GS23's own source, Chan–Savin 2020, Proposition 5, which this review could not read. Narrowing (i) to PGSp₆ would shape the unit to one consumer and is not the repair.

## N01 — The Tau Ceti declaration on 4.10's *Needs:* line is missing from the supplier contracts

`TauCeti.TitsSystem.generalizedSteinberg` (in `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean`) is not under "From Tau Ceti" in the exact supplier contracts (line 1647 on). One entry there would keep that list complete.

## N02 — Untouched text: README.md §5.17, line 1205

The line "Numbering of Conventions." is a fragment that says nothing. Complete the sentence or delete it.

## Questions for the author

- Does Chan–Savin 2020, Proposition 5, state the restriction St|_U ≅ C_c^∞(U) for every split connected reductive group, and in which characteristic? The sources service found no legal copy, so this review could not check it.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.10 setup: V_(N,χ) ≠ 0 iff Hom_N(V, χ) ≠ 0 | V = ℂ trivial, N = ℚ_p, χ = ψ ≠ 1; χ = 1 | ψ: ℂ/(1 − ψ(n))ℂ = 0 and Hom_N(ℂ, ψ) = 0; χ = 1: both one-dimensional | agrees | — |
| 4.10(i), GL₂(ℚ_p) | B∖G = ℙ¹; U-orbits {∞} and big cell ≅ ℚ_p | 0 → C_c^∞(ℚ_p) → C^∞(ℙ¹) → ℂ → 0, constants onto ℂ, so St ≅ C_c^∞(ℚ_p); right and left translation matched by f ↦ f(x⁻¹) | true | — |
| 4.10(i), dimensions | N = U with χ = 1 and χ = ψ generic | C_c^∞(U)_U, C_c^∞(U)_(U,ψ) one-dimensional (Haar uniqueness); r_B(St) = δ_B^(1/2) one-dimensional; Whittaker space of St one-dimensional | consistent | — |
| 4.10(i), source | GS23 line 1129 (p. 27), lines 1152–1154 (p. 28) | source: H = PGSp₆(F), F p-adic, from [CS, Prop. 5]; README: every split connected reductive 𝐆, characteristic 0 | source narrower | R01 |
| 4.10(ii) route, equivariance | Λ(f) = ∫_N χ(n) f(n) dn, n = n₀m | Λ(λ(n₀)f) = ∫ χ(n₀m) f(m) dm = χ(n₀)Λ(f), by left invariance of dn | correct | — |
| 4.10(ii) route, nonvanishing; Checks 1 and 4 | ℚ_p, N = U, ψ trivial on ℤ_p, not on p⁻¹ℤ_p; N = 1 | Λ(1_ℤ_p) = vol ℤ_p = 1; Λ(1_p⁻¹ℤ_p) = 0; N = 1: Λ = evaluation at 1, Λ(1_U) = 1 | correct | — |
| 4.10 torus Check | 𝐆 = T | U = 1, B = T, no P ⊋ B: St_T = ℂ = C_c^∞(1); SR.3.4 Check: St_T trivial | agrees | — |
| 4.10 Check 3, trivial representation | GL₂(ℚ_p), ψ as above, n ∈ p⁻¹ℤ_p with ψ(n) ≠ 1 | trivial: ℂ/(1 − ψ(n))ℂ = 0; C_c^∞(U): Λ(1_ℤ_p) = 1 ≠ 0 | valid negative control | — |
| 4.10 identification with Tau Ceti | `generalizedSteinberg` at J = ∅ against SR.3.4; GL₂ (d = 1) | LC(G⧸B)/Σ_s LC(G⧸P_s), left translation; Σ over minimal P_s = Σ over P ⊋ B; gB ↦ Bg⁻¹; GL₂: LC(ℙ¹)/constants on both | agrees | — |
| 4.3, seeded (cited by Check 2) | GS23 proof of Prop. 11.3, p. 32, lines 1371–1374 | source: special K, St ⊇ st_G, π_n ⊇ st_G ⇒ generic [BM]; README: contains st_G ⇒ ψ_K-generic | supports the direction Check 2 uses | — |
| Downstream sentence, line 1606 | ExceptionalThetaCorrespondencesForG2 §9.5 on main (line 1491) and contract (line 1730) | needs (St_H)_(N,ψ_D) ≠ 0, H = PGSp₆ split, characteristic 0, N its Siegel radical; 4.10(ii) gives it | true; consumer still names its gap token | — |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.10 | SmoothRepresentationsOfLocalGroups §SR.3.4 (*steinberg*) | yes, on main | yes: St_G = C^∞(B∖G)/Σ_(B⊊P) C^∞(P∖G), r_B(St_G) ≅ δ_B^(1/2), torus Check | B is a minimal parabolic, a Borel for split 𝐆 |
| 4.10 | SmoothRepresentationsOfLocalGroups §SR.0.1 (*van-dantzig*) | yes, on main | yes: compact open subgroups form a basis at 1 of a locally profinite group | used for U₀ |
| 4.10 | ReductiveGroups Layer 7 | yes, on main ("Layer 7: structure theory") | Bruhat decomposition, standard parabolics | nothing written in 4.10 uses it yet; the derivation of R01 would |
| 4.10 | Tau Ceti `TauCeti.TitsSystem.generalizedSteinberg` | yes, `TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean` | yes: LC(G⧸P_J)/Σ_(s∉J) LC(G⧸P_(J∪{s})), left translation | not in the supplier contracts (N01) |
| 4.10 | Mathlib `MeasureTheory.Measure.haar` | yes, `Mathlib/MeasureTheory/Measure/Haar/Basic.lean` | yes: a left Haar measure on a locally compact group | already in the supplier contracts |

- Source locators checked against the text: 3 (GS23 printed p. 27, §10.1; printed p. 28, proof of Lemma 10.3; printed p. 32, proof of Proposition 11.3). Cas95 §8 searched for a general form of 4.10(i): none. The other seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pins: `TauCeti.TitsSystem.generalizedSteinberg` and `steinbergRelations` (TauCeti/RepresentationTheory/Smooth/GeneralizedSteinberg.lean); `MeasureTheory.Measure.haar` (Mathlib/MeasureTheory/Measure/Haar/Basic.lean).
- Cross-roadmap citations resolved: 3 on main (SR.0.1, SR.3.4, ReductiveGroups Layer 7); the consumer's §9.5 and its contract on main and at the head of #4856.
- Placement: 4.10 follows 4.9 and precedes Examples; "4.10" occurs nowhere in the README at the merge base; the head of #4628, which also changes this folder, ends Layer SRU.4 at 4.9; the only old line changed is line 1606, grown at its end.
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: eight `sorry` warnings, nothing else. `Suggested.lean` is unchanged, so no new probe was run, and 4.10 is not statable at the pins (no rational-point reductive group or its St_G). No file changed outside the pull request's own folders.
- Earlier findings: the previous review left none open. Its untouched-text remark on the fragment in §5.17 stands as N02.

Downstream use: ExceptionalThetaCorrespondencesForG2 §9.5, (St_H)_(N,ψ_D) ≠ 0, 4 clauses: H = PGSp₆ split connected reductive over p-adic F → hypotheses of 4.10; St_H → SmoothRepresentationsOfLocalGroups SR.3.4; N Siegel radical closed in a maximal unipotent U → hypothesis of 4.10(ii); ψ_D smooth → hypothesis of 4.10(ii); nonvanishing → 4.10(ii), resting on 4.10(i) (R01).

Overlap check: read SmoothRepresentationsOfLocalGroups (main and the heads of #3027 and #4856), GlobalShtukasAndFunctionFieldLanglandsPartII and LocalFactorsOfTwistsAndTypes (main), and ExceptionalThetaCorrespondencesForG2 (main and #4856) for the restriction of the Steinberg representation to U and its twisted coinvariants; none states it. The owner is this roadmap's §4.10, the home the consumer's contract names (SRU.4); nothing shared.

Source independence: changed passages only; 5 passages of §4.10 (setup, (i), (ii), route, Checks) compared with 1 source (GS23 lines 1126–1131, 1152–1154), longest shared run 3 words ("the restriction of"); largest share BHV, 63 of about 265 source-key mentions; no layer added, removed or reordered, so contents were not compared.

Research link: SRU.1.9–1.10 correct Gan–Savin's Proposition 11.6 (GS23, 2023), and §4.10 is the Steinberg nonvanishing behind their Lemma 10.3 in the local Langlands correspondence for G₂. SRU.5–7 state the generic temperedness tests of Ciubotaru–Harris on the generalized Ramanujan and Arthur conjectures over function fields (CH26, 2023). Rests on the README summary and GS23 §§10–11.

## Not verifiable

- Chan–Savin, *Iwahori model of Bessel model spaces*, Proc. AMS 148 (2020), Proposition 5 (the source GS23 cites for 4.10(i)): the sources service found no legal copy.
- BM89, KL87, HM07, CS18, Rodier73 (uncertified) and BM94, KS71, Mi73, Rodier81, Steinberg68, Borel79, Ber74 (waived): settled; none lies in the changed passages.

## Source issues

- none

## For the human reviewers

- none
