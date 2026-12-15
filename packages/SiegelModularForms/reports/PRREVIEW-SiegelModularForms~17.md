# Review of SiegelModularForms (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `c50442c`. The change cites the new LatticePackingsAndPerfectForms 5.10 as the genus-one case of 5.3 at every level, beside 5.6. The citation is in the build guide, 5.3 and its Check, Layer 5's Dependencies, the scope and the supplier contracts. 5.10 exists at this head and states what 5.3 uses: an even lattice of even rank and level `ℓ`, a harmonic coefficient of degree `d > 0`, and a cusp form of weight `m/2 + d` on `Γ₀(ℓ)` with character `χ_L`. Weight, group, character and the `d > 0` cuspidality all agree with 5.3's degree-`g` statement at `g = 1`. Accepted: no finding, one small correction (the genus-one identification reads `P` in two different coordinate systems) and two format notes; nothing is left for a human to decide.

## C01 — The genus-one identification equates `θ_{L,P}^{(1)}` with the sibling's `Θ_{L,P}` for the same `P`, but the two roadmaps evaluate `P` in different coordinates and over different coefficients

An implementer who writes the comparison of 5.3 with 5.6 and 5.10 literally gets a false equation, and a "harmonic" `P` in one sense need not be harmonic in the other. 5.3 evaluates a complex `P` at orthonormal coordinates, `P(Bv)` with `BᵀB = Gram`, which is van der Geer's convention (§7, p. 15). LatticePackingsAndPerfectForms 5.8–5.10 evaluate a real polynomial (`MvPolynomial (Fin n) ℝ` in its `Suggested.lean`) at lattice-basis coordinates and ask for `IsHarmonic A P`, the Gram Laplacian `∑ (A⁻¹)ᵢⱼ ∂ᵢ∂ⱼ`.

Computed examples:

- For `L = √2 ℤ²` (`A = 2I₂`) and `P = Re (y₁ + i y₂)⁴`, 5.3's series is `16q − 64q² + 256q⁴ − 224q⁵ + …`, while the sibling's `Θ_{A,P}` is `4q − 16q² + 64q⁴ − 56q⁵ + …`. They differ by `(√2)⁴ = 4`.
- For `A = [[2,1],[1,4]]`, `P = 2x₁² + 2x₁x₂ − 3x₂²` is Gram-harmonic but has ordinary Laplacian `−2`.
- 5.3's own `g = 1` uses take complex `P`: Ibukiyama's `(x, a)⁶` and the `E₈` control `(x, a)⁸`. These lie outside the sibling's real carrier.

No stated result changes, since weight, group, character and cuspidality are the same on both sides. The smallest repair is one clause in the sentence at lines 1136–1141, for example: "`θ_{L,P}^{(1)}` is the sibling's `Θ_{A, P∘B}` (Gram-harmonic by its 5.4), and for complex `P` the sum of the series of the real and imaginary parts of `P∘B`".

## N01 — The new contract entry for 5.10 (line 3603) says "5.3 below", but Layer 5 comes before the supplier contracts; "above" is meant.

## N02 — Untouched text: in `## Exact supplier contracts`, the 5.6 entry (line 3602) and the entries at lines 3488 ("Layer 5 below") and 3571 ("0.3 below") also point down at layers that come before the contracts.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 5.3, `g = 1` via 5.10 (lines 1136–1141) | `A = 2I₂` (`√2ℤ²`, `m = 2`, `ℓ = 4`), `P = Re z⁴`, `d = 4` | weight `1 + 4 = 5`, `Γ₀(4)`, `χ = (−4/·)`; sibling `4q − 16q² + 64q⁴ − 56q⁵ − 256q⁸ + 324q⁹`; 5.3's series is 4 times that | true; same-`P` reading off by `4` (C01) |
| 5.3 via 5.10: character and harmonicity | `A = [[2,1],[1,4]]` (`O` of `ℚ(√−7)`), `P = 2x₁² + 2x₁x₂ − 3x₂²` | `det 7`, `ℓ = 7`, `(−7/5) = −1`; Gram Laplacian `0`, ordinary `−2`; `Θ = 4(q − 3q² + 5q⁴ − 7q⁷ − 3q⁸ + 9q⁹ − 6q¹¹)` | true; two harmonicity notions differ (C01) |
| boundary `ℓ = 1` | even lattice of level 1 | `Q` integral on `L^∨` ⇒ `L^∨` integral ⇒ `L = L^∨`; `χ` trivial, `Γ₀(1) = SL₂(ℤ)`: 5.10 is 5.6 | matches the Check's "5.10's at level `ℓ > 1`" |
| `d = 0` excluded | `E₈`, `P = 1` | constant coefficient `1`: in `M₄`, not `S₄`; 5.10 gives only `M` at `ν = 0` | the restriction to `d > 0` is needed and stated |
| parity and odd degree | `A₂` (`ℓ = 3`, `(−3/·)`): `P = x₁`; `Re z², Re z³, Re z⁶` (`z = a + bζ₆`) | `x₁`, `Re z²`, `Re z³`: all coefficients through `q⁷` are `0`; `Re z⁶`: `6q − 162q³ + 384q⁴ − 1716q⁷`, weight 7, `χ(−1) = −1 = (−1)⁷` | consistent |
| odd rank | `A₁ = √2ℤ` (`m = 1`, level 4) | 5.10 assumes `n = 2k`; the new text says "even rank `m`"; 5.2's `χ_L` is defined only for even `m` | restriction correct |
| 5.3 degree `g` at `g = 1` against 5.10 | `ρ = det^d`, `λ₁ = d` | weight `det^{m/2} ⊗ ρ` gives `m/2 + d`; cusp iff `λ₁ ≥ 1` iff `d ≥ 1`, 5.10's `ν ≥ 1`; `χ_L(det D) = χ_L(d)` | agree |
| contract entry 5.10 (line 3603) | LatticePackingsAndPerfectForms 5.10 bullets | `S_{k+ν}(Γ₀(N), χ_A)`, `n = 2k`, level per ThetaSeries 2E, `χ_A = ((−1)^k det A / ·)` | matches with `k = m/2`, `N = ℓ`, `ν = d` |
| "harmonic" is needed | `A = 2I₂`, `P = A[x]` (Gram Laplacian `4`) | coefficients `8, 16, 0, 32, 80 = 2m·r(2m)`: quasimodular derivative, extra term survives | hypothesis kept in the new text |
| Check, lines 1186–1188 | `A₂` (3), `2I₂` (4), `D₈` (2) | each is even of level `> 1`: covered by 5.10, not 5.6 | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 (*Needs:*, text, Check) | LatticePackingsAndPerfectForms 5.10 | yes, at this head (its README line 1522) | yes: even `A` of rank `2k`, level `N`, `χ_A`, `IsHarmonic A P`, `ν ≥ 1` gives `S_{k+ν}(Γ₀(N), χ_A)` | coordinates of `P` differ (C01) |
| 5.3 (*Needs:*, text, Check) | LatticePackingsAndPerfectForms 5.6 | yes, on main and at this head | yes: even unimodular, `d > 0`, cusp form of weight `k + d` on `SL₂(ℤ)` | now names 5.10 as its general form |
| 5.3 (*Needs:*) | LevelOneAutomorphicFormsForClassicalGroups §6.7 | yes, on main | yes: harmonic theta map, `ν ≥ 1` gives `S_{n/2+ν}(Γ_g)`, even unimodular | item unchanged on a changed line |
| Layer 5 Dependencies; build guide; Scope; contracts | LatticePackingsAndPerfectForms 5.6, 5.10, Layer 5 | yes | yes, as above | — |

- **Source locators (1):** van der Geer §7, p. 15 (`vdg` lines 671–691): `θ_{B,P}` sums `P(√B A)`, the convention of 5.3. Of the seeded sample, none of the fifteen targets lies in the changed passages, so none was re-read. The README flags no locator as unverified.
- **Library declarations opened (4 files):** Tau Ceti `NumberTheory/ModularForms/DiamondOperators.lean` (`cuspFormCharSpace`, `mem_cuspFormCharSpace_iff_nebentypus`) and `Algebra/Module/ZLattice/CosetGaussSum.lean` (`cosetGaussSum`, `cosetGaussSum_eq_zero`, `cosetGaussSum_eq_of_mem`), as 5.10 cites them. `NumberTheory/LFunctions/Theta/Harmonic.lean` is a number-field Hecke theta, not a lattice cusp form, so there is no duplication. In LatticePackingsAndPerfectForms `Suggested.lean`, `harmonicTheta` takes a real `MvPolynomial` in Gram coordinates.
- **Cross-roadmap citations resolved (4):** LatticePackingsAndPerfectForms 5.6 and 5.10 at this head (5.6 is unchanged except for its pointer to 5.10), LevelOneAutomorphicFormsForClassicalGroups §6.7 on main, and the ThetaSeries level and character conventions (2E, 6F) that both roadmaps read.
- **Record:** the merge base and this head both have 12 layers. No heading is removed, added or retitled. The rewritten 5.3 sentence and Check keep the 5.6 case with its statement.
- **Automatic checks:** every check passed; the one note, on `import Mathlib`, is form and is not raised. Dependency check: `depcheck: 27 roadmaps, 128 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits `0`, with 74 `declaration uses 'sorry'` warnings and nothing else. The diff does not touch the file. Six declarations have elaborated types without a section instance. Five are definitions (`extendZero`, `fourierCoeff`, `phi`, `gram`, `siegelTheta`) that need none of those instances; the sixth is `heckeRing_mul_comm`, which the previous round checked.
- **Overlaps:** #5417 also changes this roadmap; its README is identical to main's and the two merge cleanly. No id is dropped, and no id is defined only by an open revision.
- **Pull request text:** "SiegelModularForms §5.3 named §5.6 as its case of genus one; it now names §5.10 as well" and "only two existing sections gain one … SiegelModularForms §5.3" agree with the head. The Bookkeeping paragraph covers the build guide, Dependencies, Scope and contract lines. The previous review (of the pull request that added this roadmap) left no open finding. Its D01–D02, about unrelated titles given to three uncertified keys, no longer apply: the source manifest now gives `mizumoto1991`, `arakawa1983` and `satoh1986` their own titles.

Downstream use: not run; this is a review of a change, and the diff touches no headline statement or `Suggested.lean` declaration.

Overlap check: read HalfIntegralWeightModularForms, HilbertModularForms and LevelOneAutomorphicFormsForClassicalGroups (scope and ownership), with ThetaSeries, LFunctions and SpecialFunctionsTheta for the same object. The one object the change touches is the degree-one theta series with a harmonic coefficient at level `N`; its owner is LatticePackingsAndPerfectForms 5.10, which none of these states. LevelOneAutomorphicFormsForClassicalGroups §6.7 owns the level-one degree-`g` harmonic theta map, which 5.3 compares with and does not restate.

Source independence: changed passages only: 4 passages (the 5.3 sentence, its Check, the contract entry, the scope bullet) compared with 1 source (`vdg` §7, p. 15), none shared (longest common run 2 words, "theta series"). Largest share: van der Geer (about 53 of the README's source mentions, by a rough count). Contents not compared again: no layer was added, removed or reordered.

Research link: Layers 9–10 state the Ikeda lift (Ikeda 2001, Ann. of Math.), the Miyawaki lifts (Ikeda 2006; Hayashida 2013) and the paramodular conjecture (Brumer–Kramer 2014), with the modularity cases of Brumer–Pacetti–Poor–Tornaría–Voight–Yuen. The changed 5.3 supports Ibukiyama's `S_{8,6}(Γ₂)` form (van der Geer §25). Source: the README overview and References.

## Not verifiable

- none: the changed passages cite no source. The comparison they state is with a roadmap section, read at this head.

## Source issues

- none

## For the human reviewers

- none
