# Review of SiegelModularForms (pull request #6292 at 08ac3b5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `c50442c`. The change cites the new LatticePackingsAndPerfectForms 5.10 beside 5.6 as the genus-one case of 5.3, in the build guide, 5.3 and its Check, Layer 5's Dependencies, the scope and the supplier contracts; the folder is unchanged since the head the previous review read. 5.10 exists at this head and states what 5.3 uses (even lattice of even rank and level `ℓ`, harmonic coefficient of degree `d > 0`, cusp form of weight `m/2 + d` on `Γ₀(ℓ)` with character `χ_L`), and weight, group, character and cuspidality agree with 5.3 at `g = 1`. Accepted: no finding, one small correction (the genus-one identification reads `P` in two coordinate systems; raised before, not yet repaired) and two format notes; nothing is left for a human to decide.

## C01 — The genus-one identification equates `θ_{L,P}^{(1)}` with the sibling's `Θ_{L,P}` for the same `P`, but the two roadmaps evaluate `P` in different coordinates and over different coefficients

An implementer who writes the comparison of 5.3 with 5.6 and 5.10 literally gets a false equation, and a `P` harmonic in one sense need not be harmonic in the other. 5.3 evaluates a complex `P` at orthonormal coordinates, `P(Bv)` with `BᵀB = Gram` (line 1108; van der Geer's convention, §7, p. 15). LatticePackingsAndPerfectForms 5.4, 5.6 and 5.10 evaluate a real polynomial (`MvPolynomial (Fin n) ℝ` in its `Suggested.lean`, `harmonicTheta`) at lattice-basis coordinates and ask for `IsHarmonic A P`, the vanishing of the Gram Laplacian `∑ (A⁻¹)ᵢⱼ ∂ᵢ∂ⱼ`.

Recomputed at this head:

- For `L = √2 ℤ²` (`A = 2I₂`) and `P = Re (y₁ + i y₂)⁴`, 5.3's series begins `16q − 64q²`, the sibling's `Θ_{A,P}` begins `4q − 16q²`: they differ by `(√2)⁴ = 4`.
- For `A = [[2,1],[1,4]]`, `P = 2x₁² + 2x₁x₂ − 3x₂²` has Gram Laplacian `(4·4 − 2·2 − 2·6)/7 = 0` and ordinary Laplacian `−2`.
- 5.3's own genus-one uses take complex `P` (Ibukiyama's `(x, a)⁶`, the `E₈` control `(x, a)⁸`), outside the sibling's real carrier.

No stated result changes: weight, group, character and cuspidality are the same on both sides. The smallest repair is one clause in the sentence at lines 1136–1140, for example: "`θ_{L,P}^{(1)}` is the sibling's `Θ_{A, P∘B}` (Gram-harmonic by its 5.4), and for complex `P` the sum of the series of the real and imaginary parts of `P∘B`".

## N01 — The new contract entry for 5.10 (line 3603) says "5.3 below", but Layer 5 comes before the supplier contracts; "above" is meant.

## N02 — Untouched text: in `## Exact supplier contracts` of `README.md`, the 5.6 entry (line 3602) and the entries at lines 3488 ("Layer 5 below") and 3571 ("0.3 below") also point down at layers that come before the contracts.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 5.3, `g = 1` via 5.10 (lines 1136–1140) | `A = 2I₂` (`m = 2`), `P = Re z⁴`, `d = 4` | level 4 (`4A⁻¹ = 2I₂` even), `χ = (−4/·)`, weight `1 + 4 = 5`; sibling `4q − 16q²`; 5.3's `16q − 64q²` | statement true; same-`P` reading off by 4 (C01) |
| harmonicity in the two senses | `A = [[2,1],[1,4]]`, `P = 2x₁² + 2x₁x₂ − 3x₂²` | `det A = 7`, `A⁻¹ = (1/7)[[4,−1],[−1,2]]`; Gram Laplacian 0, ordinary −2 | notions differ (C01) |
| boundary `ℓ = 1` | even lattice of level 1 | `A⁻¹` even integral ⇒ `det A = 1`; `χ` trivial, `Γ₀(1) = SL₂(ℤ)`: 5.10 reduces to 5.6, as 5.10 itself says | Check's "5.10's at level `ℓ > 1`" consistent |
| `d = 0` excluded | `E₈`, `P = 1` | `E₄`, constant coefficient 1: modular, not cuspidal; 5.10 gives a cusp form only for `ν ≥ 1` | `d > 0` stated in every new sentence |
| odd `d` | any `A`, `P` of odd degree | `P(−x) = −P(x)`: series is 0; `χ_A(−1) = (−1)^k`, weight `k + ν`: consistent only if 0 | consistent with 5.10's route |
| 5.3 degree `g` at `g = 1` against 5.10 | `ρ = det^d`, `λ₁ = d` | weight `det^{m/2} ⊗ ρ` is `m/2 + d`; cusp for `λ₁ ≥ 1`, i.e. `d ≥ 1` = 5.10's `ν ≥ 1`; group `Γ₀^{(1)}(ℓ)`, `χ_L` | agree |
| contract entry for 5.10 (line 3603) | 5.10's bullets | `S_{k+ν}(Γ₀(N), χ_A)`, `n = 2k`, `χ_A(d) = ((−1)^k det A / d)` | matches with `k = m/2`, `N = ℓ`, `ν = d` |
| odd rank | `A₁` (`m = 1`) | 5.10 assumes `n = 2k`; new text says "even rank `m`" | restriction stated |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (*Needs:*, text, Check) | LatticePackingsAndPerfectForms 5.10 | yes, at this head (the pull request adds it) | yes: even `A` of rank `2k`, level `N`, `IsHarmonic A P`, `ν ≥ 1` gives `S_{k+ν}(Γ₀(N), χ_A)` | coordinates of `P` differ (C01) |
| 5.3 (*Needs:*, text, Check) | LatticePackingsAndPerfectForms 5.6 | yes, on main and at this head | yes: even unimodular, `d > 0`, cusp form of weight `k + d` on `SL₂(ℤ)` | names 5.10 as its general form |
| 5.3 (*Needs:*) | LevelOneAutomorphicFormsForClassicalGroups §6.7 | yes, on main | yes: harmonic theta map, even unimodular, scalar weight | item unchanged on a changed line |
| Layer 5 Dependencies; build guide; Scope; contracts | LatticePackingsAndPerfectForms 5.6, 5.10, Layer 5 | yes | yes, as above | — |

- **Previous review:** it had no finding. Its C01, N01 and N02 are not repaired (the folder is unchanged since the head it read) and are repeated above; none blocks.
- **Source locators (1):** van der Geer §7, p. 15 (`vdg` lines 671–691): the theta series sums `P` at `√B A`, the convention of 5.3. None of the fifteen seeded targets lies in the changed passages; the README flags no locator as unverified.
- **Library and sibling declarations opened:** `harmonicTheta` and `exists_cuspForm_harmonicTheta` in `TauCetiRoadmap/LatticePackingsAndPerfectForms/Suggested.lean` (real `MvPolynomial`, Gram coordinates); 5.10 names the pinned `cuspFormCharSpace` and `mem_cuspFormCharSpace_iff_nebentypus`.
- **Cross-roadmap citations resolved (3):** LatticePackingsAndPerfectForms 5.6 and 5.10 at this head, LevelOneAutomorphicFormsForClassicalGroups §6.7 on main.
- **Record:** merge base and head both have 12 layers; no heading removed, added or retitled; the 5.6 case keeps its statement in 5.3.
- **Automatic checks:** all passed; the note on `import Mathlib` is form and not raised. Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line. LatticePackingsAndPerfectForms is on main and earlier in the merge order.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0 with 74 `sorry` warnings and nothing else; the diff does not touch the file, so signatures were not compared again.
- **Pull request text and overlaps:** "SiegelModularForms §5.3 named §5.6 as its case of genus one; it now names §5.10 as well" agrees with the head. #5417 also changes this roadmap and merges cleanly; no id dropped. No change outside the pull request's own roadmap folders.

Downstream use: not run; this is a review of a change, and the diff touches no headline statement or `Suggested.lean` declaration.

Overlap check: read HalfIntegralWeightModularForms, HilbertModularForms, LevelOneAutomorphicFormsForClassicalGroups; the one object the change touches, the degree-one theta series with a harmonic coefficient at level `N`, is owned by LatticePackingsAndPerfectForms 5.10 and stated by none of the three; LevelOneAutomorphicFormsForClassicalGroups §6.7 owns the level-one degree-`g` harmonic theta map, which 5.3 compares with and does not restate.

Source independence: changed passages only: 4 passages (the 5.3 sentence, its Check, the contract entry, the scope bullet) compared with 1 source (`vdg` §7, p. 15), none shared; largest share `vdg`, as in the previous round's count (about 53 mentions); contents not compared, no layer added, removed or reordered.

Research link: Layers 9–10 state the Ikeda lift (Ikeda 2001), the Miyawaki lifts (Ikeda 2006; Hayashida 2013) and the paramodular conjecture (Brumer–Kramer), with the Poor–Yuen weight-two results; the changed 5.3 supports Ibukiyama's `S_{8,6}(Γ₂)` form (van der Geer §25). Rests on the README overview and References.

## Not verifiable

- none: the changed passages cite no source; the comparison they state is with a roadmap section read at this head.

## Source issues

- none

## For the human reviewers

- none
