# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `b1afaa5`. The change replaces the declared gap for V. Lafforgue's `p`-adic estimate by a citation of GlobalShtukasAndFunctionFieldLanglands §1.22, which this pull request adds; the route and *Needs:* line of §5.2, the Layer 5 Dependencies, the scope bullet and the supplier contract were read against that section and against Lafforgue's Proposition 2.1 (Bull. SMF 139, p. 461), and the bound was recomputed on rank-two Kloosterman sums for `q = 2, 3`. The section's hypotheses cover the eigenfunction §5.2 builds and its conclusion is the bound §5.2 uses, so there is no finding. The head is the one the previous review read, so its two small corrections (one sentence of the description; the first page of [Wan93], in untouched text) and its format note stand; one fact about the board's gap record is left for the human reviewers.

## C01 — The description's sentence on the earlier batch for Galois representations no longer applies to this folder

The description lists this roadmap among the READMEs "also edited by the earlier batches", with "the batch for Galois representations and modularity lifting", and adds "Whichever merges later gets `main` merged in and its sentences that count the remaining contracts re-read." A reader expects a reconciliation still to come for this folder. There is none: that batch's text is already in the merge base and at this head (the contract on KloostermanMomentsAndPotentialAutomorphy §1.7, lines 2426–2430, with no gap token for scalar ordinarity), and the folder's whole change against `main` is the 16 lines on §1.22. Saying that the batch has merged and that this pull request is built on it would be right.

## C02 — Untouched text: References, [Wan93] (README line 2675), the first page disagrees with the same entry in KloostermanMomentsAndPotentialAutomorphy

This README gives Ann. of Math. 137 (1993), 247–293; KloostermanMomentsAndPotentialAutomorphy (its reference Wan93, line 3050) gives 249–293 for the same article, and 249–293 is the range the article is published under. Change 247 to 249. I did not reopen the journal's issue listing this round; the disagreement between the two READMEs is what was checked.

## N01 — In the new contract bullet (line 2450), `N` for a level reuses the letter the Conventions (line 61) fix for the principal nilpotent of the dual pinning `(B̌, Ť, N)`

"of some level" or the supplier's own phrase without the letter would avoid it; nothing depends on it.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| Contract bullet §1.22 (lines 2449–2453) | Clause by clause against supplier §1.22 and VL Prop. 2.1 (VL line 274–281) | Split `G`; nonzero cuspidal eigenform; level `N` mod `Ξ`; `ℚ̄_p`; finite-order central character; unramified `v`; `v(q_v)=1`; `ν ≤ ρ` | §1.22: same list, `v ∈ U∖|N|`. VL: `f` on `G(F)\G(A)/K a₁^ℤ⋯a_s^ℤ`, split `G`, unramified `x`, `v_p(q^{deg x})=1`, `N_p(c) ≤ ρ` | Contract is a case of the source; none |
| §5.2 with `H = SL₂`, `q = 2`, `a = 1` | `x + 1/x` on `𝔽₂^×` | Sum `ψ(0) = 1`, trace `−1`: `T² + T + 2`, 2-adic slopes `0, 1`; normalized `−1/2, 1/2` | `ρ = (−1/2, 1/2)`; §1.22 Check: bound iff both valuations in `[−1/2, 1/2]` | `ν = ρ`; bound holds; none |
| Same, `q = 3`, `a = 1, 2` | Sums `ψ(2)+ψ(1) = −1` and `2ψ(0) = 2` | `T² − T + 3`, `T² + 2T + 3`: 3-adic slopes `0, 1` each | Normalized `±1/2` | Bound holds with equality; none |
| §5.2 Check "purity alone does not give `ν ≤ ρ`" | Slopes `(−1, 1)` for SL₂ | Weight 0, `ν = (−1,1) = 2ρ`, not `≤ ρ` | §1.22 Check: class `diag(q_v, q_v⁻¹)` has `ν = 2ρ`, excluded | Agree; none |
| Torus factor (Checks of §5.2 and §1.22) | `G = 𝔾_m`, finite-order character; `a ↦ q^{deg a}` | `ρ = 0`; slope 0; degree character slope 1, excluded by hypothesis | §1.22: `ν = 0`; degree character `ν = ±1`, infinite order, excluded | Agree; none |
| "Level `N`" for the eigenfunction of §1.6 | Iwahori at `0`; `I(2)` at `∞`, Coxeter number `h` | Affine roots `α + n`, `n ≥ 2`: depth `≥ 2 − (h−1)/h = (h+1)/h ≥ 2/h`; torus part depth 2 | `K_N ⊂ I_0 × I(2)_∞` for `N = [0] + 2[∞]`; §1.22 takes any level `N`, `v ∉ |N|` | Hypothesis met on all of `𝔾_m`; none |
| Central lattice clause of the route | Almost-simple `G`; reductive with central torus | Centre finite, or invariance under the degree lattice of the connected centre | Supplier §0.10: `Ξ = {1}` for semisimple `G`; VL: `a_i` with degrees a lattice in `ℤ^s` | Agree; none |
| Normalisation of the Satake class | `√q ↦ −√q`; `c ↦ c⁻¹` | Valuation of `−1` is 0; `ν ↦ −w₀ν` | VL Prop. 1.1: `S(c_λ) = q^{⟨λ,ρ⟩}[V_λ] + …`; `−w₀ρ = ρ` (VL line 224–226) | Bound independent of both choices; none |
| `ρ` (overview, §5.1 Check, §1.22) | `H = SL₂` | Half sum of positive coroots of `H`: `(−1/2, 1/2)` | VL: `2ρ = Σ α` in `X^*(T) = X_*(T̂)`, cone of positive coroots of `Ĝ` (Lemma 1.3) | Same element; none |
| Layer 5 Dependencies and scope bullet (lines 1205–1207, 2306–2308) | Supplier headings and gap tokens at this head | Cites §§0.14, 1.4, 1.12, 1.22; "relative geometry … central sheaves are supplier gaps", estimate "is its §1.22" | Headings 0.14, 1.4, 1.12, 1.22 present; `gap:cuspidal-newton-bound` occurs 0 times here; the two other gaps still declared | Agree; none |
| [Wan93] page range (C02) | Same entry in two READMEs | 247–293 | KloostermanMomentsAndPotentialAutomorphy: 249–293 | Differ; C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §5.2 | GlobalShtukasAndFunctionFieldLanglands §1.22 | yes, added by this pull request at the end of Layer 1 | yes: `ν_v ≤ ρ` for a nonzero cuspidal eigenfunction with finite-order central character, split `G`, `ℚ̄_p` coefficients | target resting on VL Proposition 2.1, said so in the unit |
| §5.2 | GlobalShtukasAndFunctionFieldLanglands §0.14 | yes | yes: cuspidal functions on `Bun_{𝒢,N}(𝔽_q)/Ξ` | unchanged citation |
| §5.2 | GlobalShtukasAndFunctionFieldLanglands §1.4 | yes | yes: `ℓ`-adic sheaves on finite-type stacks with the trace formula | unchanged citation |
| §5.2 | GlobalShtukasAndFunctionFieldLanglands §1.12 | yes | yes: `h_{V,v}` equals the signed Frobenius trace of the Satake sheaf at a good place | unchanged citation |
| Layer 5 Dependencies | GlobalShtukasAndFunctionFieldLanglands §§0.14, 1.4, 1.12, 1.22 | yes | yes, as above | — |
| Exact supplier contracts | GlobalShtukasAndFunctionFieldLanglands §1.22 | yes | yes: the bullet's clauses are those of the section | — |

- Downstream use: §5.2 (`ν_a ≤ ρ` at every closed point of `𝔾_m`), 7 clauses: nonzero cuspidal eigenfunction → §1.6 with HNY Lemma 2.1; function–sheaf dictionary → GlobalShtukasAndFunctionFieldLanglands §1.4; Hecke eigenvalues as Frobenius classes → its §1.12; cuspidal functions modulo a lattice → its §0.14; Newton class → §5.1; the estimate → its §1.22; transfer to `Be_H†` → §1.8.
- Previous review (same head): no finding to repair. Its C01, C02 and N01 are unrepaired, as the head has not moved; they are C01, C02 and N01 above.
- Source locators checked against the text: 1 (VL Proposition 2.1, printed p. 461, with Proposition 1.1, Corollary 1.2 and Lemma 1.3, pp. 459–460).
- Cross-roadmap citations resolved at this head: GlobalShtukasAndFunctionFieldLanglands §§0.10, 0.14, 1.4, 1.12, 1.22, its reference [VL-Est] and its consumer line for this roadmap's §5.2 (no citation back as a supplier, so no cycle). Library declarations opened: none (no Lean change).
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added; the only text removed is the gap contract and its three tokens, replaced by the section contract and citations.
- Dependency check: `depcheck: 34 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. The merge order lists GlobalShtukasAndFunctionFieldLanglands before this roadmap and both are on `main`.
- Automatic checks: all passed; 11 supplier gaps are inherited from `main` in untouched text (not blocking; each closes by a section in its supplier, as this one did). `lake env lean` on `Suggested.lean` (unchanged): four `sorry` warnings (lines 68, 135, 147, 160), nothing else.
- Seeded sample: none of the 15 targets lies in a changed or affected passage; the passage affected through §5.2 is §5.3, whose use of the bound is unchanged. Pull request text: the table of new units (§1.22), the note that §1.22 is not derived in its unit, and "Every cited roadmap is on `main`" agree with the head; C01 is the one stale sentence.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomologyPartII; the one object the change touches, V. Lafforgue's `p`-adic estimate, is owned by GlobalShtukasAndFunctionFieldLanglands §1.22 and cited here; nothing else shared by the change. The two open pull requests that conflict with this one do so in other folders, not in this one.

Source independence: changed passages only; 2 passages compared with 1 source (the contract bullet and the route sentence of §5.2 with VL Proposition 2.1 and §2), none shared beyond standard terms; largest share XZ, the majority of the locators; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 4–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals, for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013); Layer 5 rests on V. Lafforgue's (2011) `p`-adic estimate for Hecke eigenvalues. From the README overview and VL Proposition 2.1.

## Not verifiable

- HNY Lemma 2.1 and Remark 2.2 (the cuspidal eigenfunction in the untouched part of the route of §5.2) were not re-read; the change leaves that clause as it was.
- [Wan93]: the journal's issue listing was not opened this round; C02 rests on the disagreement between the two READMEs.

## Source issues

- none

## For the human reviewers

- The board record `packages/KloostermanSheavesAndBesselIsocrystals/design/plan.json` still names `cuspidal-newton-bound` and `scalar-kloosterman-ordinarity` as gaps; at this head the README declares neither and cites GlobalShtukasAndFunctionFieldLanglands §1.22 and KloostermanMomentsAndPotentialAutomorphy §1.7.
