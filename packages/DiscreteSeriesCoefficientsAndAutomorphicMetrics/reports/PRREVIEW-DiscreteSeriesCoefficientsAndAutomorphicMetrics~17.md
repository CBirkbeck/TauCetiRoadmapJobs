# Review of DiscreteSeriesCoefficientsAndAutomorphicMetrics (pull request #6707 at cbd2df3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `d76762b`, with no finding. The routes of 10.1 and 10.2 now give Mumford's Main Theorem 3.1 and Proportionality Theorem 3.2 the scope he states them in (a semisimple adjoint group and representations of its maximal compact subgroup), and the *Needs:* line of 10.1 lists AutomorphicBundles §0.5; both read correctly against Mumford (1977) and against the supplier, and the pull request's title and description agree with this head. One small correction and one format note, both in untouched text and carried from the previous review, do not block; nothing is left for the human reviewers.

## C01 — Untouched text: in the route of 9.1 (discrete), line 320, Müller's Corollary 8.8 is cited for a group over a number field on `L²_disc([G]¹)`, but Müller states it for a group over `ℚ` modulo `Z(ℝ)⁰`

A reader takes the `K_∞`-finite case to be Müller's corollary as he states it. His §8 takes `G` over `ℚ` and the quotient `Z(ℝ)⁰G(ℚ)\G(𝔸)` (muller-1989 lines 2066–2071, 2102–2117, printed p. 84), and `Z(ℝ)⁰ ≠ A_G(ℝ)⁰` for `Res_{F/ℚ}GL_n` with `[F:ℚ] > 1` (`ℝ_{>0}^{[F:ℚ]}` against `ℝ_{>0}`). The stated result is unaffected, since Müller (1998) covers general `f`. Adding "for a group over `ℚ`, modulo `Z(ℝ)⁰`" after the citation would make it exact; it can go in a separate pull request.

## N01 — 10.1 and headline (4) take the parabolic subgroup at "a point of `X̌`" and `K_∞¹` at "a point of `X`"

Restricting `J` to `K_∞¹` makes sense only when the first point is the image of the second under the Borel embedding; "the parabolic subgroup stabilising the image of that point in `X̌`" would say so.

## Previous findings

The previous review, of `d76762b`, had no finding (no R01). Its small corrections and format note, at this head:

- C01 (scope of Mumford's theorems in the routes of 10.1, 10.2 and in the description) — repaired: "Main Theorem 3.1, p. 256, for a semisimple adjoint group and representations of its maximal compact subgroup … the computation below runs his argument for `G(ℝ)¹`, `K_∞¹`"; "For one bundle and a semisimple adjoint group this is Mumford 1977".
- C02 (*Needs:* of 10.1 lacked AutomorphicBundles §0.5) — repaired: "*Needs:* AutomorphicBundles §§0.5, 5.1–5.3, 6.1".
- C03 (Müller's Corollary 8.8, untouched text) — not repaired: C01 above.
- N01 (the two base points) — not repaired: N01 above.

The repairs introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.1 route: scope given to Mumford's Main Theorem 3.1 | mumford-1977 lines 579, 672–682; `X(N)`, bundle `ω` | Mumford: `D = K\G`, `G` semisimple adjoint, `ρ` of compact `K`. `PSL₂(ℝ)`: `K = SO(2)/{±1}`, characters `e^{2ikθ}`; `ω` is `e^{iθ}`, `−1 ↦ −1`: outside, as the route now says | route true | none |
| 10.1 route: "arithmetic subgroups `Γ ⊂ G(ℝ)¹`" | `Γ ⊂ G(ℚ)` arithmetic, `χ` rational character; `GL₂` | `χ(Γ)` arithmetic in `𝔾_m(ℚ)`, so `⊂ {±1}`, `\|χ\| = 1`; `GL₂`: `det Γ ⊂ {±1}`, `K_∞¹ = SO(2)` compact | true | none |
| 10.2 route: "For one bundle and a semisimple adjoint group" | mumford-1977 lines 902–912 | Theorem 3.2: one bundle `E₀` of rank `n` from a representation trivial on `P⁺`, `D = K\G` as in §3; sign `(−1)^{dim X}` on both sides | route true | none |
| 10.1 *Needs:* against its statement | statement line 341, *Needs:* line 345, AutomorphicBundles §0.5 on main | statement cites §0.5 for the parabolic and its representations; *Needs:* now has §§0.5, 5.1–5.3, 6.1; §0.5 gives bundles of representations of `P_Hᶜ` on the compact dual | complete | none |
| Printed pages of the four Mumford locators | running heads of mumford-1977 | Main Theorem 3.1 under head "256"; Theorem 3.2 under "262"; Proposition 3.4 a) under "264" | agree with README | none |

The rows for untouched statements stand as in the previous review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.1 | AutomorphicBundles §0.5 | yes, on main ("Equivariant coefficients on the compact dual") | yes | finite-dimensional algebraic representations of `P_Hᶜ`, also those factoring through the Levi, which 10.1 restricts to |

The other citations of the *Needs:* line of 10.1 are unchanged and stand as resolved in the previous review.

- Source locators checked against the text: 3 (mumford-1977 Main Theorem 3.1 p. 256 with the setting of p. 254, Proportionality Theorem 3.2 p. 262, Proposition 3.4 a) p. 264), pages read from the running heads.
- Cross-roadmap citations resolved: 1 (AutomorphicBundles §0.5, on main; this pull request does not change AutomorphicBundles).
- Record: against the merge base no heading and no layer is removed, retitled or added; `Suggested.lean` declares nothing before or after, so no signature comparison and no one-tactic probe applies.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 41 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no output.
- Changes outside the folder: only the twelve other roadmap folders the pull request revises (16 files in all); none touches a section this roadmap cites in the changed lines.
- The pull request's text: the bullet on 10.1–10.2 ("Mumford's setting, with `G(ℝ)¹` in place of his adjoint group"; the routes cite his theorems "for the semisimple adjoint group for which he states them"), the *Needs:* bullet (10.1, AutomorphicBundles §0.5), the docstring sentence, "No section is added, renumbered or relabelled", "the five corrected *Needs:* lines", "the three `Suggested.lean` files that change", and the statement that the other open revision of this folder leaves the routes of 10.1–10.2 and the *Needs:* line of 10.1 as on main (read at its head: it does) all agree with this head. The title describes the change. No sentence is contradicted and no change of this folder is left unstated.

Overlap check: read the scope of AutomorphicBundles, BesselPoincareSeriesAndGramBounds, ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties as in the previous review; the change touches no ownership; one object shared, the goodness of invariant metrics and proportionality, owned here (10.1–10.2) and cited by ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties. Two other open pull requests change this folder (a revision of the family and a pin bump); the description states that no order is fixed and the second to merge is rebased.

Source independence: changed passages only; 3 passages compared with 1 source (mumford-1977, §3, pp. 254–264), none shared; largest share [FormalProof], 27 citations; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 10 is Mumford's proportionality theorem in the non-compact case (Mumford 1977); Layer 8 Harish-Chandra's formal degree (1966), Layer 9 Müller's trace-class theorem (1989, 1998), Layer 7 Gross's algebraic modular forms (1999). The family uses them for the formal proof announced by Alpöge (2026). Rests on the README's References and on mumford-1977, muller-1989.

Scope: mainstream mathematics — the diff adds no section, target or source (corrections a review asked for). Headlines: Mumford, Invent. Math. 42 (1977), verified from the digitised volume's title sheet; Harish-Chandra, Acta Math. 116 (1966), Gross, Israel J. Math. 118 (1999), Müller, Ann. of Math. 130 (1989), as the README gives them (texts not open). No cited author is the pull request's author.

## Not verifiable

- Sampled targets outside the change (2.4a, 2.4b, 6.8, 6.8a, 7.5a–7.5c, 8.1–8.3, 9.1): untouched; not read against their sources in this incremental round. Of the sample, 10.1 and 10.2 fall in the change and were checked.
- Gross (1999), Harish-Chandra (1966), Müller (1998): recorded as uncertified; cited by locator. The venue of Müller (1989) was not verified from the text: the copy read is its preprint MPI 88-31.
- [FormalProof] declarations named in 10.2: not opened; those lines are unchanged.

## Source issues

- none

## For the human reviewers

- none
