# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 5 lines changed since `2e0177e`, with the pull request's title and description read against this head. The one changed passage, the list of downstream consumers, now names the uses of 6.1 (a) and 6.1 (b) in CongruencesOfTwistedThetaLifts §§1.1 and 8.4, and each clause agrees with that roadmap's text at this head. The description now states the six suppliers this roadmap gains and the sections of existing suppliers it newly cites, and each was confirmed against the README at the merge base. Accepted, with no finding, no small correction and one format note carried over; two facts are left for the human reviewers.

## N01 — The *Origin* of 6.1 names Bloch and Kato (1990) with no locator

Unchanged since the previous review (line 1517; the References entry has none either). The sections 6.1 rests on give one: PadicHodgeRegulators §1.6 cites §3.7, (3.7.1)–(3.7.3), and Proposition 3.8, and SelmerIwasawaCohomology §4.9 cites §3.7 and Proposition 3.8, pp. 352–359. Citing the same place in 6.1 (and Proposition 3.8 in 6.2) would let a reader find it.

## Previous findings

- C01 — repaired: "Its §1.1 also uses the comparison of the crystalline relations with the Bloch–Kato condition (6.1 (a)); its §8.4 uses the comparison of the modules `Sel(ρ, S, L; B)` of 1.1 with relaxed Bloch–Kato Selmer groups (6.1 (b)) …" (lines 1731–1734).
- C02 — repaired: the description now has the bullet "SelmerBoundsForAnticyclotomicTwists gains six suppliers, all on main and named only by its Layer 6 and the paragraphs that refer to it …", with the newly cited sections of existing suppliers.
- N01 — not repaired: "*Origin:* adapted from the finite local condition `H¹_f` of Bloch and Kato (1990) and the Selmer groups it defines" (line 1517), still without a locator; written again above as N01.
- The question on [ShortProof] and `H¹_f` is settled by reading the repository (see the last row of the table): no remark.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Consumer bullet, "§1.1 uses 6.1 (a)" | CongruencesOfTwistedThetaLifts §1.1 at head, lines 270–274 | maps `D_v → Bⁿ`, `B = O/a` or `K_O/O`, potentially crystalline lattice: relations ⇔ class in `H¹_f`; cites §6.1 (a); 6.1 (a) converse has the same hypotheses | agrees |
| Consumer bullet, "§8.4 uses 6.1 (b), 4.1, Conventions" | §8.4 proof route (lines 1933–1947) and *Needs:* (1975–1978) | `Sel_μ = Sel(ρ, S_Q, L; O/ℓ^μ)` of 1.1; `L` = `z(γ) = 0` plus all crystalline relations of 4.1; character for `Q` of the Conventions; §6.1 (b) | agrees, item by item |
| 6.1 (b) as applied in §8.4 | `S = S_Q`; `ζ = 1`; `Q` with a place above `ℓ` | `S_Q` finite, contains places above `ℓ`; `ζ − 1` unit assumed in 8.4 (at `ζ = 1` coboundaries `(ζ−1)x = 0` would break injectivity); 8.4 (d) excludes `Q` above `ℓ`, as "character for `Q`" (relative to `ℓ`) needs | hypotheses of 6.1 (b) met |
| Consumer bullet, older clauses | §§6.1, 6.2, 6.4, 7.3 of CongruencesOfTwistedThetaLifts | *Needs:* lines 1418, 1458, 1780 name §4.1 (`B_ℓ`), §3.1, §5.4 | unchanged, still agree |
| Description, bullet for this roadmap | README at merge base against head | six suppliers: 0 mentions at base; at head only lines 185 (1.1), 1330 (4.8), 1473 (5.4), Layer 6, scope and contracts. Crystalline §§3.6, 4.1, Idelic §1.3, AGR §2.3: absent at base, present at head | true |
| Description, summary bullet and title | headings added: Layer 6, 6.1–6.3; 0 removed; 0 Lean declarations changed | 6.1 Selmer/Bloch–Kato, 6.2 Tate pairing, 6.3 inertial types; Layer 6 is the last of 6 layers | true |
| *Origin* of 6.1–6.3, "[ShortProof] states no such comparison" | [ShortProof] at `72fead1`: search for `B_cris`, `H¹_f` in `grh/src` | no declaration; `Lib/PadicHodge/PeriodRings/CrystallineRings.lean` l. 68–70 and `Limit/TraceLimit.lean` l. 16 say the comparison is neither proved nor used | claim supported |

The rows for the untouched statements stand as in the previous review, of `2e0177e`.

- Changed passages: 1 (the consumer bullet), read in full with the 4 passages of CongruencesOfTwistedThetaLifts it describes and its supplier contract "From SelmerBoundsForAnticyclotomicTwists" (§1.1, §6.1 (a), (b), the Conventions), which matches. The seeded sample does not fall in the change, which states no theorem and adds no source locator.
- Cross-roadmap citations resolved at this head: 7 (CongruencesOfTwistedThetaLifts §§1.1, 1.3, 6.1, 6.2, 6.4, 7.3, 8.4 as named in the bullet). CongruencesOfTwistedThetaLifts §1.2, cited by Layer 6, is in the supplier contract at the merge base, so the description rightly does not list it as new.
- Merge base against head: 0 layers removed or retitled, 1 added (Layer 6); the change since `2e0177e` adds no layer.
- Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: no output, exit 0; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Automatic checks: every check passed on this head; the pull request changes no file outside the ShortGRH roadmap folders.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies (open, as in the previous review), CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules and the ShortGRH index (on `main` and at this head). Comparison of crystalline relations with Bloch–Kato conditions and Selmer groups: owned here (6.1), cited by CongruencesOfTwistedThetaLifts §§1.1, 8.4. `Z_f` against `H¹_f`: CrystallineRepresentationsAndKisinModules §7.5, cited here. Nothing else shared.

Source independence: changed passages only; 1 passage compared (the consumer bullet) with what it describes, a sibling roadmap of this pull request and no source; none shared. Largest share [ShortProof], 38 of about 47 locator places; the change adds no layer, so the arrangement was not compared again.

Research link: the bounds feed Ribet's method in CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results the README names: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- Bloch–Kato (1990), named without locator in 6.1 and 4.4: not in the manifest and not opened; the change does not rest on it.
- The part of the description beyond the first 22,000 characters was read only where it names this roadmap (its own bullet, the bullet of CongruencesOfTwistedThetaLifts and the closing list).

## Source issues

- none

## For the human reviewers

- Scope: about 38 of 47 locator places point to [ShortProof], an unpublished Lean repository at a pinned commit; the *Origin* lines mark most route results "particular to this proof", and no refereed source states them.
- Not tested: wording and arrangement were not compared with [ShortProof], the source with the largest share of locators, in this round; the changed passage cites no [ShortProof] locator.
