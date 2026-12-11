# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at ca148cb)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `eb02585`. Accepted with no finding: the one bullet that moves from 4.1 to 5.1 is true, its text is unchanged, the source supports it, and with 5.1 gone from 4.1's needs the sections 4.1, 4.3 and 5.1 can be ordered; both sections' supplier citations resolve on main. There are three small corrections and one format note, none blocking: the moved bullet now stands among 5.1's statements while the Tits lemma it rests on is listed for the Checks only; the other two corrections concern untouched text (a deprecated Mathlib name, six inherited supplier gaps). Nothing is left for a human to decide.

## C01 — The moved example is now one of 5.1's statements, but 5.1's needs list the section it rests on (3.6) for the Checks only

An implementer who orders work by the *Needs:* lines may start 5.1 before 3.6 and then meet a bullet under "Prove the following" whose proof uses it. The bullet at line 883 says Rosenlicht's group does not have (S); in this README that comes from the group having (W) together with the bullet above it, and (W) is derived in the first Check of 5.1 (line 891) from Tits' lemma (3.6). The *Needs:* of 5.1 (lines 886–888) name 3.6 "for the Checks only". On main the bullet's own need was marked ("for the example of the last bullet only, 5.1"); the move dropped that marking without replacing it.

Either would do: put the bullet under 5.1's **Checks.**, after the Check on Rosenlicht's group (the description itself calls it an example); or list 3.6 among the needs of the statements (`*Needs:* 3.6, 4.1, 4.3; …; for the Checks only, 5.2.`). Section 3.6 needs only 1.1, 1.3 and 3.1, so neither creates a cycle.

## C02 — Untouched text: `Suggested.lean` line 83 (`IsAdditivePolynomial`) and the *Needs:* of 1.1 (README line 169) use `MvPolynomial.bind₁`, which the pinned Mathlib deprecates

The file therefore elaborates with one warning besides `sorry`: at 83:2, a deprecation pointing to `MvPolynomial.aeval`. At the pin `bind₁ f` is by definition `aeval f` (`Mathlib/Algebra/MvPolynomial/Monad.lean`, `aeval_eq_bind₁ … := rfl`, deprecated since 2026-09-02), so replacing the name changes no statement. This pull request touches neither the file nor the pin; a separate pull request can make the replacement in both places.

## C03 — Untouched text: six supplier gaps inherited from main remain in the *Needs:* lines and under `## Exact supplier contracts`

They are `gap:generated-subgroup`, `gap:maximal-tori-arbitrary-field` and `gap:radicals-separable` (ReductiveGroups Layers 3, 7 and 9D), `gap:separable-points-dense` (SchemeAndStackFoundations §0.11), `gap:maximal-smooth-subgroup` (GroupSchemesOverABase §4.5) and `gap:completion-separable` (GlobalFields §2.1); the README names a gap 34 times. In a separate pull request: state each in its supplier as a new section at the end of the layer named, and cite it; or state it in this roadmap if it is special to it.

## N01 — The moved bullet cites its own section

At line 883, "Rosenlicht's group (5.1)" now stands inside 5.1. "(the first Check below)" would say where the group is defined.

## Verified sound

The previous review (same head) had no finding. Its remarks stand unrepaired because the head has not changed: its three small corrections and one format note are C01–C03 and N01 above, each rechecked here.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Moved bullet (5.1, line 883): `U = {yᵖ = x − axᵖ}` is a smooth connected subgroup of `𝔾_a²` | `a ∉ kᵖ`; base change to `k(a^(1/p))` | `∂_x(yᵖ − x + axᵖ) = −1`: smooth; `(y + a^(1/p)x)ᵖ = x`, so `U ≅ 𝔸¹` geometrically: connected, dimension 1 | holds | none |
| Moved bullet: `U` does not have (S) | `x(t), y(t) ∈ k[t]`, `deg x = d ≥ 1`, leading coefficients `c`, `b` | degree `pd`: `bᵖ = −acᵖ`, so `a = (−b/c)ᵖ ∈ kᵖ` (also `p = 2`): absurd; `d = 0` gives `y` constant. No `U ≅ 𝔾_a` | holds (Con15, Example 1.4) | C01 |
| Moved bullet: ambient `𝔾_a²` has (S); perfect `k` | series `𝔾_a² ⊃ 𝔾_a × 0 ⊃ 0`; `k` perfect | quotients `𝔾_a`, `𝔾_a`; perfect `k` has no `a ∉ kᵖ`, so no clash with 4.3 | holds | none |
| Moved bullet against the Checks of 5.1 | conic Check, `p = 2` | `t ↦ (1/(t²−a), t/(t²−a))` is defined off `t² = a`, not on `𝔸¹`: no contradiction with (W) | consistent | none |
| 4.1 *Needs:* without 5.1 | the four bullets and two Checks left in 4.1 | none mentions (W) or Rosenlicht's group; they use 3.4, Layers 3 and 5, `U_n` | holds | none |
| Order of 4.1, 4.3, 5.1 | needs at base and head | base: 4.1 → 5.1 → 4.1. Head: 4.1 → 3.4; 4.3 → 3.4, 4.1; 5.1 → 4.1, 4.3; no Layer 3 section needs Layer 4 or 5 outside Checks | acyclic | none |
| 5.1 *Needs:* (unchanged) against the moved bullet | proof of "not (S)" as the README gives it | uses (W) of `U`, from 3.6 through the first Check; 3.6 listed "for the Checks only" | slip | C01 |
| 4.3, "the fourth bullet of 4.1" (line 811) | 4.1 at base and head | fourth bullet is the nonzero map to `𝔾_a` at both; the moved bullet was fifth | unaffected | none |
| 1.1 `IsAdditivePolynomial` (C02) | `xᵖ` over `𝔽_p`; `x²` over `ℤ/4` | `(x+y)ᵖ = xᵖ + yᵖ`: additive; cross term `2xy ≠ 0`: not additive; `bind₁ f` is `aeval f` by `rfl` | holds | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | ReductiveGroups Layer 3 | yes, on main ("subgroups, quotients, components") | yes: images and quotients of homomorphisms | second bullet's route |
| 4.1 | ReductiveGroups Layer 5 | yes, on main ("solvable and unipotent groups; the unipotent radical") | yes: central normal series with quotients subgroups of `𝔾_a` | fourth bullet |
| 4.1 | Tau Ceti `TauCeti.UpperUnitriangular.groupScheme` | yes, `TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/Scheme.lean` | yes: the group scheme `U_n` | pinned declaration |
| 5.1 | ReductiveGroups Layer 3 | yes, on main | yes: kernels and quotients for the exact-sequence bullet | line unchanged |
| 5.1 | AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a) | yes, on main | yes: in characteristic zero every unipotent group is split | line unchanged |

- Source locators checked against the text: 4, all in Con15 (Example 1.4 with the sentence before it, Con15 lines 136–147; Lemma 1.9, line 185; Remark 2.3, line 414; Example 2.4, line 427). The change adds or alters no locator; none of the seeded sample's targets lies in changed or affected text.
- Library declarations opened at the pins: `MvPolynomial.bind₁`, `MvPolynomial.aeval_eq_bind₁` (`Mathlib/Algebra/MvPolynomial/Monad.lean`); `TauCeti.UpperUnitriangular.groupScheme` (`TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/Scheme.lean`).
- Cross-roadmap citations resolved on main: 5 (table above). The only roadmap on main that cites this one, PolynomialsOverFiniteFields, cites 1.1, 1.2 and 2.3, not 4.1 or 5.1.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nine files, all in the nine roadmap folders it names; nothing else.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` exits 0, no error, 11 `declaration uses sorry` warnings and the deprecation warning of C02. The file is unchanged by the pull request, so the elaborated types were not compared again and the one-tactic probe was not rerun.
- Record: base and head have the same 9 layers and the same headings; no item is removed; one bullet moves with its text unchanged; no section tag is involved.
- The pull request's text: its sentence on this roadmap ("moves from 4.1 to 5.1; 4.1's *Needs:* no longer names 5.1") and "no statement, hypothesis, source locator or Check changes" agree with the diff of this folder.
- Downstream use: the moved example (5.1), 4 clauses: smooth connected subgroup → Rosenlicht's group, first Check of 5.1; ambient group with (S) → `𝔾_a²`, 4.1 first bullet; (S) and (W) force triviality → 5.1, fifth bullet; `U` has (W) → 3.6 through the first Check of 5.1 (C01).

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII (as listed closest; the change adds no object, and property (S), property (W) and Rosenlicht's group stay owned here); nothing shared. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (the moved bullet) compared with 1 source (Con15, Example 1.4 and the sentence before it), at most two consecutive words shared ("smooth connected"); the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 was read here.

## Not verifiable

- Ros57, p. 46 (attribution in the Check on Rosenlicht's group, affected but unchanged text): settled as uncertified, not opened; Con15, Examples 1.4 and 2.4 give the same facts.

Automatic checks set aside as false positives: the check that the Lean file builds with `sorry` as its only warning flagged a deprecation warning for `MvPolynomial.bind₁`; the file elaborates without error, and the warning stands on `main` too, since the pull request changes neither the file nor the Mathlib pin. It is kept as C02 (untouched text), not as a build failure.

## Source issues

- none

## For the human reviewers

- none
