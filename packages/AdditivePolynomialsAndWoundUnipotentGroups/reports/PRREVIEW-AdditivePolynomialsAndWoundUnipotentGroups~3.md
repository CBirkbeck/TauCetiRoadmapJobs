# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `eb02585`. Accepted with no finding. The example that moves from 4.1 to 5.1 is true and its text is unchanged. The 4.1 ↔ 5.1 cycle of stated needs is gone and no new cycle appears in this roadmap. The supplier citations of both sections resolve on main. There are three small corrections and one format note, and none of them blocks. One correction and the format note are about the moved example: it now stands among 5.1's statements, but the Tits' lemma (3.6) it rests on is listed for the Checks only, and it cites its own section. The other two corrections are about untouched text: a deprecated Mathlib name in `Suggested.lean`, and six supplier gaps inherited from main. Nothing is left for a human to decide.

## C01 — The moved example now stands among the statements of 5.1, but 5.1's needs list the Tits' lemma it rests on (3.6) for the Checks only

Someone who orders the work by the *Needs:* lines can start 5.1 before 3.6 and then find a statement whose proof needs it. The bullet at line 883 asks for a proof that Rosenlicht's group does not have (S). That rests on the group having (W), and the Check on Rosenlicht's group in the same section (line 891) derives (W) from Tits' lemma (3.6). Yet 5.1's *Needs:* (lines 886–888) name 3.6 only "for the Checks only". The repository's reader of needs drops entries marked that way. It reads 5.1 as needing only 4.1, 4.3, ReductiveGroups Layer 3 and the AnabelianGeometryAndNonabelianChabauty section.

Either of two changes would fix this:
- Put the bullet under 5.1's **Checks.**, after the Check on Rosenlicht's group. This also fits the description, which calls it an example.
- List 3.6 among the needs of the statements: `*Needs:* 3.6, 4.1, 4.3; …; for the Checks only, 5.2.`

3.6 needs only 1.1, 1.3 and 3.1, so neither change creates a cycle.

## C02 — Untouched text: `Suggested.lean` line 83 (`IsAdditivePolynomial`) and the *Needs:* of 1.1 (README line 169) use `MvPolynomial.bind₁`, which the pinned Mathlib deprecates

Because of this, the file no longer elaborates with `sorry` as its only warning. The build still succeeds, and the warning comes from main's later Mathlib pin, not from this pull request. Elaborating `Suggested.lean` gives eleven `declaration uses sorry` warnings and also a deprecation warning at 83:2 that points to `MvPolynomial.aeval`. At the pin, `bind₁ f` is defined as `aeval f` (`Mathlib/Algebra/MvPolynomial/Monad.lean`, deprecated since 2026-09-02), so swapping the name changes nothing in the definition. I tested this: a copy with `MvPolynomial.aeval` in place of `MvPolynomial.bind₁` elaborates with the eleven `sorry` warnings and nothing else. A separate pull request could make the same replacement in the README's *Needs:* line for 1.1.

## C03 — Untouched text: six supplier gaps inherited from main remain in the *Needs:* lines and under `## Exact supplier contracts`

They are:
- `gap:generated-subgroup`, `gap:maximal-tori-arbitrary-field` and `gap:radicals-separable`, for ReductiveGroups Layers 3, 7 and 9D;
- `gap:separable-points-dense`, for SchemeAndStackFoundations §0.11;
- `gap:maximal-smooth-subgroup`, for GroupSchemesOverABase §4.5;
- `gap:completion-separable`, for GlobalFields §2.1.

They appear as "What … must provide" contracts at lines 1721–1780 and in the *Needs:* lines of Layers 3–9. A keyword search of those four suppliers' READMEs on main finds none of these statements. In a separate pull request: state each one in its supplier as a new section at the end of the layer named above, and cite it. Or state it in this roadmap, if it is special to this roadmap.

## N01 — The moved bullet now cites its own section

At line 883, "Rosenlicht's group (5.1)" now sits inside 5.1 itself. Something like "(the first Check below)" would say where the group is defined.

## Verified sound

The previous review had no finding. Its one small correction, that 8.3 should not say "as in the source" for characteristic 0, is repaired on main and at this head. Lines 1436–1438 now say that Con15 assumes `p > 0` and cite Con15, Example 5.5 for characteristic `0`, and the docstring at `Suggested.lean` line 311 does too.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Moved example (5.1, line 883): `U = {yᵖ = x − axᵖ}` smooth connected in `𝔾_a²` | `k = 𝔽_p(t)`, `a = t`; base change to `k(t^(1/p))` | `∂_x(yᵖ − x + txᵖ) = −1 ≠ 0`, smooth; `(y + t^(1/p)x)ᵖ = x`, so `U ≅ 𝔸¹` geometrically, connected | holds | none |
| Moved example: `U` lacks (S) | map `𝔸¹ → U`, `deg x = d > 0`, leading coefficients `c`, `b` | degree-`pd` terms give `bᵖ + acᵖ = 0`, so `a ∈ kᵖ`, absurd: (W); nontrivial with (W), so no (S) | holds (Con15, Ex. 1.4) | C01 |
| Moved example: ambient `𝔾_a²` has (S); perfect `k` | series `𝔾_a² ⊃ 𝔾_a × 0 ⊃ 0`; perfect `k` | quotients `𝔾_a`, `𝔾_a`; perfect `k` has no `a ∉ kᵖ`, as 4.3 (perfect fields give (S)) requires | holds | none |
| 4.1 *Needs:* without 5.1 | 4 bullets and 2 Checks of 4.1 | none uses (W) or Rosenlicht's group; reader at `eb02585`: cycle 4.1 → 5.1 → 4.1; at head: no component | holds | none |
| 5.1 *Needs:* (unchanged line) | the moved bullet | it uses (W) of `U`, from 3.6 via a Check; reader's edges of 5.1: 4.1, 4.3, ReductiveGroups L3, Anabelian (a); not 3.6 | slip | C01 |
| 4.3, "fourth bullet of 4.1" | 4.1 at `eb02585` and head | fourth bullet is the map to `𝔾_a` both times (moved bullet was fifth); `U → U^(pⁿ) → 𝔾_a` nonzero | unaffected | none |
| 3.7 Check: `U` not a direct factor (cites 5.1) | `U ⊂ 𝔾_a²` | direct factor ⇒ vector group ⇒ `U ≅ 𝔾_a`, contradicting (W) of 5.1 | consistent | none |
| 1.1 `IsAdditivePolynomial` (C02) | `xᵖ` over `𝔽_p`; `x²` over `ℤ/4`; `aeval` for `bind₁` | `(x+y)ᵖ = xᵖ + yᵖ`: additive; cross term `2xy ≠ 0`: not; `bind₁ f := aeval f`, copy elaborates, 11 `sorry` only | holds | C02 |
| 1.1 `isAdditivePolynomial_iff_isPPolynomial` | `x⁶` over `𝔽_3` | `(x+y)⁶ = x⁶ + 2x³y³ + y⁶`, not additive; `6` not a power of `3`: both sides false | holds | none |
| 1.3 `vectorGroupHom_mul` | `F·a` | `x ↦ (ax)ᵖ = aᵖxᵖ = ev(aᵖF)(x)`, matching `F·a = aᵖ·F` | holds | none |
| 5.5 `exists_baseChange_iso_additiveGroup_iff` | `τ = 1 − aF`; `τ = F` | Rosenlicht's group, split over `k(a^(1/p))`; `(y − x)ᵖ = 0`, nonreduced, excluded by constant coefficient `0` | holds | none |
| 6.2, 6.4 (wound criterion, split part) | `𝔾_a`; `U` | `𝔾_a ⊆ 𝔾_a`: not wound; a `𝔾_a ⊆ U` would equal `U` (dim 1, connected), but `U ≇ 𝔾_a`: wound, split part `1` | holds | none |
| 6.5 `isWound_iff_bijective_localizationAway` | `p = 2`, `h = t² − a` | `x − ax² = t²/(t² − a)² = y²`; `h′ = 2t = 0`, `h` inseparable, so wound `U` with extra points is allowed | holds | none |
| 7.3 `action_hom_eq_snd_of_isWound` | `(x, y) ↦ (tᵖx, ty)` on `𝔾_a²` | preserves `U` iff `t^(p²) = tᵖ`: finitely many `t`, no nontrivial `𝔾_m`-action on `U` | holds | none |
| 8.3 `exists_isSplitSolvable_isWoundSolvable` | `𝔾_m`; norm-one torus over `ℝ`; char 0, `T ⋉ U` | `G_split = 𝔾_m`; `G_split = 1`, (W′); `T_split ⋉ U` normal, quotient `T/T_split` anisotropic | holds | none |
| 9.1 `compactSpace_points_iff_isWound` | `𝔾_a`; `U` with `a = t` over `𝔽_q((t))` | `𝔾_a(K) = K` noncompact, not wound; `v(x) ≤ −2` forces `v(yᵖ + txᵖ) ≤ 1 + p·v(x) < v(x)`: bounded, compact (`p = 2`: `(1/t, 0) ∈ U(K)`) | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ReductiveGroups Layer 3 | yes, on main ("subgroups, quotients, components") | yes: images, kernels and quotients of homomorphisms | images of a composition series |
| 4.1 | ReductiveGroups Layer 5 | yes, on main ("solvable and unipotent groups; the unipotent radical") | yes: central normal series with quotients in `𝔾_a`, embedding in `Uₙ` | fourth bullet |
| 4.1 | Tau Ceti `TauCeti.UpperUnitriangular.groupScheme` | yes, `TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/Scheme.lean` | yes: the group scheme `Uₙ` | pinned declaration |
| 5.1 | ReductiveGroups Layer 3 | yes, on main | yes: kernels and quotients for the exact-sequence bullet | line unchanged |
| 5.1 | AnabelianGeometryAndNonabelianChabauty Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a) | yes, on main | yes: every unipotent group in characteristic 0 is split | line unchanged |

- Source locators checked against the text: 4 in Con15. These are Example 1.4 with the sentence before it (which states the moved example), Example 2.4, Lemma 1.9 and Remark 2.3, all in 4.1 and 5.1. The change adds and alters no locator. None of the seeded sample falls in changed or affected text.
- Library declarations opened at the pins: `MvPolynomial.bind₁` and `MvPolynomial.aeval_eq_bind₁` (`Mathlib/Algebra/MvPolynomial/Monad.lean`, deprecated since 2026-09-02); `TauCeti.UpperUnitriangular.groupScheme` (`TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/Scheme.lean`).
- Cross-roadmap citations resolved on main: 5 (table above). No roadmap on main cites 4.1 or 5.1 of this roadmap: PolynomialsOverFiniteFields cites 1.2 and 2.3 only. The other open pull request that changes this folder leaves its README as it is on main.
- The repository's reader of needs (`.github/scripts/gen_umbrella.py`), rooted at this roadmap: at `eb02585` it finds one strongly connected component {4.1, 4.3, 5.1}, with cycle 4.1 → 5.1 → 4.1. At this head it finds none.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`. Nothing changes outside the nine roadmap folders the pull request names.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0, with 11 `declaration uses sorry` warnings and the deprecation warning of C02. The pull request does not touch the file, so the 20 elaborated types are unchanged. No probe for padding was rerun.
- Record: the README at `eb02585` and at the head have the same 9 layers and every heading. No item is removed or retitled. One bullet moves, text unchanged, from 4.1 to 5.1. Tau Ceti has no declaration for it, and the README has no section tags.
- Downstream use: the moved example (5.1), 4 clauses: smooth connected subgroup → Rosenlicht's group, 5.1 Checks; ambient group with (S) → `𝔾_a²`, 4.1 first bullet; (S) and (W) force triviality → 5.1, fifth bullet; `U` has (W) → 3.6 through the 5.1 Check (C01).

Overlap check: read ReductiveGroups, GroupSchemesOverABase and ReductiveGroupsPartIII (scope sections on main). A search of main and the open heads for wound groups and Rosenlicht's group finds only this roadmap and its consumer HeightsRationalPointsAndObstructions. Nothing is shared.

Source independence: changed passages only. 1 passage (the moved example) compared with 1 source (Con15, Example 1.4 and the sentence before it): at most two consecutive words shared ("smooth connected"). Largest share: Con15, 74 of about 201 locators. Arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 6 and 9 are Tits' structure theory and Oesterlé's compactness criterion (Oesterlé 1984), which Conrad's finiteness theorems over function fields use (Conrad 2012). Layer 8 is Conrad's 2015 structure theorem for solvable groups. Rosengarten's permawound groups (2023) build on Layer 3. This rests on the README's sources; here I read Con15.

## Not verifiable

- Ros57, p. 46 (attribution in the Check on Rosenlicht's group, in affected but unchanged text): settled as uncertified and not opened. Con15, Example 1.4 gives the same facts.

Automatic checks set aside as false positives: the check that the roadmap's Lean file builds with `sorry` as its only warning reads the file as not building, but it builds. Elaborating `Suggested.lean` at this head exits 0 with no error, and the repository's `lakefile.toml` builds the roadmap library without warnings as errors. The one warning besides the eleven `sorry` warnings is the deprecation of `MvPolynomial.bind₁` at `Suggested.lean` line 83. This pull request changes neither that file nor the Mathlib pin, so the same warning stands on `main`. It is kept as the small correction C02 (untouched text), not as a build failure.

## Source issues

- none

## For the human reviewers

- none
