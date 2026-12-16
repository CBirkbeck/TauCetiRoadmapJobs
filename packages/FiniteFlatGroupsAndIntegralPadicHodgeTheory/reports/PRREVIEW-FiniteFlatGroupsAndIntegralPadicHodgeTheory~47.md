# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #6636 at b8ec068)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 19 changed lines since `fd432a3`. The three changed passages were checked: the agreement of `θ` with the pinned tame character in §R07.1.26, the new `*Needs:*` line of §R07.4.3, and the RamificationOfCompleteDiscretelyValuedFields entry of the supplier contracts; each cited declaration was opened at the pin and each cited section read in the supplier. Accepted: no finding, one small correction (the Dependencies block of Layer R07.4 still names the supplier that §R07.4.3 no longer cites) and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The Dependencies block of Layer R07.4 still lists LocalFieldsRamification Layer 3, which no unit of the layer cites any more, and omits the supplier §R07.4.3 now needs

A reader who takes the layer's suppliers from its Dependencies block (line 7826) is sent to the finite-residue ramification theory, which the Kummer tower over a perfect residue field does not use, and is not told of the supplier it does use. Before this change §R07.4.3 was the only unit of Layer R07.4 whose `*Needs:*` named LocalFieldsRamification Layer 3; its `*Needs:*` (line 5829) now reads "RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2", and between the layer heading and its Dependencies block no other line mentions either roadmap.

In the Dependencies block, replace "TauCetiRoadmap.LocalFieldsRamification Layer 3" by "RamificationOfCompleteDiscretelyValuedFields §§3a.2 and 4a.1–4a.2".

## N01 — In the last API bullet of §R07.1.26 the equivalence is described as identifying targets, while it is the induced map itself

"using `TauCeti.quotientWildInertiaSubgroupEquiv` and `lim μ_d ≅ Ẑ^{(p′)}(1)` to identify the targets" (line 1721): at the pin `TauCeti.quotientWildInertiaSubgroupEquiv K` is the map `I_K/P_K ≃ Ẑ^{(p′)}(1)` that `TauCeti.inertiaTameCharacter` induces (`TauCeti.quotientWildInertiaSubgroupEquiv_mk`). The bullet would read more exactly as "`θ` agrees with `TauCeti.quotientWildInertiaSubgroupEquiv`, the map induced by `TauCeti.inertiaTameCharacter` on `I_K/P_K`, after `lim μ_d ≅ Ẑ^{(p′)}(1)`".

## N02 — The consumer sentence of the RamificationOfCompleteDiscretelyValuedFields contract does not name §R07.6.11

The rewritten sentence (line 9963) names §§R07.6.2, R07.6.5 and R07.4.3; §R07.6.11 also cites §3a.1 of that roadmap in its `*Needs:*`. The sentence is true as it stands; "§R07.6.11 consumes §3a.1" would complete it.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §3a.2 | yes, on main (`### 3a.2 Herbrand functions and the upper numbering`) | yes | `φ`, `ψ`, upper numbering, tower transitivity for a complete discretely valued field, separable residue extension |
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §4a.1 | yes (`### 4a.1 The absolute upper filtration, inertia and wild inertia`) | yes | `G_K^u` closed, normal, antitone, onto `Gal(M/K)^u`, perfect residue field: what strict APF is stated with |
| §R07.4.3 | RamificationOfCompleteDiscretelyValuedFields §4a.2 | yes (`### 4a.2 Finite separable extensions: ψ_(L/K) and the open-subgroup identity`) | yes | `ψ_(L/K)` for finite separable, not necessarily Galois, `L/K`; covers the non-Galois layers `K(π_n)/K` |
| §R07.1.26 | PadicLocalLanglandsForGL2Qp §0.3 | yes, at this head (the pull request changes that README elsewhere, in its `*Needs:*` of §0.3 only) | yes | fundamental characters at every niveau on a nonarchimedean local field, residue embedding, norm and Frobenius laws |
| §R07.1.26 | ArithmeticGaloisRepresentations §2.3 | yes, on main (`### 2.3 Characters of inertia`) | yes | levels of tame characters and the niveau-one comparison `θ_{p−1}^e = χ̄_p` on inertia |
| Supplier contracts, RamificationOfCompleteDiscretelyValuedFields entry | RamificationOfCompleteDiscretelyValuedFields §§3a.1, 3a.2, 4a.1, 4a.2, 4a.3 | yes, all five headings | yes | the added clause for §4a.2 quotes that section's open-subgroup identity |

## Previous findings

The previous report (of `56bcacd`) had no finding, no small correction and no format note. Its two earlier small corrections remain repaired at this head: "the Herbrand function for a finite separable extension `L/K` and the open-subgroup identity `G_K^u ∩ G_L = G_L^(ψ_{L/K}(u))` (§4a.2)" and "§R07.4.3 consumes §§3a.2 and 4a.1–4a.2 for the Kummer tower" stand in the supplier contracts, and the description reads "replace retired citations with native declarations or with the roadmap that owns the required generality". The 511 lines by which the folder differs from `56bcacd` come from merging `main`; the pull request's own change is the 19 lines reviewed here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §R07.1.26, last API bullet: `θ` agrees with the map induced by `TauCeti.inertiaTameCharacter` on `I_K/P_K` | level `d = p − 1` over `ℚ_p`; the inverse character; `K = 𝔽_q((t))` | README: `σ ↦ σ(π^{1/d})/π^{1/d}`. Pin: same formula at each `m` prime to `p`; kernel `P_K`, surjective. Inverse character excluded by the formula. Pin admits equal characteristic | holds | none (N01 on wording) |
| §R07.4.3 `*Needs:*`: §§3a.2, 4a.1–4a.2 give the upper filtration and Herbrand functions of `K(π_n)/K` | `K = ℚ_p`, `L = ℚ_p(p^{1/p})` (not Galois), `M = L(ζ_p)`; residue field `F̄_p` | `ψ_(M/K)(v) = (p−1)v` up to `v = p/(p−1)`, `φ_(M/L)(u) = u/(p−1)`: `ψ_(L/K) = id` up to `p/(p−1)`, then slope `p = [L:K]`. Integral formula: index `1`, then `p`. Agree | holds; old citation (finite residue field, Galois) did not cover either instance | none |
| Supplier contracts: "the open-subgroup identity `G_K^u ∩ G_L = G_L^(ψ_{L/K}(u))` (§4a.2)" | `L = K`; `u = 0`; same `L = ℚ_p(p^{1/p})`, `u = p/(p−1)` | `ψ = id`: both `G_K^u`. `u = 0`: `I_K ∩ G_L = I_L`, `ψ(0) = 0`. Third: `ψ(u) = u`, break of `L/K` at `p/(p−1)` on both sides | holds, as the supplier states it | none |
| Supplier contracts: "§§R07.6.2 and R07.6.5 consume §§3a.1–3a.2, 4a.1 and 4a.3. §R07.4.3 consumes §§3a.2 and 4a.1–4a.2" | the three `*Needs:*` lines | §R07.6.2: §§3a.1–3a.2. §R07.6.5: §§3a.1–3a.2, 4a.1, 4a.3. §R07.4.3: §§3a.2, 4a.1–4a.2. Also §R07.6.11: §3a.1 | true; not exhaustive | none (N02) |
| Layer R07.4 Dependencies: "TauCetiRoadmap.LocalFieldsRamification Layer 3" | every line of Layer R07.4 naming a ramification supplier | head: only §R07.4.3, citing RamificationOfCompleteDiscretelyValuedFields; merge base: §R07.4.3 cited LocalFieldsRamification Layer 3 | stale | C01 |

- Source locators checked against the text: 0; the changed lines carry no source locator, and none of the fifteen targets of the seeded sample lies in a changed or affected passage.
- Library declarations opened at the pin: 6, all in Tau Ceti `NumberTheory/LocalField/Tame/Character.lean`: `TauCeti.inertiaTameCharacter`, `TauCeti.inertiaTameCharacter_surjective`, `TauCeti.ker_inertiaTameCharacter`, `TauCeti.quotientWildInertiaSubgroupEquiv`, `TauCeti.quotientWildInertiaSubgroupEquiv_mk`, `TauCeti.quotientWildInertiaSubgroupEquiv_symm_inertiaTameCharacter`.
- Cross-roadmap citations resolved: 7 (RamificationOfCompleteDiscretelyValuedFields §§3a.1, 3a.2, 4a.1, 4a.2, 4a.3; PadicLocalLanglandsForGL2Qp §0.3; ArithmeticGaloisRepresentations §2.3), §§3a.2, 4a.1 and 4a.2 read at their statements.
- Record: merge base and head have the same 7 layers; no heading and no Lean declaration removed, added or restated; `Suggested.lean` is unchanged by the pull request.
- Dependency check: `depcheck: 36 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration of `Suggested.lean`: 7 warnings, each `declaration uses sorry`; no error. No declaration changed, so the one-tactic probe and the signature comparison stand as in the earlier full review.
- Overlaps: two other open pull requests change this README, #5417 (merges cleanly) and #6719, whose hunks in this README are disjoint from the three changed here; the conflict reported with #6719 lies in `TauCetiRoadmap/ArakelovGeometryAndAbelianHeights/README.md`, which this pull request does not change against its merge base. No cited id dropped, none defined only by an open revision.
- The pull request's text: "20 roadmaps" agrees with the 20 READMEs changed; its example for §R07.4.3 is the head's `*Needs:*` line; "adds no roadmap targets" agrees with no heading or declaration added; no file outside the roadmap folders is changed.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, LocalGaloisDeformationRings; nothing shared by the changed passages (the tame character is Tau Ceti's, cited by name; `ψ_(L/K)` and the absolute upper filtration over a perfect residue field are owned by RamificationOfCompleteDiscretelyValuedFields §§4a.1–4a.2 and cited, not restated).

Source independence: changed passages only; 3 passages compared with 0 sources (none cites or paraphrases a source; the bullet of §R07.1.26 was also set beside the pinned module docstring, none shared); arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the roadmap plans finite flat group schemes, Dieudonné, Fontaine–Laffaille and Breuil–Kisin theory (Serre 1972; Wintenberger 1983; Breuil 1999; Kisin 2006, Crystalline representations and F-crystals), the integral p-adic Hodge theory used in modularity lifting; from the README's statement of purpose and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
