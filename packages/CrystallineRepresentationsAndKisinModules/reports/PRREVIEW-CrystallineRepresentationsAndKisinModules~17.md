# Review of CrystallineRepresentationsAndKisinModules (pull request #3429 at 17964de)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 277 changed lines since `059d4e2`. Every changed passage (1.3, 1.4 (d), 1.5 (b), 3.1, 7.1, 7.2, the supplier lists and the docstring of `Suggested.lean`) was read against the supplier sections it now cites, Mathlib at the pin and Caruso's text, and the README at the merge base was compared item by item with the head. One finding: now that `B_max` is the supplied `B_max⁺[1/log[ε]]`, the presentation `B_max = B⁺[1/μ]` that Layers 1–6 use is proved only through 1.5 (c), which itself uses that presentation, so the route is circular; a direct argument exists and is given. There are two small corrections and one format note, none blocking, and nothing beyond the usual licence question is left for a human.

## R01 (P2) — The presentation `B_max = B⁺[1/μ]` of the supplied ring is derived from 1.5 (c), which is proved with that presentation

An implementer who follows the text cannot start: 1.3 says of `B_max = B⁺[1/μ]` only "Prove this as a localization property of the supplied `B_max`" (line 226) and its `*Needs:*` line (1.1, 1.2, PadicPeriodRings §§1.5, 3, 4.1) contains nothing that relates `μ` to `log[ε]`. The only route in the README is that of 7.1 (d) (lines 1611–1614): "the route's `t` is a unit of the supplied `B_max` … Thus `log[ε]/t` lies in `B_max∩B_dR⁺` and is fixed by `φ`; 1.5(c) makes it a nonzero element of `ℚ_p`". But that `t` (a unit multiple of `pμ`) is invertible in `B⁺[1/log[ε]]` is exactly the statement to be proved, and 1.5 (c) is proved "after clearing powers of `p` and `μ`" (1.5, method), with 1.4 (b) (the image of `μ` in `B_max` is a unit) behind it; both need `B_max = B⁺[1/μ]`. At the merge base this was sound because `B⁺[1/μ]` was the definition of `B_max`; the change of carrier turned the argument into a cycle 1.3 → 7.1 (d) → 1.5 (c) → 1.4 (b) → 1.3. PadicPeriodRings §4.1 at this head does not supply the missing relation either (it states the carriers, their maps, `φ(B_max) ⊆ B_cris` and the injectivity of `φ`).

The statement is true and has a direct proof from 1.1, 1.2 and the supplied `A_max`, which I computed: modulo `p`, `μ^{p−1}` has valuation `p`, that of `ξ^p`, so `μ^{p−1} = ξ^p b + p a` in `A_inf`; applying `θ` gives `θ(a) = 0`, so `a ∈ ξA_inf` and `μ^{p−1} ∈ p²A_max` (for `p = 2` as well). Hence in `log[ε] = μ·u`, `u = 1 + Σ_{n≥2} (−1)^{n+1} μ^{n−1}/n`, each term with `p ∤ n` lies in `μA_max` and each term with `v_p(n) = k ≥ 1` lies in `p^k A_max` and tends to `0` (`p = 2`, `n = 2`: `μ/2 ∈ 2A_max`); `μ` is topologically nilpotent, so `u` is a unit of `A_max`. Caruso uses the same fact for `φ(μ)` (`Caruso2019` line 2218, p. 45). The smallest change: state in 1.3 that `log[ε]` is a unit multiple of `μ` in `A_max`, with this route, as the proof of the localisation presentation; then 1.4 (b) and 1.5 (c) rest on it, and the route of 7.1 (d) keeps only `t = c·log[ε]` with `c ∈ ℚ_p^×`. (The other way out, proving 1.4 (b)–1.5 (c) for an abstract localisation of `B⁺` at `μ` and comparing afterwards, would also do, if the text says so.)

## C01 — The docstring of `Suggested.lean` lists the imported crystalline predicate among the things built on Colmez's rings

In the sentence "Colmez's rings `A_max`, `B⁺` and `B_max` … or anything built on them: auxiliary B_max-admissibility and the imported crystalline predicate of PadicPeriodRings §4.3" (lines 16–18), the imported predicate is built on `B_cris`, not on Colmez's rings, which is the point of the change. It is true that neither library has it at the pins (no `B_cris`, `D_cris` or crystalline predicate in the pinned Tau Ceti or Mathlib; the last bullet of the docstring says so correctly). Suggested wording: "…or anything built on them: auxiliary `B_max`-admissibility, Hodge–Tate jumps, …", leaving the crystalline predicate to the last bullet.

## C02 — The pull request "ShortGRH: descriptive names for further notions of the route" changes the same lines, and no order is stated

That open pull request rewrites the same docstring lines of `Suggested.lean` (it has "built by another construction", "charts and value-field modules", "crystalline representations defined through `B_max`" where this head has new text) and the same entry of `TauCetiRoadmap/ShortGRH/README.md`, so the two cannot both merge as they stand. The description would say which is rebased on the other.

## N01 — `MaxAdmissibleAlong`, `MaxAdmissible` and `PotentiallyMaxAdmissible` are in code font but declared nowhere

In 3.1 (lines 577–579) and 7.2 these read as Lean declarations, and `Suggested.lean` declares nothing. Say once in 3.1 that they are proposed names.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.3: supplied `A_max` is the `p`-adic completion of `A_inf[X]/(pX − ξ)` | `p = 2`; `p`-torsion of the quotient | `p f = (pX − ξ)h` ⇒ `ξ̄ h̄ = 0` in `O♭[X]`, `ξ̄ ≠ 0` (valuation 1), so `h ∈ pA_inf[X]`; quotient ≅ `A_inf[ξ/p]` | true | none |
| 1.3 / 7.1 (d): `B_max⁺[1/log[ε]] = B⁺[1/μ]` | `p = 2, n = 2`; general `n` | `μ^{p−1} ∈ p²A_max`; `μ/2 ∈ 2A_max`; `log[ε] = μ·unit` | true, route circular | R01 |
| 1.4 (d): `A_inf[1/p]/ξ^n → B⁺/ξ^n B⁺` bijective | `n = 1`; graded step | both sides ≅ `ℂ_p` by `θ` (1.2 (b), 1.4 (c)); `ξ` regular on both, induction | true | none |
| 1.4 (d): reuse of DVR, kernel, unit criterion | supplier text | PadicPeriodRings §1.5 states quotient to `ℂ_p`, complete DVR, `t` uniformiser; `ξ` generates `ker θ` | supplied | none |
| 1.5 (b): Mathlib `BDeRham` is a fraction field of `BDeRhamPlus` | definition at pin | localisation at closure of images of generators of `ker θ`; DVR with uniformiser inverted = fraction field | true | none |
| 1.5 (b): `y ∈ Fil¹ ⇔ θ(y) = 0` on `B_dR⁺` | `y = ξ`, `y = 1` | `θ(ξ) = 0`, `ξ ∈ tB_dR⁺`; `θ(1) = 1`, unit | true | none |
| 1.5 (c), sample: `φ`-fixed element of `B_max ∩ B_dR⁺` lies in `ℚ_p` | Caruso Prop. 3.4.4 | `Caruso2019` lines 2201–2228 (p. 45), exact sequence line 2237 (p. 46) | supported | none |
| 1.2, sample (cited by 1.3): `ξ` regular modulo `p` | `A_inf/p = O♭` | domain, `ξ̄` of valuation 1, nonzero | true | none |
| 3.1: imported predicate `dim_{K_0} D_cris(V) = dim V` | PadicPeriodRings §4.3 | predicates defined there by dimension equality, `D_cris` in §4.2 | matches | none |
| 3.1 / 7.2 (b): `MaxAdmissible` ⇔ crystalline | `V = 0`; `ℚ_p(1)`; ramified finite-order character | `0 = 0` and empty span; `t⁻¹ ⊗ e` fixed and spanning, dim 1; fixed vectors `0` on both sides, potentially yes on both | agree | none |
| 7.2 (b), source | Caruso Thm 4.3.6, `μ = 1` | `Caruso2019` lines 2663–2668 (p. 54); `D_μ ≅ D_max` lines 2693–2698 (p. 55) | supported | none |
| 7.2, torsion remark | `T = ℤ/pⁿ` | `p` invertible in `B_max`, so `B_max ⊗ T = 0`; every action passes | true | none |
| 7.1 (c), (e): supplied inclusions and injective `φ` | PadicPeriodRings §4.1 at this head | states `γ_n(ξ) ↦ (pⁿ/n!)(ξ/p)ⁿ`, `φ(A_max) ⊆ A_cris`, `φ(B_max) ⊆ B_cris`, `φ` injective on `B_max` | supplied | none |
| 7.1 (b): lift of `ℚ̄_p` | PadicHodgeTheory §0.3 | unique `K_0`-algebra lift `K̄ → B_dR⁺`, equivariant | supplied | none |

- Source locators checked against the text: 6, all in `Caruso2019` (lines 1917, 2122–2125, 2201–2228, 2237, 2663–2668, 2693–2698).
- Library declarations opened: `BDeRhamPlus`, `BDeRham`, `fontaineThetaInvertP` (Mathlib `RingTheory/Perfectoid/BDeRham.lean`, lines 62, 75, 88); no `B_cris`, `B_max` or crystalline predicate in the pinned Tau Ceti.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§1.5, 3, 4.1, 4.2, 4.3; PadicHodgeTheory §§0.3, 0.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5a.
- Record: 7 layers at the merge base, 7 at the head with the same ids; Layer 3 and 1.3 retitled with the same subject; items 1.3, 1.4 (d), 1.5 (b), 7.1 (a)–(g), 7.2 (a)–(f) all kept with statements.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error, no warning (it declares nothing).
- Dependency check: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Overlap check: read SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory; `A_max`, `B_max⁺`, `B_max` are owned by PadicPeriodRings §4.1 (this pull request moves them there from PadicHodgeTheory §0.5), the crystalline predicate by PadicPeriodRings §4.3; this roadmap owns only the presentations and the auxiliary admissibility predicates.
- Source independence: 5 passages compared with 1 source (changed passages only), none shared; largest share ShortProof, 37 file locators, text not read; arrangement not compared (no layer added, removed or reordered).
- Research link: the README's purpose is the p-adic Hodge theory used by the formal proof [ShortProof], related in Layer 7 to Fontaine (1994), Colmez (1998) and Bloch–Kato (1990); the `B_max` criterion is Caruso (2019), Theorem 4.3.6. Rests on the README and `Caruso2019`.

## Not verifiable

- Colmez (1998) and Fontaine (1994), named in the Origin lines of 1.4 and 1.5: not in the sources cache; the changed passages cite no locator in them.
- The files of [ShortProof] named under 1.3–1.5 and 3.1: not read; the change alters none of those lines.
- The sampled sections 2.1, 2.3, 3.7, 4.4, 5.5, 5.9, 6.1, 6.2, 6.4, 7.3, 7.4, 7.5 are untouched and affected only through the wording rule of 3.1; they were not re-reviewed.

## Source issues

- **Misprint** in Caruso2019 at Theorem 4.3.6, proof, p. 54: the source says the rings decrease with the index and places the crystalline ring between two of them for small index; it should be between the rings of index `p` and `p − 1`; affects nothing.

## For the human reviewers

- **Not tested.** The source with the largest share of locators is the repository [ShortProof] (37 file locators); its text was not read, so wording and arrangement were compared only with `Caruso2019`, on the changed passages.
