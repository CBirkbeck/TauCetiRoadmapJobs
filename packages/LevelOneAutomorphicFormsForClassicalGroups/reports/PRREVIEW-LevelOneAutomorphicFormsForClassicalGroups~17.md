# Review of LevelOneAutomorphicFormsForClassicalGroups (pull request #4856 at e022175)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 160 changed lines since `d2ef351`. Accepted, with no finding. The change replaces the roadmap's remaining supplier contracts by citations of sections that exist at this head and state what is used (AutomorphicFormsOnReductiveGroups §§6.9 and 7.8, ModularityAndLanglandsExtensions §3.34, CFSGBasicProperties §8.5, ReductiveGroups §9B.6), rewrites the proof route of §4.2 as an induction that I checked step by step, and states Böcherer's criterion in §6.12 as a target of this roadmap; the sign formulas of §§3.9–3.12 were recomputed against §3.34 and agree. One small correction and three format notes, none blocking; one question for the author and two facts for the human reviewers.

## C01 — The *Needs:* line of §6.12 reads as if MetaplecticAutomorphicForms §6.14 supplied Böcherer's criterion, which it does not state

An implementer who follows the *Needs:* line (line 2182) to prove the criterion finds in §6.14 a statement of another shape: global nonvanishing "in the first-occurrence range", equivalent to the nonvanishing of normalized local functionals and a special `L`-value, with a possible change of real signatures. It has no level-one harmonic theta map, none of the factors `γ_g^k`, `C_g(·, ν)`, `ω_g`, and no range restriction is made in §6.12 (its own first Check evaluates the `L`-function at `−12` for `(g, n) = (24, 24)`). The body of §6.12 is careful ("its adelic counterpart is"), so nothing false is asserted; only the *Needs:* line overstates.

Mark the item in the *Needs:* line as the comparison only, for instance "MetaplecticAutomorphicForms §6.14 (the adelic counterpart, for comparison; the criterion itself is Böcherer's Theorem 5)", and the same in the supplier-contract bullet at line 3147 if wished.

## N01 — The heading "6.12 Böcherer's criterion in five cases" (line 2168) now heads a statement for every `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`

The five cases are the instances §8.8 uses. If the heading is reworded, keep the id and leave an anchor line for the old heading.

## N02 — Untouched text: the heading "4.13 Mass tables through SO₁₇ and Sp₁₆" (line 1484) and the label "4.17 The masses of Sp₁₆" (line 1563) name masses the text says are not determined

Unchanged from the previous review: the layer's opening says the masses of `SO₁₅`, `Sp₁₄`, `SO₁₆`, `SO₁₇` and `Sp₁₆` are not determined here.

## N03 — Untouched text: §1.6 (line 286) does not name the Tau Ceti declarations that realise its first two items

Unchanged from the previous review: at the pin, `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean` has `TauCeti.ModularForm.ClassicalWeightVector`, `ClassicalWeightVector.ofDoubledCoords`, `ClassicalWeightVector.IsRegular` and `ClassicalWeightVector.isRegular_iff_no_repeated_coordinates_except_central_zero`. An *In Tau Ceti:* line after the statement would name them; the statement stays.

## Questions for the author

- §6.12 states the criterion for all `n ≡ 0 mod 8`, `g ≥ 1`, `ν ≥ 1`. The one readable text, BoechererNote p. 1, states it with the rank equal to 16 or 24 and weight 13. Does Böcherer's Theorem 5 carry a further hypothesis (a relation between `n` and `g`, a parity of `g`) that the general statement should repeat? Böcherer's 1989 paper is not among the recorded texts and I could not open it. The general statement was already in the roadmap on `main` (as the contract asked of MetaplecticAutomorphicForms), and the one instance I could test outside the five cases agrees with a known theorem (table below).

## Previous findings

The previous review (at `c55486b`) had no finding. Its remarks:

- C01 (six statements asked of suppliers) — repaired. "AutomorphicFormsOnReductiveGroups §7.8" (lines 1905, 2118–2119, 2221, 2232, 2522); §4.2 no longer uses a volume-rationality contract ("by induction on the rank of `G`", line 1238); "ModularityAndLanglandsExtensions §§3.22 and 3.34" (lines 1043, 1076, 1091); §6.12 states Böcherer's criterion itself (lines 2170–2180); "imported from CFSGBasicProperties §8.5" (line 2642); the integral spinor norms at `p = 2` are GeometryOfNumbersAndQuadraticArithmetic §2.10 (supplier contract, "§2.10: for `p = 2` and every regular quadratic form"). The README has no "must provide" contract and no gap token left.
- N01 (headings 4.13 and 4.17) — not repaired, untouched text: N02 above.
- N02 (§1.6 names no Tau Ceti declaration) — not repaired, untouched text: N03 above.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.3 *Needs:* | ReductiveGroups Layer 9, §9B.6 | yes (on `main`; folder not changed here) | yes | split `SO(q_{2n+1})`, `SO(q_{2n})` (`n ≥ 2`) ≅ pinned adjoint `B_n`, `D_n` models over `ℤ` |
| §1.3 *Needs:* | AutomorphicFormsOnReductiveGroups §2.4 | yes (line 396; clause untouched) | yes | discrete series exist exactly when a Cartan is compact modulo `A_G`; its Check: split `SO(3,3)` has rank 3, compact rank 2, none, the case `SO_{4n+2}` excluded in §1.3 |
| §3.4 statement and *Needs:* | AutomorphicFormsOnReductiveGroups §§2.4, 6.7–6.9 | yes (§6.9 added at this head, line 1322) | yes | `L_k` unitarizable iff `k_g ≥ g − u − v/2`; eigenvalues `0, ±(k_i − i)`; discrete series for `k_g > g`; uniqueness |
| §3.4 *Needs:* | ModularityAndLanglandsExtensions §3.22 | yes | yes | clause untouched |
| §§3.9, 3.11, 3.12 *Needs:* | ModularityAndLanglandsExtensions §§3.22, 3.34 | yes (§3.34 added at this head, line 1983) | yes | §3.34 gives the character of the contragredient `π_g(k)^∗`, the lowest-weight module, per block and per Whittaker class; signs recomputed below |
| Layer 3 Dependencies | ModularityAndLanglandsExtensions §§3.4, 3.8, 3.15, 3.17, 3.20–3.22, 3.33, 3.34; AutomorphicFormsOnReductiveGroups §§2.2, 2.4, 6.7–6.9 | yes | yes | only §§3.34 and 6.9 are new |
| §4.2 *Needs:* | AutomorphicSpectralTheory §6.20 | yes (line 3216) | yes | `EP(G; λ) = T_geom(G; λ)` at level one, alternating trace on finite-dimensional `L²` cohomology |
| §4.2 *Needs:* | LieHighestWeight Layer 6; ClassicalGroups Layers 3–5 | yes (Weyl character formula and orbit sums; highest weights, characters, dimensions) | yes | characters of `V_λ` and their span |
| §6.2 *Needs:* | AutomorphicFormsOnReductiveGroups §7.8; AutomorphicSpectralTheory §4.10 | yes (§7.8 added at this head, line 1524) | yes | `F ↦ φ_F` carries `L²_k` and `S_k` to square-integrable and cuspidal forms |
| §6.10 *Needs:* | AutomorphicFormsOnReductiveGroups §§7.4, 7.8; ModularityAndLanglandsExtensions §3.8 | yes | yes | §7.8 replaces "§7.2a with the extension" |
| §6.12 *Needs:* | MetaplecticAutomorphicForms §6.14 | yes (line 1745) | as the adelic comparison only | first-occurrence range, local functionals; not the criterion (C01) |
| §7.1 statement and *Needs:*; Layer 7 Dependencies | AutomorphicFormsOnReductiveGroups §7.8 | yes | yes | `L²_k(Γ) ≅ Hom_{(𝔤,K∞)}(ρ_k, 𝒜²)` when `L_k` is unitarizable, cusp forms to cusp forms, Hecke relation |
| §8.5 statement and *Needs:* | CFSGBasicProperties P2-L, §8.5 | yes (§8.5 added at this head, line 1229) | yes | average characteristic polynomial `t²⁴ + t¹⁶ + t¹² + t⁸ + 1`; invariants a line in degrees `0, 8, 12, 16, 24` |
| §8.5 statement and *Needs:* | OrthogonalTamagawaAndLatticeMass §4.2 | yes (on `main`, line 534; folder not changed here; clause untouched) | yes | rank-24 class number 24 and the uniqueness of the rootless class, which carries the result from Conway's model to every rootless `L` |
| §8.5 *Needs:* | Rank24LatticeConstructions Layer 6 | yes (on `main`, line 823; folder not changed here; clause untouched) | yes | `leechLattice` by Construction B and the odd shift: even, unimodular, no vector of norm 2 |

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.12, `χ(s_{i₁}s_{i₂})` exponent `⌊δ(−1)^{k′−a}a/2⌋` against §3.34's `ε₁ε₂ = (−1)^{⌊σ′a/2⌋}` | case (2)/(H1), case (3)/(H2) | §3.34: `σ′ = (−1)^{k−a}δ`, resp. `(−1)^{k−a−1}δ`; README with `k′ = k`, resp. `k − 1`: `δ(−1)^{k′−a}` | equal in both | none |
| §3.12, `χ(s_{i₀}s_{i₂})` factor under `P`, against §3.34's `ε₂ε₃` | (H1) with `η₂ = sgn^{k+1}`; (H2) with `η₂ = sgn^k` | §3.34: `σ′(−1)^{a+1} = δ(−1)^{k+1}`; `σ′(−1)^a = δ(−1)^{k−1}`; README: `δ(−1)^{k−1}` | equal | none |
| §3.12, the factor when `P` fails | (H1) `η₂ = sgn^k`; (H2) `η₂ = sgn^{k−1}` | §3.34: `1`; `−1`; README `(−1)^{k−k′}`: `1`; `−1` | equal | none |
| §3.9 sign identity `(−1)^{⌊εa/2⌋} = ∏_{j≤a}(−1)^{j−1}ε` against §3.34's per-block value | `ε = −1, a = 1`; `ε = 1, a = 3`; `ε = −1, a = 2` | `−1 = −1`; `−1 = −1`; `(−1)^{−1} = −1` and `(−1)(+1) = −1` | holds | none |
| §3.4 criterion against supplier §6.9 | `g = 1`; `g = 2, k = (1,0)`; `g = 4, k = (2,2,1,1)` | `u = 1, v = 0`: `k₁ ≥ 0`; `0 ≥ 1/2` false; `1 ≥ 4 − 2 − 1` true | same criterion both sides | none |
| §4.2 induction: Levi terms involve groups of smaller rank | `G = SO₃`; `G = Sp₄` | `SO₃`: Levi `GL₁`, term `1/2`; `Sp₄`: Levis `GL₁ × Sp₂`, `GL₂` (gives `T_ell(SO₃)`, rank `1 < 2`), `GL₁²` | recursion well founded | none |
| §4.2: `T_ell(G; λ)` rational for every dominant `λ` | `SO₃`, `λ = k` | `EP ∈ ℤ` (CT20 §1.4), `T_ell = EP − 1/2 ∈ ℚ` | rational, not integral | none |
| §4.2: traces separate the classes of `C(G)` | `SO₃`: identity, order 2 | `2j + 1` and `Σ_{m=−j}^{j}(−1)^m = (−1)^j`; `j = 0, 1`: rows `(1,1)`, `(3,−1)`, determinant `−4` | independent; one `λ` gives one equation only | none |
| §4.2: `C(G)` are `G(ℚ̄)`-classes, so characters separate them | `SO_{4n}` with `P(1)P(−1) ≠ 0` | §4.5: two classes with one characteristic polynomial, exchanged by `O_{4n}`; characters of `SO_{4n}` (not only of `O_{4n}`) separate them | uniqueness of the solution holds | none |
| §4.3 (sampled): Levi terms in `T_ell(G′; λ′)` and `T_ell(SO₃; λ″)` | CT20 (1.4.1)–(1.4.2) and the sentence after (1.4.5) | source: Levis `GL₁^a × GL₂^b × G′`; `T_ell(SO₃)` when `b ≠ 0`; formulas in Tai17 §3.3.4 | agrees | none |
| §6.12 criterion, general statement | `g = 1, n = 8, ν ≥ 1`, `k = 4 + ν` | `γ₁^k(0) = Γ(k−1)/Γ(k) ≠ 0, ∞`; `C₁(4, ν) = ∏_{i<ν}(−4 − i) ≠ 0`; `ω₁(4) = ζ(4)ζ(6)`; `L(3, F, St)` in the convergent range: every eigenform in the image | agrees with Waldspurger's spanning theorem for `E₈` | question above |
| §6.12 Check: points of evaluation `n/2 − g` | five cases | `8−8 = 0`, `12−8 = 4`, `12−12 = 0`, `12−16 = −4`, `12−24 = −12` | as stated | none |
| §6.12 formulas against BoechererNote p. 1 | `Γ_g`, `γ_g^k`, `ω_g`, `C_g`, `C_g(s, ν)`, `R` | identical up to the constants the note also leaves open; note writes `≠ 0`, README "finite nonzero" | agree | none |
| §8.5: dimension `= (−1)^g ·` coefficient of `t^{24−g}` | `g = 8`; `g = 2`; `g = 24` | coefficient of `t¹⁶` is `1`; of `t²²` is `0`; of `t⁰` is `1`; supplier: coefficient of `t^{n−j}` is `(−1)^j dim` | consistent with §8.5 of the supplier | none |
| §7.1: `dim L²_k(Γ_g)` counts representations with component `ρ_k` | `g = 1`, `F = Δ` | supplier Check: `K∞`-type `e^{ikθ}`, lowest type of `D_k⁺`; `φ_Δ = y⁶Δ(iy)` | conventions agree with §3.4 | none |

- Source locators checked against the text: CT20 §1.4, (1.4.1)–(1.4.5) and the sentences after (1.4.5) (CT20 lines 328–451); CT20 Proposition 5.12 and its proof (CT20 lines 2248–2257); BoechererNote p. 1 (lines 14–40). Of the seeded sample, §1.3 and §4.3 lie in changed or affected text and were checked; the other thirteen lie in untouched text the change does not affect.
- Library declarations opened at the pin: `TauCeti/NumberTheory/AutomorphicForms/ClassicalGroups/LevelOne/Weights.lean` (`ClassicalWeightVector`, `isRegular_iff_no_repeated_coordinates_except_central_zero`), for N03.
- Cross-roadmap citations resolved at this head: 15 rows above; the six new or changed supplier sections were read in full.
- Automatic checks: all passed, including the targeted build; no gap token or "must provide" contract remains in the README. Dependency check output: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration with `lake env lean`: `sorry` the only warning (lines 92, 135, 148, 160). `Suggested.lean` is unchanged since the merge base, so no signature comparison or one-tactic probe was due.
- The roadmap as a record: the folder differs from the merge base in the README only; 8 layers at both, no heading, id or item removed; §4.2 keeps its statement and changes its route; §6.12 keeps its id and widens its statement to the one the contract on `main` already gave.
- Pull request's text: the sentences on this roadmap hold at this head (§9B.6; four contracts become citations of §§6.9, 7.8, 3.34 and 8.5; §4.2 derives rationality from AutomorphicSpectralTheory §6.20 and §4.3; §6.12 states the criterion for all `n ≡ 0 mod 8`, `g, ν ≥ 1`; the spinor contract closed on `main`). The live description names the conflict of this README with the two open tree-wide revisions (the *Needs:* line of §8.5) and its resolution. The pull request's live head has moved past `e022175`; this report is of `e022175`.
- Overlap facts: no id this README cites is dropped or defined only by an open revision; none of the sections it newly cites (§§6.9, 7.8, 3.34, 8.5) is added by another open pull request. Five ids this pull request adds to other roadmaps are also added elsewhere: the second to merge renumbers its addition and its citations; this README cites none of them.

Overlap check: read SiegelModularForms, Rank24LatticeConstructions, OrthogonalTamagawaAndLatticeMass (on `main`; the closest open ones are revisions of the last; the list by results and headings is empty); nothing shared. Böcherer's criterion has no other owner: SiegelModularForms §8.3 cites Böcherer's Theorem 5 by its locator and does not state it.

Source independence: changed passages only; 4 passages (§4.2, §6.12, the §8.5 Check, the §7.1 opening) compared with 3 sources (CT20, BoechererNote, CT19a), none shared (the formulas of §6.12 are forced; the route of §4.2 is not the source's); largest share CT20, 122 of 182 source-key citations; no layer added, removed or reordered, so contents not compared.

Research link: the targets are the level-one classifications of Chenevier–Lannes (2014) and Chenevier–Taïbi (2020), which rest on Arthur's multiplicity formula and Taïbi (2017); Chenevier–Taïbi (2019) realise the weight-13 forms on the Leech lattice, using Böcherer's criterion (1989) and Mœglin–Renard (2018). Rests on the README's sources.

## Not verifiable

- Böcherer, *Siegel modular forms and theta series* (1989), Theorem 5: not among the recorded texts; §6.12 was checked against BoechererNote p. 1 and CT20 Proposition 5.12, which state it in the setting of the five cases.
- Tai17 Theorems 3.3.3–3.3.5 (the coefficients of the Levi terms that §4.2 calls rational) were not reopened; §4.3 is untouched and CT20 §1.4 confirms the shape of the terms.

## Source issues

- **Misprint** in CT20 at §1.4, after (1.4.5), p. 10: the source says rationality of the masses follows from Siegel's theorem on Artin `L`-values at non-negative integers; it should be at non-positive integers (`ζ(−1) = −1/12`, while `ζ(2)` is irrational); affects nothing.
- **Error** in CT20 at §5.2, p. 42: the source says the eigenvalues `0, ±(k_i − i)` of the infinitesimal character of `ρ_k` are distinct exactly when `k_g > g`; it should be that they are distinct when `k_g > g`, the converse failing for `g = 1`, `k = 0`; affects nothing.

## For the human reviewers

- **Declared gaps.** `packages/LevelOneAutomorphicFormsForClassicalGroups/design/plan.json` still lists `sp2g-lowest-weight-modules` and `split-orthogonal-regular-form`; the README at this head cites AutomorphicFormsOnReductiveGroups §6.9 and ReductiveGroups §9B.6 for them.
- **Licence.** §6.12 rests on Böcherer (1989), Theorem 5, read only through BoechererNote, an unpublished three-page note on one author's page; the README's reference list carries the note, and the 1989 paper has no recorded text.
