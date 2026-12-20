# Review of ModularSymbolsPadicLFunctions (pull request #7285 at c60d14a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `d021023`. The change replaces this roadmap's whole-layer citations of LocallyAnalyticDistributions by sections; each of the seventeen replaced citations was resolved against that roadmap at this head, and no statement, heading or Lean declaration changes. One finding: §2.4 now cites §§4.7–4.8 for the slope decomposition and its uniqueness, which that roadmap states in §4.16 (with the slope summands of §4.14), so the comparison of the ordinary projector with the slope-zero summand is left without a supplier. There are five small corrections (two in untouched text) and one format note, none blocking; nothing is left for a human to decide.

## R01 (P2) — §2.4 cites LocallyAnalyticDistributions §§4.7–4.8 for the slope decomposition and its uniqueness, which are in §4.16

An implementer of "Ordinary and slope-`h` projectors" who follows the *Needs:* line reaches the two root-kernel sections and finds neither a slope decomposition nor a uniqueness statement, so the claim that `e_ord` cuts out the slope-zero summand has no supplier. The sentence at lines 1542–1543 reads "it agrees with the slope-zero summand of `u` in the slope decomposition of LocallyAnalyticDistributions §§4.7–4.8, by uniqueness of slope decompositions", and the *Needs:* line (1552–1553) cites "§§4.1, 4.7–4.8 (complete continuity over a field, finite projective slope summands, uniqueness of `h`-slope decompositions)". At this head §4.7 (Analytic resolvents and topological root projectors) and §4.8 (Finite generation and projectivity of root kernels) treat the kernel `ker((1 − au)^h)` at one Fredholm root `a`; the word "slope" does not occur in either. The decomposition is §4.16 (Fredholm factorization and numerical summands), its uniqueness is §4.16 (Uniqueness of the `h`-slope decomposition), and the finite projective slope summands are named in §4.14. One root kernel is not the slope-zero summand: for `u = diag(1, −1)` on `K²`, `p` odd, `X_ord = K²`, while the root kernel at `a = 1` is the line `Ke₁`. On `main` the citation was Layer 4, which contained §4.16; this roadmap's own supplier contract (lines 2766–2768) already names §4.16 for "uniqueness of `h`-slope decompositions".

The smallest change: cite §4.16 in the sentence ("the slope decomposition of LocallyAnalyticDistributions §4.16") and on the *Needs:* line ("§§4.1, 4.7–4.8, 4.14 and 4.16"), and add 4.14 and 4.16 to the Layer 2 Dependencies list (line 1680) and to the Scope bullet at lines 2617–2618, whose "§§4.1–4.2 and 4.7–4.8 (… and slope decompositions)" has the same gap.

## C01 — The item cited for the restriction maps of §2.2 states less than the sentence says

At lines 1423–1425 the restriction maps `A[r₁] → A[r₂]`, `r₁ > r₂`, are "completely continuous with dense image (LocallyAnalyticDistributions §0.3, compact restriction to a smaller radius)". That item gives a continuous, injective, completely continuous restriction from analytic radius `h` to `h + 1`; it does not state density of the image, and it covers the step `A[1] → A[1/p]` that §2.4 uses but not radii outside `p^ℤ`. The claim is true (the smaller domain is a Weierstrass domain of the larger), and the mismatch was there under the Layer 0 citation too. Either say "completely continuous (…§0.3…); the image is dense because polynomials in the local coordinates are dense in each `A[r]`", or restrict the citation to the radii it covers.

## C02 — The Layer 4 Dependencies paragraph names two sections no Layer 4 section cites, and Layer 3's omits two that its sections cite

Line 2487 now lists "LocallyAnalyticDistributions §§1.1, 1.2 and 1.4", but the only citation in Layer 4 is §1.2, in Pollack's half-logarithms (line 2317). §1.4 is cited in Layer 3 (§3.0, line 1788), and §2.1 in §3.2 (line 2013, changed here), while the Layer 3 paragraph (line 2146) lists only "§§2.3, 3.3, 4.15–4.16". §1.1 is cited by no *Needs:* line of the roadmap, yet it also stands in the supplier table row (line 2826). Either write "§1.2" at line 2487 and add §§1.4 and 2.1 to line 2146, or add §§1.1 and 1.4 to the *Needs:* line of the Layer 4 section that uses them.

## C03 — No merge order is stated against #7284, which changes the same *Needs:* paragraph

Pull request #7284 rewrites "AutomorphicLFunctionsAndLocalFactors AL.5" on the line directly below the "LocallyAnalyticDistributions §2.1 (Amice–Vélu–Višik)" citation this pull request rewrites (§2.5, lines 1638–1639), and a trial merge of the two heads conflicts in `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`. The two changes are independent in content. Say in one of the two descriptions which merges first, and rebase the other on it.

## C04 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, "From TauCetiRoadmap.LocallyAnalyticDistributions", lines 2763–2765: the Amice–Vélu–Višik theorem is in §2.1, not §2.3

The supplier contract attributes "the Amice–Vélu–Višik theorem: two distributions of order `r` … coincide when `r < N + 1`, and `d^{N+1}δ₀` shows the threshold is sharp" to §2.3. In LocallyAnalyticDistributions that statement, with the same counterexample, is the last target of §2.1; §2.3 has the several-variable versions (determination by finite characters and polynomial moments, failure at a critical coordinate order). The lines this pull request changes cite §2.1 correctly, so the contract now disagrees with them. Moving "the Amice–Vélu–Višik theorem … sharp" before "and §2.3" would fix it, in a separate pull request or this one.

## C05 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, line 1283: the sign decomposition is in §0.3, not §0.5

The proof of the norm relations passes to signed symbols "using the Hecke equivariance and sign decomposition of §0.5". §0.5 gives the `Γ₁(N)` Hecke operators; the plus/minus decomposition is the target of §0.3, which the section's *Needs:* line lists. "The Hecke equivariance of §0.5 and the sign decomposition of §0.3" makes the pointer match. For a separate pull request.

## N01 — Untouched text: `TauCetiRoadmap/ModularSymbolsPadicLFunctions/README.md`, §1.4, lines 1271, 1275 and 1295: three code spans close with `)` instead of a backtick

The `U_ℓ`-eigenvalue, the normalized `T_ℓ` identity and the `η`-component each leave an odd number of backticks on their line, so the rendered paragraph swaps prose and code font. Replace each `)` by a backtick, in a separate pull request.

## Previous findings

- The previous report was of another pull request (#7284) and carried no finding. Its first two small corrections concern that pull request's description and do not apply here; its third (no merge order between #7284 and #7285) still holds and is C03; its untouched-text correction (§0.5 pointer) and format note (unclosed code spans) are not repaired, lie in text this change does not touch, and are carried as C05 and N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.4 `e_ord` = slope-zero summand (cites §§4.7–4.8) | `u = diag(1, p)`; `u = diag(1, −1)`, `p` odd | first: `X_ord = Ke₁` = root kernel at `a = 1`; second: `X_ord = K²`, root kernel at `a = 1` is `Ke₁`; supplier §4.16 gives the full `≤ 0` summand and uniqueness | Fail: R01 |
| §2.5 uniqueness via Amice–Vélu–Višik (§2.1) | `r = h`, `N = k`; `h = k + 1/2`; `h = k + 1`; `k = 0` | supplier: unique iff `N ≥ [r]`; `[k + 1/2] = k ≤ k` unique; `[k + 1] > k` fails, `d^{k+1}δ₀`; `k = 0`: `dδ₀` kills locally constants; README: `h < k + 1` | Pass |
| §2.5 ordinary case: 0-admissible is a bounded measure (§2.1) | `h = 0` | README: `‖μ‖_r` bounded; supplier (d) with `r = 0`: `‖μ‖_{LA_n} = O(1)`, `D₀ = C⁰′`, determined by `μ(a + p^nℤ_p)` | Pass |
| §2.5 `h`-admissibility dictionary (§2.1) | `s = p^{−n}`, `|λ| = p^{−h}` | README: `|λ|^{−n} = p^{nh}`; supplier: `‖μ‖_{LA_n} = O(p^{rn})`, `r = h`, naming Pollack–Stevens Definition 6.1 | Pass |
| §2.2 compact restriction (§0.3) | `r = 1 → 1/p`; `r = p^{1/2}`; density | valuation `−log_p r`: `0 → 1`, the supplier's `h → h + 1`; `−1/2` not a stage radius; density absent from the item, true by Weierstrass domain `|∏(z − a)| ≤ 1/p` | Pass with C01 |
| §3.2 sharpness of the threshold (§§2.1, 2.3) | `h = k + 1`, one variable; tensor case | §2.1: `d^{N+1}δ₀` of order `N + 1`, zero on degree `≤ N`; §2.3: `d_i^{N_i+1}δ₀` in one coordinate; README: strict `h < k + 1` | Pass |
| §4.2 half-logarithms on the open disc (§1.2) | factor at `T = 0`, `j = 0`; `‖t‖ ≤ R < S < 1` | `Φ_m(1)/p = 1` (Mathlib `Polynomial.eval_one_cyclotomic_prime_pow`); supplier tail bound `M(R/S)^N → 0`, analytic evaluation for `‖t‖ < 1` | Pass |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 definition of `A(ℤ_p)` (text) | LocallyAnalyticDistributions §0.1 | yes | yes: translated closed disc with Gauss norm; `LA(ℤ_p, L)` with its inductive-limit topology, taken there from PadicFunctionalAnalysis §4.3 | — |
| §2.2 restriction maps (text and *Needs:*) | LocallyAnalyticDistributions §0.3 (Compact restriction to a smaller radius) | yes | complete continuity and injectivity for `h → h + 1`; not density | C01 |
| §2.2 *Needs:* | LocallyAnalyticDistributions §0.0, §0.1, §4.15 | yes | yes: Locally convex limits; discs; Universal-character coefficient action, Cocycle law and handedness (both labels exist in §4.15) | each id carries its own sign |
| §2.4 text and *Needs:* | LocallyAnalyticDistributions §§4.1, 4.7–4.8 | yes | §4.1 complete continuity: yes; slope decomposition and uniqueness: no, they are §4.16 (and §4.14) | R01 |
| §2.5 Interpolation and uniqueness (text and *Needs:*) | LocallyAnalyticDistributions §2.1 | yes | yes: The Amice–Vélu–Vishik extension and uniqueness theorem | — |
| §2.5 Interpolation and uniqueness (*Needs:*, a line the change edits; this citation is unchanged) | AutomorphicLFunctionsAndLocalFactors AL.5 (Refined `GL₂` Euler factors and conductor tests: the ordinary `GL₂` interpolation factor) | yes, on main: AL.5.4 and AL.5.4.1 | yes: `E_p(χ,j) = (1 − χ(p)p^j/α)(1 − χ⁻¹(p)ε(p)p^(k−j)/α)` for a good prime and nonzero `α`; at `χ = 1` it is `e` times the factor `1 − ε(p)p^(k−j)/α` of §2.5; `E_p = 1` for a ramified `χ`, with `α^(−ν)` separate, as `e = 1` and `α^(−n)` here | — |
| §2.5 Ordinary p-adic L-functions are integral measures (text and *Needs:*) | LocallyAnalyticDistributions §2.1 | yes | yes: Order zero is bounded measures | — |
| §3.2 failure of uniqueness (*Needs:*) | LocallyAnalyticDistributions §§2.1, 2.3 | yes | yes: counterexample at `r = N + 1` in §2.1; Failure at a critical coordinate order in §2.3 | — |
| §4.2 Pollack's half-logarithms (*Needs:*) | LocallyAnalyticDistributions §1.2 | yes | yes: Open-disc series, Uniform geometric tails, Analytic evaluation | — |
| Layer 2 Dependencies | LocallyAnalyticDistributions §§0.0, 0.1, 0.3, 2.1, 4.1, 4.7–4.8, 4.15 | yes | as the rows above; lacks 4.16 | R01 |
| Layer 4 Dependencies | LocallyAnalyticDistributions §§1.1, 1.2, 1.4 | yes | §1.2 only is cited in the layer | C02 |

- Cross-roadmap citations resolved: 17 changed citations of LocallyAnalyticDistributions, to 13 sections, each opened in that roadmap at this head (this pull request changes only Dependencies and consumer lines there); PadicFamilies in the same pull request cites §§4.14–4.16 for the same Riesz and slope decompositions.
- Source locators: the changed sentences carry none of their own; no source text was compared. Seeded sample: §§2.2, 2.4, 2.5, 3.2 and 4.2 hold changed lines, all supplier citations, checked above; the other ten targets are untouched.
- Record of the roadmap: 5 layers at the merge base and at the head; no heading, layer, item or Lean declaration removed, added or retitled.
- Dependency check: `depcheck: 52 roadmaps, 188 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 75 and 100), no error; the file is unchanged, so signatures and the one-tactic probe were not repeated.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Files changed outside the folder: the READMEs of ColemanIntegration, LocallyAnalyticDistributions, OverconvergentAutomorphicForms, PadicDifferentialEquationsAndRigidCohomology, PadicFamilies, PhiGammaModulesAndIwasawaCohomology and VectorBundlesAndIsocrystalsPartII, all the pull request's own folders with their own reviews; nothing else.
- The pull request's text: the title and the sentence on ModularSymbolsPadicLFunctions agree with the head (citations narrowed, no section, headline or supplier added or removed); the only omission is the order against #7284 (C03).

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared by the change (the first two cite this roadmap's §§0.4, 0.6, 1.1–1.3, 2.5, 3.0 and 4.3, which keep their ids; the analytic objects cited are owned by LocallyAnalyticDistributions alone).

Source independence: changed passages only; 9 changed passages compared with the supplier sections they cite and with 0 sources (they carry no source locator and add no source-derived wording); largest share [PS], as counted when the roadmap was reviewed in full; contents not compared (no layer added, removed or reordered).

Research link: the roadmap builds the overconvergent modular symbols and p-adic L-functions of Pollack–Stevens (2011) and the critical-slope theory of Bellaïche (2012), with Mazur–Tate elements (1987) at finite level; the changed citations concern the admissibility and operator-theoretic inputs. Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are stated in Pollack–Stevens, Ann. Sci. Éc. Norm. Supér. (2011), and Bellaïche, Invent. Math. 189 (2012); venues as the README's references give them, not verified again this round.

## Not verifiable

- [PS] §§3.1–3.3, 5.2–5.3, 6.1–6.4, [Bellaïche] §1.4.3 and [Pollack SS] §4.1 stand in sentences next to the changed citations; they are untouched, their texts are not among the cached sources, and they were not read this round.
- The description's counts of prerequisite units (1,295 to 463 for §2.2) were not recomputed.

## Source issues

- none

## For the human reviewers

- none
