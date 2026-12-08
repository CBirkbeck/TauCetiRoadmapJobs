# Review of LFunctions (pull request #4687 at 608f067)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1270 changed lines since `0a7d567`. I checked the repair of the two earlier findings and four earlier corrections, every statement, route and citation the change adds or alters (§§2.1, 3.2–3.5, 3.7–3.8, 5.3–5.5, 6.5–6.13 and the Lean file), the record against the merge base, the Hecke and Lebacque locators, the elaboration and the dependency check. Both findings are repaired: Layer 3 now states its identities on the completed series before the continuation of §3.4, and §6.8 states the per-class kernel law that §6.13 continues the per-class completions from; no finding remains. There is one small correction, not blocking, and one item for the human reviewers: the most-cited source, Neukirch, could not be read.

## C01 — Three other open pull requests carry this folder as it stood before the repair, and the description orders only one

A reader of the description learns that the pull request ordering the remaining cycles is stacked on this one, but not what happens to the three others that touch the folder. Pull requests #4186, #4189 and #4349 carry `TauCetiRoadmap/LFunctions/README.md` and `Suggested.lean` byte for byte as they were at this pull request's first commit (`35b48f9`), so each differs from this head by the whole repair (251 lines against 118 in the two files) and conflicts with it; #4172 carries this head's files unchanged. None of the three changes a target of its own in this folder.

A sentence in the description would settle it, for example: "#4186, #4189 and #4349 carry an earlier copy of this folder and are rebased on this pull request once it merges; they change nothing in LFunctions themselves."

## Questions for the author

- Does `mellin_heckeMellinKernel` need `primitiveConductor K χ = 𝔪`? The Check of §6.8 now computes both sides as `0` at the modulus `(2)`, and for `𝔞` prime to `𝔪₀` the unfolding seems to read only the finite conductor (the scale, the card) and `χ_u` on ideals prime to `𝔪₀`. I did not carry the general unfolding through, so this stays a question.

## Earlier findings

- R01 (per-class kernel law unowned): repaired. §6.8 now has the target "The per-class kernel law … there is a constant `W'` with `|W'| = 1` and `f_D(χ, 𝔞, 1/u) = W' u^(1/2 + Tr p/n) f_{D⁻¹}(ψ, 𝔞', u)`", with continuity and decay, and §6.13's Needs cites it.
- R02 (Layer 3 cycle): repaired. §3.2: "the identities of this section are stated for the series"; `mellin_mellinKernel` (§3.3) is on the series; `completedPartialZeta_eq_tsum` and the four forms that read the canonical function are in §§3.4–3.5, and §2.1 and §3.8 cite §3.4.
- C01 (`|W| = 1` from the closed form): repaired by another route. §6.11: "Putting `1/u` for `u` in the law of `χ` and using this gives `F_D(χ, u) = W conj(W) F_D(χ, u)`", with the two inputs stated in §6.8.
- C02 (conductor of the inverse): repaired. §6.5: "if `ψ` presents the inverse of the Hecke character of `χ`, then `primitiveConductor K ψ = primitiveConductor K χ`".
- C03 (Check at the modulus `(2)`): repaired. The Check now names `unitaryPartialCompletion_eq_mellin` (§6.13) for `Γ_ℝ(s)(1 − 2^(−s)) ζ(s)` and says both sides of `mellin_heckeMellinKernel` are `0` there.
- C04 (interface change not in the description): repaired by the description's "Interface." paragraph.
- N01 (`unitaryPartialCompletion_eq_tsum` at every presentation): repaired. §6.13: "for every presentation `χ`, at its conductor or not", with the inclusion–exclusion route.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| `mellin_mellinKernel` (§3.3, new) | `K = ℚ`, `I = ℤ` | kernel `θ(iu)/2`, `a₀ = 1/2`; Mellin at `s/2` of `∑_{m≥1} e^(−πum²)` is `π^(−s/2)Γ(s/2)ζ(s) = Γ_ℝ(s)ζ(s)`; right side the same | sound |
| §3.2 series identities (restated on the series) | `ℚ`; `ℚ(√−5)`, two classes | `ℚ`: `w = 2`, `∑_{m≠0}|m|^(−s)/2 = ζ(s)`; class sum: each `𝔟` has `𝔟·rep c` principal for one `c`, total `ζ_K` | sound |
| `completedPartialZeta K (xI) = completedPartialZeta K I` | `x ∈ Kˣ` | index sets `{𝔟 : 𝔟I principal}` and `{𝔟 : 𝔟xI principal}` equal; prefactor has no `N(I)`; `meromorphicContinuation_congr` applies | sound |
| `completedPartialZeta_eq_tsum` (§3.4) | `ℚ`, `s = 2` | series `Γ_ℝ(2)ζ(2) = π/6`; canonical side equals it once `Λ(s/2)` of the pair is the witness; no later section used | sound; order §3.2 → §3.3 → §3.4 |
| `completedDedekindZeta_eq_sum_completedPartialZeta` (§3.5) | `ℚ(√−5)` | `h = 2`, `r = 1`, `R = 1`, `w = 2`: each class has residue `2a₀ = 1`, sum `2 = 2^(r₁+r₂) hR/w`, the residue of §3.5 | sound |
| Inversion keeps the conductor (§6.5, new) | `χ₄`; `‖·‖^(−m)`, `m` odd | finite: `finiteConductor_inv`; real: `realParity ∈ ZMod 2`, `−ε = ε`; exponent `−m ↦ m`, parity kept; `∞` stays | sound |
| Kernels independent of the domain; conjugate kernels of the inverse (§6.8, new) | angular character of `ℚ(i)`, `k > 0`; `χ₄` | `ψ_f = χ_f⁻¹ = conj χ_f` (roots of unity); polynomial `conj(z)^k ↦ z^k`; real exponent `ε_w` kept; constants real | sound |
| Per-class kernel law (§6.8, new) | trivial `ℚ`, `𝔞 = (2)`, `𝔞' = (3)`; `χ₄`, `𝔞 = 𝔞' = ℤ`; scales | `½θ(i/u) = u^(1/2)·½θ(iu)`, `W' = 1`; `χ₄`: `k = 3/2`, `W' = 2i/(2i) = 1`; `λ_𝔞 λ_𝔞' N(β)² = 16^(−r₂)` | sound |
| Gauss sum in the per-class law | `b = βa'`, `α ∈ 𝔞`, `γ ∈ 𝔞'`, both `≡ 1 mod 𝔣₀` | coefficient `τ(ρ, αb) = τ(ρ, a'y)`, `y = αβγ ∈ 𝔣₀⁻¹𝔡⁻¹`, `y𝔣₀𝔡 = (α)𝔞⁻¹(γ)𝔞'⁻¹` prime to `𝔣₀`; `norm_gaussSum` applies | sound |
| `norm_of_heckeMellinTotal_inv` (§6.11, new route) | trivial `ℚ`; `χ₄`; `F ≡ 0` control | `W conj W = 1`: `1·1`, `1·1`; `F ≡ 0` impossible: Mellin `0` (or junk `0`) against a series with first coefficient `1` | sound |
| `heckeMellinTotal_inv` (∃!) | trivial `ℚ`; `ψ` at conductor | `θ(i/u) = u^(1/2)θ(iu)`, `W = 1`; uniqueness needs `F_{D⁻¹}(ψ,·) ≢ 0`, now supplied through §6.5 | sound |
| `rootNumber_eq_of_heckeMellinTotal_inv` | trivial `ℚ`; `χ₄` | `Λ(2) = π/6 = Λ(−1)`, ratio `1`; `Λ(χ₄, 2) ≠ 0`, `Λ(2)/conj Λ(−1) = W = 1`; `s = 2`, `1 − s = −1` off `{0, 1}` | sound |
| `rootNumber_inv` (route) | compose the laws over `D`, `D⁻¹` | `F_D(χ,1/u) = W W_ψ F_D(χ,1/u)`, so `W W_ψ = 1`; `(D⁻¹)⁻¹ = D` | sound |
| `unitaryPartialCompletion_eq_tsum` (every presentation) | trivial `ℚ` at `(2)`, `𝔞 = ℤ`; at conductor | `𝔢 ∈ {1, (2)}`: `ζ(s) − 2^(−s)ζ(s) = (1 − 2^(−s))ζ(s)`; at conductor `Λ = χ_u(𝔞)·series`, `χ_u(𝔞) ≠ 0` | sound |
| `grossencharacterFEPair_completed` | `Tr p = 0`; `Tr p > 0` | weak pair needs `Re z > k`: `Re s/2 > 1/2` holds; for `Tr p > 0` both constants `0`, strong pair, every `s` | sound |
| §6.8 Check, modulus `(2)` | `s = 2` | per-class completion `Γ_ℝ(2)(3/4)ζ(2) = π/8`; `mellin_heckeMellinKernel`: kernel `= a₀ = 1/2`, both sides `0` | true |
| `gaussSum_mul`, `norm_gaussSum` (§5.3) | `χ₄`, `y = 1/4`, `a = 2`; `ℚ(i)` mod `(1+i)³` | `τ(ρ,1/2) = −1 + 1 = 0 = conj ρ(2)·2i`; `|2i| = √4`; units `±1, ±i` distinct mod `(−2+2i)`, `ρ(−1) = −1`, `|τ| = √8` | sound |
| `IsPrimitiveResidueCharacter`, `gaussSum_of_finitePart_eq_top` | `𝔪₀ = ⊤` | no `𝔫 > ⊤`, vacuous; one unit, `ρ = 1`, `Tr(xy) ∈ ℤ`, sum `1` | sound |

- Downstream use: `completed_one_sub` for a Grossencharacter, 7 clauses: presentation → §6.1; inverse `ψ` → `exists_inverse` §6.1; card → §6.6; continuation → §6.9 from §6.8 and §6.11; `rootNumber = W` → §6.9; `|W| = 1` → §6.11; `ψ` at its conductor → §6.5.
- Source locators checked against the text: 5 in hecke-zetafunktionen-ii ((26) line 787 and (27)–(28) lines 791–798, §5, printed p. 29; (42)–(44) lines 996–1006, §6, p. 34; the vanishing case after (44), lines 1007–1010; (45) line 1029, p. 35), and lebacque-mertens Theorem 5 and Propositions 2–3 (lines 193, 369, 457) for the untouched §8.2 of the sample.
- Library declarations opened at the pins: Tau Ceti `meromorphicContinuation`, `meromorphicContinuation_eqOn`, `meromorphicContinuation_congr`, `meromorphicContinuation_eq` (`Analysis/Meromorphic/Continuation.lean`), `ofSeries_rootNumber`, `hasDirichletAgreement_ofSeries` (`NumberTheory/LFunctions/Data/Series.lean`), `HeckeCharacter.finiteConductor_inv`, `HeckeCharacter.infinityType_inv`, `ContinuousInfinityType.realParity` (a `ZMod 2`).
- Record: every backticked name of the README at the merge base is in the head's README; no layer or section id removed; §5.4 retitled with its subject kept and no roadmap links its old anchor; the five statements moved from §§3.2–3.3 to §§3.4–3.5 keep their names and statements. Lean declarations: 7 added, none removed (`norm_rootNumber` keeps its full name).
- Cross-roadmap citations resolved: ZerosOfLFunctions (consumes `completedPartialZeta_eq_mellin`, `completedDedekindZeta_eq_sum_completedPartialZeta`, `heckeMellinTotal_inv`, `grossencharacterFEPair`, all present), QuasiRiemannHypothesis (Layer 5 `gaussSum`, `gaussSum_mul`, `norm_gaussSum`), ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows (§§5.5, 6.13), ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups (§6.9). Internal references to the moved statements all point at §§3.4–3.5.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` exited 0 with 117 `sorry` warnings and nothing else. The elaborated type of `mellin_mellinKernel` matches its README statement and no declaration lost a binder. Padding was decided by reading for the one declaration added since the previous head (`mellin_mellinKernel` equates a Mellin integral with a series; no single tactic closes it). Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`; no file changed outside the folders this pull request owns.
- Ownership against open pull requests: the new names `mellin_mellinKernel`, `IsPrimitiveResidueCharacter` and `heckeMellinKernel` occur only in copies of this folder carried by the whole-tree pull requests of the same author.

Overlap check: read ZerosOfLFunctions (main), RiemannHypothesisStatementsAndConsequences (main) and GlobalNumberFields (in Tau Ceti at the pin). Shared objects: the kernel law and the functional-equation pair, owned by LFunctions §§6.8–6.9 and consumed by ZerosOfLFunctions; conductors of Hecke characters, owned by GlobalNumberFields in Tau Ceti and consumed here (`finiteConductor_inv`, `infinityType_inv`).

Source independence: changed passages only; 5 passages compared with 1 source (hecke-zetafunktionen-ii at (26)–(28), (42)–(44), (45) against §§6.8, 6.9, 6.11, 6.13), none shared beyond formulas, and the argument of §6.11 is not Hecke's computation of the conjugate; largest share neukirch-ant, 63 of 84 source citations, text not readable (uncertified), so passages citing it were not compared; arrangement not compared (no layer added, removed or reordered).

Research link: the changed layers carry Hecke's continuation and functional equation of Grössencharakter L-functions with a root number of absolute value one (Hecke 1920, §§5–6, (27)–(28), (44)–(45)), the analytic input of the zero-free regions that ZerosOfLFunctions and ShortGRH consume; rests on the README summary and hecke-zetafunktionen-ii.

## Not verifiable

- neukirch-ant VII (5.3)–(5.9), (6.2)–(6.4), (7.7), (8.3)–(8.5), cited in the changed §§3.2–3.4, 5.3, 6.7, 6.8, 6.11 and 6.13: uncertified (paywalled), cited by locator only.
- The sampled sections 1.2, 1.3, 2.2, 3.1, 3.6, 5.2, 6.2 are untouched by the change and cite only neukirch-ant: not checked against the text.
- washington-cyclotomic (§4.2, unchanged): uncertified.

## Source issues

- none

## For the human reviewers

- Not tested: neukirch-ant has the largest share of the source citations (63 of 84) and is recorded as uncertified, so the wording of the changed passages that cite it (§§3.2–3.4, 5.3, 6.7, 6.8, 6.13) was not compared with it.
