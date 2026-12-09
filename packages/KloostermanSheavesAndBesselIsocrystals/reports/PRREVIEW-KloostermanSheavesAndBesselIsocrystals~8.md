# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `b1afaa5`. The change replaces the declared gap for V. Lafforgue's `p`-adic estimate with a citation of GlobalShtukasAndFunctionFieldLanglands §1.22, which this pull request adds. The route of §5.2, the Layer 5 dependencies, the scope bullet and the supplier contract were checked against that section and against Lafforgue's Proposition 2.1 (Bull. SMF 139, p. 461). The section's hypotheses (split group, cuspidal function of level `N` modulo a central lattice, `ℚ̄_p` coefficients, finite-order central character, `v(q_v) = 1`) cover the eigenfunction §5.2 builds, and its conclusion is the bound `ν ≤ ρ` that §5.2 uses. There is no finding. There are two small corrections: a sentence of the description that predates the merge of the earlier batch, and the first page of [Wan93] in untouched text. There is one format note. One fact about the board's gap record is left for the human reviewers.

## C01 — The description's note on the earlier batch for Galois representations no longer applies to this folder

The note in the description lists "the batch for Galois representations and modularity lifting" among the batches that also edited this README, and adds "Whichever merges later gets `main` merged in and its sentences that count the remaining contracts re-read." A reader would therefore expect a pending reconciliation for this folder. There is none. That batch is on `main` (it merged before the merge base), and this head already carries its text: the contract on KloostermanMomentsAndPotentialAutomorphy §1.7 at lines 2426–2430. A fix would be to say that the batch has merged and that this pull request is built on it.

## C02 — Untouched text: References, [Wan93] (line 2675), gives the wrong first page

The entry gives Ann. of Math. 137 (1993), 247–293. The journal's issue listing for volume 137, no. 2, gives pages 249–293, and the article before it (Mekler–Shelah) ends on page 248. KloostermanMomentsAndPotentialAutomorphy already gives 249–293 for the same article. Change 247 to 249. This settles the earlier review's question about the page range.

## N01 — In the new contract bullet (line 2450), the symbol `N` for a level clashes with the Conventions, where `N` is the sum of the simple root vectors of `Lie H`

"of some level" would avoid the clash, and so would another letter for the level.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| Contract bullet §1.22 (lines 2449–2453) against GlobalShtukasAndFunctionFieldLanglands §1.22 and VL Prop. 2.1 | Hypotheses clause by clause | Split `G`; cuspidal; level `N` mod `Ξ`; `ℚ̄_p`; finite-order central character; `v(q_v)=1`; `ν ≤ ρ` | §1.22: same list. VL: `f` on `G(F)\G(A)/K a₁^ℤ⋯a_s^ℤ`, `ℚ̄`-valued, no central-character hypothesis, `v(q^{deg x})=1`, `N_p(c) ≤ ρ` (VL line 274–281) | Contract ⊂ source; none |
| Same, `G = 𝔾_m` | Finite-order character; `a ↦ q^{deg a}` | §5.2 Check: finite order gives slope 0; the degree character has slope 1 and is excluded | §1.22 Check: `ρ = 0`, `ν = 0`; degree character `ν = ±1`, excluded | Agree; none |
| §5.2 route for `G = PGL₂`, `H = SL₂`, `q = 2`, `a = 1` | `x + 1/x = 0` on `𝔽₂^×` | Sum `ψ(0) = 1`; `T² + T + 2`; raw valuations `0, 1`; normalized `−1/2, 1/2` | `ρ = (−1/2, 1/2)`; GL₂ Check: bound iff `val(α), val(β) ∈ [−1/2, 1/2]` | `ν = ρ`, bound holds; none |
| Same, `q = 3`, `a = 1, 2` | Sums `ψ(2)+ψ(1) = −1`, `2ψ(0) = 2` | `T² − T + 3`, `T² + 2T + 3`: 3-adic valuations `0, 1` | Normalized `±1/2`, inside `[−1/2, 1/2]` | Agree; none |
| §5.2 Check "purity does not give `ν ≤ ρ`" | Slopes `(−1, 1)` | Pure of weight 0, `ν = 2ρ` for SL₂ | §1.22 Check: `diag(q_v, q_v⁻¹)` has `ν = 2ρ`, violates | Agree; none |
| "Level `N`" clause for the HNY eigenfunction | Moy–Prasad: barycentre `x`, `I(m) = G_{x,m/h}` at `∞`, trivial tame character at `0` | `G_{o,2}` at `∞`: affine roots `α + n`, `n ≥ 2`, value `≥ 2 − (h−1)/h ≥ 2/h`; Iwahori at `0` | So `K_N ⊂ I_0 × I(2)_∞` for `N = [0] + 2[∞]`; §1.22 asks a `K_N`-invariant `f` | Applies; none |
| Central lattice clause | Almost-simple `G`; reductive with torus factor | Route: centre finite, or eigenfunction invariant under the degree lattice of the connected centre | §0.10 Check: `Ξ = {1}` allowed for semisimple; VL: `a_i` whose degrees form a lattice of `ℤ^s` | Agree; none |
| Square-root and direction conventions | `√q ↦ −√q`; Frobenius versus inverse | Consumer `c_q = c_p^s`; valuation of `−1` is 0 | `ν` unchanged; `{ν ≤ ρ}` stable under `ν ↦ −w₀ν` since `−w₀ρ = ρ` | Convention-free; none |
| `ρ` (overview line 11, §5.1, §1.22) | `H = SL₂`, `H = GL₂` | Half sum of positive coroots of `H = Ĝ`; `(−1/2, 1/2)` | XZ §5.4.1: half sum of positive roots of `G` in `X_*(Ť)`; VL Lemma 1.3: cone of positive coroots of `Ĝ` | Agree; none |
| Layer 5 Dependencies (lines 1205–1207), scope bullet (lines 2306–2308) | Supplier headings and gap tokens at this head | §§0.14, 1.4, 1.12, 1.22 cited; "relative geometry … and central sheaves are supplier gaps" | Headings 0.14, 1.4, 1.12, 1.22 present; `gap:relative-level-geometry` ×12, `gap:equal-characteristic-central-sheaves` ×4, `gap:cuspidal-newton-bound` ×0 | Agree; none |
| [Wan93] page range (C02) | Journal issue listing 137(2) | 247–293 | 249–293; preceding article 221–248 | Differs; C02 |

- Downstream use: §5.2 (`ν_a ≤ ρ` for split almost-simple `G`), 6 clauses: nonzero cuspidal eigenfunction with fixed component values → §1.6 with HNY Lemma 2.1; function–sheaf dictionary → GlobalShtukasAndFunctionFieldLanglands §1.4; Hecke eigenvalues as Frobenius classes → its §1.12; finite-order central character and lattice → route of §5.2 with its §0.10; Newton class → §5.1; the estimate → its §1.22 (at this head); transfer to `Be_H†` → §1.8.
- Previous review: no finding. Its C01 is repaired: the bullet now reads "(and so of its `p`-adic companion, by §8.1 above)". Its C02 is repaired: the bullet now reads "for `p ≥ r + 2`; for every `p` by the proof sketch of KloostermanMomentsAndPotentialAutomorphy §1.7". Its question on [Wan93] is settled by C02.
- Source locators checked against the text: VL Proposition 2.1 with Corollary 1.2 and Lemma 1.3 (pp. 460–461); XZ Theorem 5.4.2(i) with its proof and §5.4.1 (p. 62).
- Cross-roadmap citations resolved: GlobalShtukasAndFunctionFieldLanglands §§0.10, 0.14, 1.4, 1.12, 1.22 and its Conventions (`U`, good places) at this head. The supplier lists this roadmap's §5.2 only as a consumer, so there is no cycle.
- Merge base against head: no layer, item or heading removed or retitled. The only text removed is the gap contract, replaced by the section contract. No Lean declaration changed.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. The merge order lists GlobalShtukasAndFunctionFieldLanglands before this roadmap, and both are on `main`.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) gave four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Seeded sample: none of the 15 targets lies in a changed or affected passage. The only passage affected through §5.2 is §5.3, whose use of the bound is unchanged.
- Pull request text: the new-unit table, the note that §1.22 is not derived in its unit, and "Every cited roadmap is on `main`" match the head. C01 is the one stale sentence.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII (its §2.2 states the algebraicity of Satake classes, not a `p`-adic bound) and PadicDifferentialEquationsAndRigidCohomologyPartII. The one object the change touches, V. Lafforgue's `p`-adic estimate, is owned by GlobalShtukasAndFunctionFieldLanglands §1.22 and cited here. No roadmap on `main` states it; the search was by the article and by Proposition 2.1.

Source independence: changed passages only; 2 passages compared with 2 sources (the contract bullet with VL Proposition 2.1, the §5.2 route sentence with XZ proof of Theorem 5.4.2(i)), none shared beyond standard terms; largest share XZ, about 100 of some 190 locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 4–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals (Theorems 1.2.4 and 5.4.2) and the functoriality conjectured by Heinloth–Ngô–Yun (2013). Layer 5 rests on V. Lafforgue's (2011) `p`-adic estimate. From the README overview, XZ §1.2 and XZ p. 62.

## Not verifiable

- HNY Lemma 2.1 and Remark 2.2 (the cuspidal eigenfunction of the untouched route of §5.2) were not re-read. The change leaves that clause as it was.

## Source issues

- none

## For the human reviewers

- The board record `packages/KloostermanSheavesAndBesselIsocrystals/design/plan.json` still declares `cuspidal-newton-bound` and `scalar-kloosterman-ordinarity` as gaps. At this head the README declares neither; it cites GlobalShtukasAndFunctionFieldLanglands §1.22 and KloostermanMomentsAndPotentialAutomorphy §1.7 instead.
