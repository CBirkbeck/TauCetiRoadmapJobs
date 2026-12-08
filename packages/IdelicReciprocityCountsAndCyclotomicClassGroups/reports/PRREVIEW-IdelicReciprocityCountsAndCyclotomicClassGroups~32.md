# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4656 at 61bba01)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines changed since `cfef960`, one bullet of `## Results taken from other roadmaps`, which now lists 11.2 beside 5.1 and 5.2 as a place where the crystalline predicate of PadicPeriodRings §7.3 is used through CrystallineRepresentationsAndKisinModules §3.1. The sentence is true at this head and agrees with the Layer 11 introduction and with the closing bullet for that roadmap. No finding, no small correction and no format note. One point of scope is left to the human reviewers.

## Previous findings

- The previous review, of `cfef960`, had no finding (no R01) and no small correction.
- N01 (previous) — repaired: "Used in 5.1, 5.2 and 11.2, through CrystallineRepresentationsAndKisinModules §3.1."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Changed bullet: the predicate of PadicPeriodRings §7.3 is "Used in 5.1, 5.2 and 11.2, through CrystallineRepresentationsAndKisinModules §3.1" | Layer 5 introduction; *Needs:* of 5.1, 5.2, 11.2; Layer 11 introduction; closing bullet for that roadmap | 5.1, 5.2 cite §3.1 directly; Layer 11 introduction cites §§3.1, 3.5, 4.1 for "crystalline"; 11.2 needs 5.1, 5.2, §4.1; closing bullet: "used in 5.1, 5.2 and 11.2". | True, and the two bullets now agree | none |
| The two cited sections state what is cited | PadicPeriodRings §7.3 and CrystallineRepresentationsAndKisinModules §3.1 at this head | §7.3: `IsCrystalline V` means `α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗V` is an isomorphism. §3.1 imports that predicate and forbids a second one by `B_max`. | Citations exact | none |
| 11.2: `Z_f(L)` is the module of continuous cocycles of the classes of `H¹_f(K, L)`, of rank `d − dim H⁰(K, V) + dim H¹_f(K, V)` (cited by the changed bullet) | `K = ℚ_ℓ`: `L = ℤ_ℓ`; `L = ℤ_ℓ(1)` | Trivial: `1 − 1 + 1 = 1`, the unramified homomorphisms `Γ → ℤ_ℓ`, rank 1. Twist: `1 − 0 + 1 = 2`, coboundaries (rank 1) plus Kummer cocycles of units (rank 1). | Holds | none |

The rows for the untouched statements stand as in the previous review, of `cfef960`.

- Source locators checked against the text: 0. The changed line is a cross-roadmap citation with no source locator; none of the fifteen sampled targets lies in it, and the README flags no locator as unverified.
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved at this head: 2 (PadicPeriodRings §7.3, "Comparison-isomorphism predicates, implications and coefficient independence"; CrystallineRepresentationsAndKisinModules §3.1, the bullet on the canonical crystalline predicate). The change this head makes outside the folder since `cfef960` rewords three *Needs:* lines of CrystallineRepresentationsAndKisinModules (those of its 1.3, 3.1 and 7.1, citing PadicPeriodRings §§5.1–5.3); it does not touch the predicate bullet of §3.1.
- Dependency check: `depcheck: 49 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. `lake env lean` on `Suggested.lean`: exit 0, no error and no warning (the file states nothing; the `#check @name` comparison and the one-tactic probe have no target).
- Record of the roadmap on `main`: 11 layers at the merge base and at the head; no heading removed, added or retitled; the folder differs from the merge base by 3 inserted lines and 1 deleted.
- The pull request's text against this folder: the description says the consumer audit added the missing supplier entry in this roadmap and that the crystalline-predicate citations move from §4.3 to §7.3; both are what the folder's change shows. It states the order with #4629 ("Whichever PR lands second must be rebased on the first").
- Changes outside the folder: 50 files, all in roadmap folders the pull request carries as its own; none directly in `TauCetiRoadmap/ShortGRH/`, none outside `TauCetiRoadmap/`. Overlap facts: no cited id dropped or defined only by an open revision.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passage (the crystalline predicate is owned by PadicPeriodRings §7.3 and imported here through CrystallineRepresentationsAndKisinModules §3.1; this roadmap states no predicate of its own).

Source independence: changed passages only: 1 passage compared with 0 sources (the changed line is a cross-roadmap citation with no source locator) and with its suppliers' text at PadicPeriodRings §7.3 and CrystallineRepresentationsAndKisinModules §3.1, no wording shared beyond the section's subject; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`), and relates its statements to the Greenberg–Wiles formula, Grunwald–Wang (Artin–Tate 1968; Wang 2014), local duality of Bloch–Kato conditions and Stickelberger-type annihilation; rests on the README's summary, origin lines and references.

## Not verifiable

- Nothing in the changed passage needed a text that could not be read. The source locators of the sampled targets lie in untouched text and were not read again in this review of the change.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The renumbering of PadicPeriodRings (decision of 2026-12-08) was applied: both citations of it in this README point to §7.3, which states the crystalline predicate; nothing beyond those citations changed in this folder.
- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository at a fixed commit, not a refereed publication; the References section names it first. The roadmap is already on `main`; this change does not alter that.
