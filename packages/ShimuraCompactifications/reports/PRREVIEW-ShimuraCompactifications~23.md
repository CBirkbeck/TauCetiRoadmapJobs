# Review of ShimuraCompactifications (pull request #6292 at 87e22a8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 249 changed lines since `c50442c`. Checked: the new Layer 9 (9.1 and 9.2) in full, with its Checks recomputed; the rewritten 6.1, 6.3 and 6.4, which now take semi-abelian schemes, the classification of torus extensions and 1-motives from AbelianSchemesAndArithmeticModuli A7.1–A7.3, against those sections and against 0.21; the changed 7.33 and 8.53; every supplier section the changed text cites; the layer record against the merge base; the dependency check and the elaboration. No finding: the sign conventions of 6.3, A7.2 and 0.21 agree, the hypotheses of 9.1 and 9.2 cover their uses of A7.8 and A7.9, and no layer, item or declaration is removed. One format note, not blocking; one point (9.2 (2)–(4) carry no source locator) is left for the human reviewers.

## N01 — Layer 9 uses three sections that its *Needs:* line, its Dependencies and the supplier contracts do not name

The Example of Layer 9 (line 4556) compares with "the complex Tate curve of ModularForms §10D"; that section exists and states the curve, but ModularForms appears nowhere else in the README, so the supplier contracts give a reader no entry for it (the format note of the previous review, not yet made). In the same way the route of 9.2 (2) builds the model "from the relative torus embeddings of 0.8", and the Check of 9.2 uses the Tate curve of 6.12, while the *Needs:* line of 9.2 and the Dependencies of Layer 9 list neither. A line for ModularForms under the supplier contracts, and "0.8" and "6.12 (Check only)" in the two lists, would do.

<details>
<summary>What was checked</summary>

- Previous review (four small corrections and one format note, no finding). C01 (A1.6a missing from Layer 7's Dependencies and from the supplier contracts): repaired, "AbelianSchemesAndArithmeticModuli A1.6a, A2.5, A2.8, A3.6" in Layer 7's Dependencies and "A1.6a (isotrivial abelian schemes)" in the contracts. C02 (a Tau Ceti bullet that contradicted the stated library baseline): no longer applies, the bullet left this README with the material it served and the changed text names no new Tau Ceti declaration. C03 (the module docstring silent on Layer 9): repaired, the docstring has a bullet for 9.1 and 9.2. C04 (Deligne's symmetric description cited for a statement over a base): the passage is now AbelianSchemesAndArithmeticModuli A7.8, which says "over an algebraically closed field" and lists "the statement over `S`" as part of its target. N01 (ModularForms §10D absent from the contracts): not repaired; it is N01 above.
- The automatic checks all passed on this head. The check of the direction of supply (every roadmap this one cites must come before it in the merge order) covered 33 roadmaps and 142 citation edges and reported no problem: no upward citation and no cycle. `Suggested.lean` changes in its module docstring only and elaborates with `declaration uses 'sorry'` at line 46 as its only warning.
- Record: the 9 layers of the README at the merge base are all present with their titles; Layer 9 is new; no heading and no Lean declaration is removed. 6.1 and 6.3 keep their ids, subjects and full statements; 6.3 now uses the classification from A7.2, a supplier earlier in the merge order, and keeps as its own target the identification of the graded algebra of 0.21 with that of A7.2.
- Another open pull request (#4856) changes this README and its head conflicts with this one. The description states the rule for that case (whichever of the two merges second is rebased onto the first), so no remark.
- The title and description were read against the head for this folder (the table row for 9.1–9.2, the paragraphs on Layer A7 and on Layer 9, the sentences on 6.1, 6.3, 6.4, 7.33 and 8.53, and the open point on 9.2 (2)–(4)): each agrees with the head.
- Not verifiable: see below.

</details>

## Verified sound

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | AbelianSchemesAndArithmeticModuli A7.1 | yes, line 4176 (added by this pull request) | yes: smooth, separated, finitely presented, fibrewise extension; (2) gives the extension where the toric rank is locally constant | same carrier as 6.1's |
| 6.1 | ArakelovGeometryAndAbelianHeights §2.0 | yes, line 565 | yes: its semi-abelian family "is a semi-abelian scheme of §A7.1" | the identification 6.1 asserts is stated there |
| 6.1 | AbelianSchemesAndArithmeticModuli A0.1, A1.3 | yes, lines 160, 414 | yes | unchanged citations |
| 6.1 | SchemeAndStackFoundations Layer 0, Layer 1, §§1.3, 1.8 | yes, lines 107, 2681, 2902, 3064 | yes: schemes and morphisms; étale atlases and the algebraic-space predicate (1.3); étale-local properties of morphisms (1.8) | unchanged citations; covers the algebraic-space bases of 6.1 |
| 6.3 | AbelianSchemesAndArithmeticModuli A7.2 | yes, line 4216 | yes: classification by `c : X → A^∨`, pushout along `−χ`, `G = Spec ⊕_χ c(χ)` over a locally noetherian base | hypotheses equal 6.3's |
| 6.3 | AbelianSchemesAndArithmeticModuli A2.2, A2.3 | yes, lines 909, 951 | yes | unchanged |
| 6.3 | SchemeAndStackFoundations §§1.1, 1.15, 1.16 | yes, lines 2712, 3463, 3553 | yes: descent, torsors, contracted products | unchanged |
| 6.4 | AbelianSchemesAndArithmeticModuli A7.3 | yes, line 4245 | yes: 1-motive `[Y → G]` over any scheme, `G` of locally constant toric rank | used over `η` |
| 6.4 | AbelianSchemesAndArithmeticModuli A2.2, A2.5; NeronModelsAndSemistableAbelianVarieties 3.13, 3.14 | yes, lines 909, 1025; 1524, 1591 | yes | unchanged |
| 7.33 | AbelianSchemesAndArithmeticModuli A1.6a | yes, line 558 | yes: constant after a finite étale surjective cover, over a field `k` | A1.6a names 7.33 as this case |
| 7.33 | AbelianSchemesAndArithmeticModuli A2.5, A3.6; PadicDifferentialEquationsAndRigidCohomology §RD.5.116; ArakelovGeometryAndAbelianHeights §5.0b; NeronModelsAndSemistableAbelianVarieties §§1.8, 1.9 | yes, lines 1025, 1386; 10918; 1291; 389, 416 | yes | unchanged |
| 8.53 | ModularCurvesPartII §§3.6, 4.8, 9.1 | yes, lines 817, 1363, 2495 | yes | only the list form changed |
| 8.53 | AdicSpacesPartIII F0, R2 | yes | yes | unchanged |
| 9.1 | AbelianSchemesAndArithmeticModuli A7.3, A7.8 | yes, lines 4245, 4481 | yes: symmetric data over a locally noetherian base with isotrivial `X`, `Y`; `u(y)` the form `τ(y, χ)`; (b) over `ℂ` for `(λ_A, φ)` | `η` is noetherian; (6-a) gives isotriviality |
| 9.2 | AbelianSchemesAndArithmeticModuli A7.8, A7.9 | yes, lines 4481, 4550 | yes: (c) the form in families; `B = −log‖τ(y, φ(y′))‖`, positivity iff `B` positive definite, `S^+` open with the family of quotients | `S ∖ D` is locally of finite type over `ℂ` |
| 9.2 | AbelianSchemesAndArithmeticModuli A2.2, A2.3, A2.5 | yes, lines 909, 951, 1025 | yes | |
| 9.2 | ComplexComparisonPartII C-1.1, C1.9, C4.4 | yes, lines 191, 1166, 1931 | yes: germ rings noetherian with formal completion; proper coherent GAGA; maps out of proper schemes | supplier unchanged since the previous review |
| 9.2 | SchemeAndStackFoundations §4.10 | yes, line 7601 | yes: Grothendieck existence | |
| 9.2 | AlgebraicModuliForArithmeticGeometry Layer 6 | yes, line 8571 | yes: approximation over henselian G-rings | 9.2 lists henselian and G-ring for the germ ring as part of its target |

Adversarial table:

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.1 carrier | abelian scheme; `G_m`; `G_a`; nodal cubic family | toric rank 0; 1; excluded (unipotent); rank jumps 0 → 1, no global extension | A7.1 and Arakelov §2.0 give the same predicate | none |
| 6.3 sign against 0.21 and A7.2 | `G_m`-torsor with weight-one line `L`; `c = 0` | sections of the line of the pushout along `χ` are weight `−χ` functions, so along `−χ` weight `χ`: `L_χ = c(χ)`; `c = 0`: `O_A[X]`, `A × T` | consistent in the three places | none |
| 6.3 Check | `X = ℤ`, `c(1) = P` | pushout along `−1`: `L_P`; along `+1`: `L_{−P}` | agrees with A7.2's second Check | none |
| 6.4 generic 1-motive | `X = Y = 0`; Tate datum | `[0 → A_η]`; `[ℤ → G_m, 1 ↦ q]` | a 1-motive of A7.3 over `η` | none |
| 9.1 | `X = Y = 0`; `A = 0`, `X = Y = ℤ`, `τ(1,1) = q`; residue characteristic `p` generic point | `[0 → A_η]`; `u(1) = q`, `ψ(e₁, e₀) = 1` for `φ = 1`; no morphism `Spec ℂ → η`, last clause empty | Checks true; A7.8(b) hypotheses are 6.4's `λ_A c^∨ = cφ` and symmetry | none |
| 9.2 (1) | integral `m` positive on `Y ∖ 0`; `τ = t^m·unit` | indefinite `m` would be negative on a rational point; radical rational, hence `0`; `B = −log|t|·m + C`, `C` continuous | positive definite, `B > 0` for small `|t|` | none |
| 9.2 Check | `q = t`, `q = t²` | `z`, `zqⁿ` both in `|q|^{1/2} < |z| < |q|^{−1/2}` forces `n = 0`; `j` pole orders 1, 2; `(xy − t, t²)`: `t ∈ 𝔪²`, tangent dim 2; `(xy, t²)`: dim 3 | Check true | none |
| 9.2 (2)–(4) | Tate family over the disc | `𝒢^M = ℂ^×/q(t)^ℤ` off `0`, `ℂ^×` over `0`; proper model nodal with `xy = q` | consistent with 6.5, 6.12 and A7.9's first Check | none |
| 7.33 | twist by a double cover; base `ℙ¹` | constant only after the cover; isotrivial = constant | A1.6a's notion is the one used | none |
| 8.53 | cusp of width `w` | `q = q_w^w` | agrees with ModularCurvesPartII 4.8 | none |
| Headline 8.55 (unchanged) | `id`; `Spec k[ε]`; `Spec(k × k)` | bijective; excluded by reducedness; excluded by connectedness | holds | none |

- Source locators checked against the text: 0. The changed passages cite [Lan] alone (6.1, 6.3, unchanged locators), which could not be read; 9.1 and 9.2 cite no source.
- Seeded sample: 6.4 and 9.2 fall in the change (rows above; 9.2 has no source locator, 6.4's [Lan] locators are in its untouched sentences and unreadable); the other thirteen targets lie in untouched text the change does not affect.
- Library declarations: the change names none; `TauCeti.SplitTorus.groupScheme` in 6.1 is unchanged. No semi-abelian or 1-motive carrier in the pinned Tau Ceti or Mathlib, as the new docstring bullet says.
- Cross-roadmap citations resolved: 33 section citations in 18 table rows; also ModularForms §10D (line 1177), the consumer PELModuliPartII §10.2(i), which cites §9.2, §9.2(2) and §9.2(4) as stated here, and AbelianSchemesAndArithmeticModuli's consumer and scope entries for 6.1, 6.3, 6.4, 9.1 and 9.2, which agree with this README.
- Downstream use: PELModuliPartII §10.2(i), 5 clauses: degeneration data on an étale atlas of the boundary chart → 6.4; positivity near the zero section → 9.2 (1) with AbelianSchemesAndArithmeticModuli A7.9; the family near the boundary → 9.2 (2); comparison with the semi-abelian scheme of the compactification on another base → 9.2 (4); its 1-motive → 9.1 with A7.8.
- Automatic checks: all passed; the check of the direction of supply covered 33 roadmaps and 142 citation edges with no problem; elaboration: `sorry` at line 46 the only warning; the one declaration is unchanged and matches 8.55.
- Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; nothing shared. AbelianSchemesAndArithmeticModuli owns semi-abelian schemes, torus extensions and 1-motives (A7.1–A7.9) and names the comparison of A7.9 with Mumford's construction as this roadmap's; this roadmap keeps degeneration data, Mumford's construction and 9.1–9.2. NeronModelsAndSemistableAbelianVarieties 3.14 owns the Raynaud 1-motive over a complete discrete valuation ring.

Source independence: changed passages only. 4 passages (the rewritten sentences of 6.1 and 6.3, 9.1, 9.2 with its route) compared with 0 sources: [Lan], the only source they cite, could not be read, and 9.1–9.2 cite none; largest share [Dimitrov], 54 of about 155 citations by key; the new Layer 9 follows no source's contents (its two sections are the comparisons that 6.4, 6.5 and AbelianSchemesAndArithmeticModuli A7.8–A7.9 leave open).

Research link: Layer 9 ties Mumford's construction (Faltings–Chai 1990, Lan 2013; 6.5) to Deligne's complex 1-motives (AbelianSchemesAndArithmeticModuli Layer A7), giving the complex boundary charts that PELModuliPartII §10.2 uses for the toroidal compactifications of unitary Shimura varieties (Howard; Bruinier–Howard–Kudla–Rapoport–Yang). Rests on the README (Layer 9, Downstream consumers).

## Not verifiable

- 9.2 (2)–(4), the comparison of the analytic quotient with Mumford's algebraic construction: the README gives no source locator and states them as its own targets with a route. The route was read for consistency (each cited supplier states what it is used for, and the inputs no section states are listed as part of the target); the statements were not compared with any published text.
- [Lan], Proposition 3.1.5.1, 4.2.1.7, 4.2.1.13 (6.3) and Definition 4.4.6, Remark 4.4.7 (6.4), locators the change keeps unchanged: no legal copy could be read (the author's page refused the request).
- Faltings–Chai, Chapter V, Proposition 2.2 (cited in 7.33, unchanged): no legal copy, as in the previous reviews.

## Source issues

- none

## For the human reviewers

- Not tested: 9.2 (2)–(4) cite no source; the description says the published comparison of analytic and algebraic boundary constructions that BHKRY §3.9 relies on could not be opened. `TauCetiRoadmap/ShimuraCompactifications/README.md`, lines 4447–4551.
