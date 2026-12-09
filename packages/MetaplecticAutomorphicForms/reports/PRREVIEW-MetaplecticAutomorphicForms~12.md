# Review of MetaplecticAutomorphicForms (pull request #4856 at 0bcebc6)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 65 changed lines since `6efc72c`. I checked the four added sections (2.8a, 3.45, 3.45a, 3.45b) and the changed consumer paragraph: every identity, branch and matrix convention of 2.8a was recomputed, including which Fourier operator lies over `S`; both cases of the argument for 3.45; the twist of the compactly induced module in 3.45a; the Steinberg vanishing of 3.45b against Atobe–Gan's first-occurrence theorem; the Gan–Savin and Kudla locators; and every supplier and consumer section the new units touch. All stated mathematics holds, so there is no finding. There are six small corrections (thin support for 3.45b, two units without a locator, an unstated overlap with the open revision #3027, a consumer omitted, a *Needs:* citation that points one section away from the owner of real Fourier inversion, and one remark on untouched text) and two format notes; none blocks, and nothing is left for a human to decide.

## C01 — 3.45b rests on a sentence of Gan–Savin that asserts the Steinberg vanishing without proving it

An implementer of 3.45b has no route: the section gives none, and its *Needs:* (3.10, 3.34, 3.41, 3.42) do not yield the vanishing. The cited place, GS23b, proof of Lemma 12.5 (GS23b lines 1456–1459 of arXiv v2), says that the Steinberg representation of `PGSp₆` does not take part in the correspondence with `PGSO₆` and uses it, with no argument and no reference.

The statement is true: in Atobe–Gan (2017), Theorem 4.1(1) (arXiv:1602.01299v1, p. 11), with `n=6`, `ε₀=1`, a nonzero lift to a six-dimensional space forces `l=n−m+ε₀=1∈T`, hence `χ_V⊂φ`, and the parameter `S₇` of `St` is irreducible; so `l(St)=−1` and both first occurrences are 8. The smallest repair cites a proof. Atobe–Gan's goes through the local Langlands parametrization of `Sp₆`, which 3.41 carries as a hypothesis; 3.45b would then either carry it too or name a route through Kudla's filtration (3.12) that avoids it.

## C02 — 2.8a and 3.45 state theorems with no source locator

These are the only units of the change without one, so a reader cannot place them in the literature. Their proof inputs are complete, so nothing is unsupported. Places I read that fit: for the operators of 2.8a, Kudla96 I.2, Proposition 2.3 and the formulas for `m(a)` and `n(b)` that follow it (Kudla96 lines 273–305); for the field case of 3.45, Li89 Theorem A is the stable-range theorem.

## C03 — 3.45 and 3.9a(ii) of the open revision #3027 state the same stable range, and no order is given

After both merge, this README would state one result twice. #3027 adds 3.9a to this roadmap; its part (ii) gives `Θ_{W_r}(π)≠0` for every irreducible `π` of `U(V)` once `W_r` contains an isotropic subspace of dimension `dim_E V`, for nonarchimedean `F` of characteristic zero and `E` a field or `F×F`. At `dim_E V=1` that is 3.45 at the finite places; 3.45 adds only the archimedean places. The description names its overlaps with #3027 in three other roadmaps but not this one. Whichever merges second would state the finite places of 3.45 as the case `dim_E V=1` of 3.9a(ii), keeping the archimedean part and the Check on splitness; the description would say so.

## C04 — The Downstream consumers paragraph leaves out the use of 2.8a

The paragraph (line 3486) says QSeriesPartitionsAndMockModularForms "uses the classical multiplier and Fourier conventions of Layer 7". At this head that roadmap cites 2.8a in six *Needs:* lines (its lines 737, 877, 896, 937, 951, 1084) and names it as the supplier of the classical pair model (line 1683). Adding "and the classical square-root model of 2.8a" to that sentence fixes it.

## C05 — The *Needs:* line of 2.8a cites AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 for Fourier inversion at the real place, which that section does not prove

2.8a is a statement over `ℝ` only, and it uses inversion (`F_S²f(x)=f(−x)`, behind `ω_ψ(Z)f(x)=−if(−x)`). §AL.0.3.1, on `main` and at this head, proves lattice duality and inversion "in positive characteristic" and says that at completions of number fields the same statements are AnalyticNumberTheoryPartII §5.3g's; §5.3g (*Local characters, self-dual measures and Fourier inversion*) is where the real case with `ψ_ℝ(x)=exp(2πix)` is stated. The line (534) would read "AnalyticNumberTheoryPartII §5.3g (Fourier inversion at the real place)", a supplier this README already cites elsewhere.

## C06 — Untouched text: the supplier contracts and 4.1a name owners of the number-field Fourier analysis that the *Needs:* lines no longer use

Raised in the previous round and unchanged; it is not this pull request's text. In `## Exact supplier contracts` (line 3535) the AutomorphicLFunctionsAndLocalFactors row names AL.0 headings that roadmap does not have ("*Characters, trace duality and self-dual measures*", "*Adelic Schwartz spaces, Poisson summation and partial transforms*") and places *Curve additive analysis* in AL.3 (it is §AL.0.6.1). AnalyticNumberTheoryPartII §§5.3g–5.3h, cited in several *Needs:* lines, has no row. A separate pull request would bring the row and 4.1a in line with the *Needs:* lines.

## N01 — The third Check of 3.45 (line 1131) uses 3.18, which the *Needs:* line does not list; "3.18 (Check only)" would record it.

## N02 — The second Check of 2.8a (line 539) is Mathlib's `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`), since `(−iτ)^{1/2}=e^{−πi/4}√τ` for principal roots; naming it would tie the Check to the library.

## Questions for the author

- Which version of GS23b do the pages of 3.45a and 3.45b come from? In arXiv v2 the proof of Lemma 12.5 is on p. 37 and the proof of Theorem 12.6 entirely on p. 38, so "p. 37" matches arXiv while "pp. 38–39" does not. If the published version (the one the References entry names) runs one page later, 3.45b's page would be 38 there. I could not read the publisher's copy.

## Previous findings

- The previous report had no finding and accepted. The folder is unchanged since the head it read, so its remarks stand as they were: its C01–C04 are C01–C04 here, its C05 is C06, its N01–N02 are N01–N02. Each was checked again against the text; none is repaired, none blocks. C05 here is new.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| 2.8a group law, centrality, nonsplitting | cocycle of `j`; `(1,−1)`; loop `k_θ` | `((φ₁∘g₂)φ₂)²=j(g₁,g₂τ)j(g₂,τ)=j(g₁g₂,τ)`; `(1,−1)(g,φ)=(g,−φ)=(g,φ)(1,−1)`; root of `e^{iθ}`: 1 to −1 | holds |
| 2.8a Gaussian law on generators | `m(a)`, `n(b)`, `S` | `a^{1/2}G_τ(xa)=a^{1/2}G_{a²τ}`, `φ²=a⁻¹=d`; `e(bx²/2)G_τ=G_{τ+b}`; `e^{−πi/4}F_SG_τ=τ^{−1/2}G_{−1/τ}` | holds |
| 2.8a: `F_S`, not its inverse, lies over `S` | even and odd test functions `G_τ`, `xG_τ` | `(F_SM)³=e^{πi/4}·(f↦f(−x))∝F_S²`; with `F_S⁻¹`: `(F_S⁻¹M)³=e^{πi/4}·id`, not `∝F_S⁻²` | `F_S` forced by `(ST)³=S²` |
| 2.8a relations in `Mp₂(ℤ)` | `τ=i` | `S̃²`: `√(−1/i)·√i=e^{πi/4}e^{πi/4}=i`; `(S̃T̃)³`: `e^{πi/4}·2^{−1/4}e^{πi/8}·2^{1/4}e^{πi/8}=i`; `Z²=(1,−1)`; `ω(Z)=−iF_S²` | holds |
| 2.8a proof input | norms; character | `‖G_τ‖²=(2 Im τ)^{−1/2}`, `Im gτ=Im τ/|cτ+d|²`, so `|κ|⁻²=|cτ+d|`; `κ_{xy}(τ)=κ_x(g_yτ)κ_y(τ)`; kernel: `±1` with `κ=1` is 1 | holds |
| 2.8a Checks | `G_i`; Poisson; section `s` | `Si=i`, `√i=e^{πi/4}`; `θ(−1/τ)=(−iτ)^{1/2}θ(τ)=e^{−πi/4}√τθ(τ)`; `s(−1)=(−1,i)`, `s(−1)²=(1,−1)`; `j(Tg,τ)=j(g,τ)` | all true |
| 3.45, `E` a field | `h∈E¹`, `μ|E¹=νη⁻¹` | `ω(h)(μf)=ν(h)μ(h)⁻¹μf=η(h)μf`; `|N h|=1`, no modulus | holds |
| 3.45, `E=F×F` | `a↦(a,a⁻¹)`; 3.2a with `A=F` | restriction to the first line is onto `S(F)`, equivariant for `ν(a)`·dilation; AL.1.2.5: dimension 1 for every quasi-character, `ℝ`, `ℂ` included | holds |
| 3.45 Checks | `η=ν`; `F=ℝ`; 3.18, `n=1` | `φ(0)` transforms by `ν`; `x^k`, `x̄^k` give weights `∓k`, all of `ℤ`; 3.18: `χ_V⊂φ` gives exactly one sign at rank 2 | true |
| 3.45a twist | `ξ` on `R`; quotient of `Ω⊗ξ` | `ξ|_R=χ(ν_G)χ(ν_H)⁻¹=1`; `(σ⊗χν_G)⊠(Θ(σ)⊗χ⁻¹ν_H)` is the isotypic quotient of `Ω⊗ξ≃Ω` | holds |
| 3.45a restriction and Checks | `g=diag(a,1,1,1)`; `(z,z⁻²)`; `χ=|·|^s` | `Λ²g` has multiplier `det g=a`; `z⁻²Λ²(z)=1`; `Λ²(ᵗg⁻¹)`: `a⁻¹`; `|z²|^s≢1` when `χ²≠1` | true |
| 3.45b vanishing | Atobe–Gan Thm 4.1(1), `n=6`, `m=6`, `ε₀=1`; `SL₂` control | `l=1∈T` needs `χ_V⊂S₇`: false; `l(St)=−1`, `m_down=m_up=8>6`. `SL₂`: `O(1,1)` lifts `|·|` to the trivial representation, not `St` | true; support thin (C01) |
| 3.45b Checks and `St` | conservation; `Ind(δ^{±1/2})` | `St` generic, lifts to `PGSO₈`, then `PGO₈`; 3.42 dichotomy then excludes `PGO_{5,1}` (`8+8=16`); constants are the quotient of `Ind(δ^{1/2})` | true |
| 2.4b, 1.3, 3.3, 3.34 (cited by new units) | what 2.8a, 3.45, 3.45a use | 2.4b: nonsplit `μ₂`-cover over `ℝ`, so connected; 3.3: `E` field or split, `ℝ`, `ℂ` included; 3.34: `Ω=c-Ind_R^{G×H⁺}ω` | supply it |
| Downstream consumers (changed line) | three consumers at this head | HodgeClassesForJacquetLanglands uses 3.45 at split places, archimedean included; LocalLanglandsCorrespondenceForG2 uses 3.45a (`det`, `Nrd`) and 3.45b as stated; QSeries uses 2.8a, unlisted | C04 |

- Source locators checked against the text: GS23b proof of Lemma 12.5 and proof of Theorem 12.6 (arXiv v2); Kudla96 I.2 Proposition 2.3 and the operators after it; Atobe–Gan Theorem 4.1 with its `ε₀`, for C01.
- Library declarations opened at the pin: Mathlib `jacobiTheta_S_smul` (`Mathlib/NumberTheory/ModularForms/JacobiTheta/OneVariable.lean`); no file of the pinned Mathlib or Tau Ceti mentions a metaplectic group.
- Cross-roadmap citations resolved: AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.1.2.5 (at this head; the pull request does not change their text), SmoothRepresentationsOfLocalGroups §SR.2.1 and AnalyticNumberTheoryPartII §5.3g on `main`; the consumer passages of HodgeClassesForJacquetLanglands, LocalLanglandsCorrespondenceForG2 and QSeriesPartitionsAndMockModularForms at this head.
- Record: the head removes or retitles no layer, item or heading; 64 lines added, one changed.
- Dependency check: `depcheck: 37 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass. `Suggested.lean` is unchanged from `main` and elaborates with four `sorry` warnings and nothing else; the elaborated types of its 11 declarations show no lost binder.
- Pull request text: the table row (§2.8a, §3.45, §3.45a, §3.45b), the note that 3.45b rests on a cited source, and "no Lean file changes" match the head; only the overlap with #3027 in this folder is unstated (C03).
- Ownership: no roadmap on `main` or at an open head states the square-root model, the similitude twist or the Steinberg vanishing; the line stable range is shared only with #3027's revision of this same roadmap.

Overlap check: read this roadmap at the head of #3027 and ThetaKernelsForUnitaryDualPairs there, AutomorphicLFunctionsAndLocalFactors (open heads and `main`), AutomorphicLFunctionsAndLocalFactorsPartII and AutomorphicSpectralTheory. The only shared object is the unitary stable range, owned by this roadmap in both texts (3.45 here, 3.9a(ii) in #3027; C03). Nothing else is shared.

Source independence: changed passages only; 5 passages compared with 3 sources (3.45a statement and proof input, and 3.45b, with GS23b; the operator formulas of 2.8a with Kudla96 I.2; 3.45b with Atobe–Gan Theorem 4.1), none shared beyond formulas and the dozen-word statement of 3.45b. Largest share BFH90, 92 of 289 locator lines; contents not compared, since the diff adds, removes or reorders no layer.

Research link: 3.45 is the local nonvanishing in Ichino–Prasanna's toric theta lifting (IP23, Lemma 9.1) used by HodgeClassesForJacquetLanglands; 3.45a and 3.45b are the twist and first-occurrence inputs of Gan–Savin's local Langlands correspondence for G₂ (2023, §12). Rests on the README and GS23b.

## Not verifiable

- GS23b, published version (Forum Math. Pi 11, e28): not readable through the sources service; arXiv v2 was read, so the pages of 3.45a and 3.45b are unconfirmed for the published version (question above).
- Atobe–Gan, published version (Invent. Math. 210, 2017): read as arXiv v1; published page numbers not checked.
- Li89 Theorem A and IP23 Lemma 9.1, offered in C02 as possible locators: the first was not reopened this round beyond its statement, the second not read.
- Seeded sample: none of its fifteen targets is changed. 3.2a is cited by 3.45 and was read for what 3.45 uses (the isometry group acting by `(a,a⁻¹)`); its source locators and the other fourteen targets lie in untouched, unaffected text and were not checked against their sources.

## Source issues

- **Gap** in GS23b at proof of Lemma 12.5, p. 37 (arXiv v2): the source says, with no argument or reference, that the Steinberg representation of PGSp₆ has no theta lift to PGSO₆; it should cite a proof, for instance Atobe–Gan (2017), Theorem 4.1(1); affects the proof.

## For the human reviewers

- none
