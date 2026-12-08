# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #4656 at cfef960)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 2 lines added since `97abea8`, a bullet in `## Results taken from other roadmaps` that records the import of the crystalline predicate from PadicPeriodRings §7.3. At this head §7.3 defines that predicate by the comparison isomorphism, and CrystallineRepresentationsAndKisinModules §3.1 imports it, as the bullet says. No finding and no small correction; one format note, not blocking. One point of scope is left to the human reviewers.

## N01 — The new bullet lists 5.1 and 5.2 as the places of use; 11.2 reaches the same predicate by the same path

The introduction of Layer 11 (line 2383) says that for "crystalline" it uses CrystallineRepresentationsAndKisinModules §§3.1, 3.5 and 4.1, and the closing bullet for that roadmap says "used in 5.1, 5.2 and 11.2". The new bullet for PadicPeriodRings §7.3 (line 2696) could read "Used in 5.1, 5.2 and 11.2" to match. What it says is true as it stands.

## Previous findings

- The previous review, of `97abea8`, had no finding (no R01).
- C01 (previous) — repaired: the description now says "Open PR #4629 also changes PadicPeriodRings and some of these consumers. Whichever PR lands second must be rebased on the first".
- N01 (previous) — repaired: "The crystalline predicate defined by the period-comparison isomorphism: PadicPeriodRings §7.3. Used in 5.1 and 5.2, through CrystallineRepresentationsAndKisinModules §3.1."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| New bullet: the crystalline predicate "defined by the period-comparison isomorphism" is PadicPeriodRings §7.3 | §7.3 at this head; other sections of that README | §7.3 defines `IsCrystalline V` as: `α_cris,V : B_cris⊗_{K₀}D_cris(V) → B_cris⊗V` is an isomorphism. Defined in no other section. | Citation exact | none |
| The cited predicate separates crystalline from non-crystalline | `V = 0`; `ℚ_p`; `ℚ_p(1)`; `ℚ_p(η)`, η ramified of finite order, `K = ℚ_p` | `0 → 0`, iso. `D = K₀`, α the identity. `D = K₀·t⁻¹⊗e`, iso since `t` is a unit. `D = 0`, `0 → B_cris` not onto. | Determines its object | none |
| New bullet: "Used in 5.1 and 5.2, through CrystallineRepresentationsAndKisinModules §3.1" | §3.1 at this head; Layer 5 introduction, 5.1 (2), *Needs:* of 5.1 and 5.2 | §3.1 imports §7.3's predicate and (a) proves it equivalent to `MaxAdmissible`; 5.1 and 5.2 both cite §3.1; the only direct citation of §7.3 is the Layer 5 introduction. | True; 11.2 also reaches it (N01) | none |
| 5.2 (a) (depends on the imported predicate) | `K = ℚ_ℓ`, `L = ℤ_ℓ`, `L′ = ℤ_ℓ(1)`; `ℓ` odd, any `m`; `ℓ = 2`, `m = 1` | Ranks: `1 + 1 = 1 + 1 + 0`. `ℓ` odd: `ℓ^m·ℓ^m = ℓ^m·ℓ^m·1`. `ℓ = 2`: `2·4 = 2·2·2`. | Holds, `ℓ = 2` included | none |

The rows for the untouched statements stand as in the previous review, of `97abea8`.

- Source locators checked against the text: 0. The added bullet is a cross-roadmap citation with no source locator; none of the fifteen sampled targets lies in the changed passage, and the README flags no locator as unverified.
- Library declarations opened at the pin: 0 needed; `Suggested.lean` declares nothing and is unchanged.
- Cross-roadmap citations resolved at this head: 3. PadicPeriodRings §7.3 (heading "Comparison-isomorphism predicates, implications and coefficient independence"); CrystallineRepresentationsAndKisinModules §3.1 (the bullet "Canonical crystalline predicates") and §3.1 (a). The changes this head makes to those two READMEs since `97abea8` do not touch §7.3 or the predicate bullet of §3.1 beyond repointing "§4.2 there" to "§6.1 there".
- Dependency check: `depcheck: 48 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order.
- Automatic checks at this head: all passed. `lake env lean` on `Suggested.lean`: exit 0, no error, no warning (no declaration; the `#check @name` comparison and the one-tactic probe have no target).
- Record of the roadmap on `main`: 11 layers at the merge base and at the head; 0 headings removed, added or retitled; the folder differs from the merge base by 3 inserted lines and 1 deleted.
- The pull request's text against this folder: the description states that the consumer audit added the missing supplier entry in this roadmap, which is the change read here, and that crystalline-predicate references move from §4.3 to §7.3; no sentence is contradicted for this folder and no change to it is left unstated.
- Changes outside the folder: all in roadmap folders the pull request lists as its own; no file directly in `TauCetiRoadmap/ShortGRH/` and nothing outside `TauCetiRoadmap/` is changed. Overlap facts: no cited id dropped or defined only by an open revision; #4629 changes this README on other lines, and the description now states the order.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing shared by the changed passage (the crystalline predicate is owned by PadicPeriodRings §7.3 and imported here through CrystallineRepresentationsAndKisinModules §3.1; this roadmap states no predicate of its own).

Source independence: changed passages only: 1 passage compared with 0 sources (the added bullet is a cross-roadmap citation with no source locator) and with its supplier's text at PadicPeriodRings §7.3, no wording shared beyond the section's subject; the arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: The README states the arithmetic used by a formalised route to the Riemann hypothesis for Dirichlet `L`-functions (`[ShortProof]`), and relates its statements to the Greenberg–Wiles formula, Grunwald–Wang (Artin–Tate 1968; Wang 2014), local duality of Bloch–Kato conditions and Stickelberger-type annihilation; rests on the README's summary, origin lines and references.

## Not verifiable

- Nothing in the changed passage needed a text that could not be read. The source locators of the sampled targets lie in untouched text and were not read again in this review of the change.

## Source issues

- none

## For the human reviewers

- **Decision applied.** The renumbering of PadicPeriodRings (decision of 2026-12-08) was applied: both citations of it in this README point to §7.3, which states the crystalline predicate; nothing beyond those citations changed in this folder.
- **Scope.** The README's principal source, `[ShortProof]`, is a public Lean repository at a fixed commit, not a refereed publication; the References section names it first. The roadmap is already on `main`; this change does not alter that.
