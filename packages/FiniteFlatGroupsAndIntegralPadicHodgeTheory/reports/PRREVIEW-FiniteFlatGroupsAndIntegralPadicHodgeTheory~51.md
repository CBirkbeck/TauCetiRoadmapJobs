# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #9838 at 123463e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `513efd4`: one item added to the list of downstream consumers, naming CrystalsAndSyntomicWindowsPartV as the user of §R07.1.45. The item repairs the previous review's one small correction, is true against CrystalsAndSyntomicWindowsPartV §1.1 (b), and adds no section, target or source. Accepted: no finding, one small correction on the pull request's description (not blocking), no format note, nothing for a human to decide.

## C01 — The description does not say that this roadmap's list of downstream consumers gains an entry

A reader of the description learns of the corresponding line in the other supplier ("its consumer list names CrystalsAndSyntomicWindowsPartV §0.4") but not of this one, so the description accounts for 42 of the 44 lines the pull request adds to this folder. The description says of this folder only "new sections at the end of a layer, cited from this roadmap"; the head also adds, under `## Downstream consumers` of `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md` (line 9557), the item naming CrystalsAndSyntomicWindowsPartV. A sentence after the one on §A6.44 would state it, for example: "FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.45 depends on SchemeAndStackFoundations §0.29, Tau Ceti and Mathlib; its consumer list names CrystalsAndSyntomicWindowsPartV §1.1 (b)."

## Previous findings

- The previous review (at `513efd4`) raised no finding. Its small correction C01 is repaired: "**CrystalsAndSyntomicWindowsPartV** uses the order of a finite group scheme of height one (§R07.1.45) in its §1.1 (b)." The repair introduced no new problem.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R07.1.45 | SchemeAndStackFoundations §0.29 | yes, on `main` (`### 0.29 Scheme Frobenius`) | yes | unchanged since `513efd4`; resolved again at this head |
| §R07.1.45 | §R07.1.1 (this roadmap) | yes | yes | unchanged since `513efd4` |
| §R07.1.45 | Tau Ceti `TauCeti.derivationLinearEquivTangentKer` | yes, at the pin (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`) | yes | unchanged since `513efd4` |

The line the diff adds is a consumer entry, not a *Needs:* clause: it cites no supplier.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| New consumer item: "uses the order of a finite group scheme of height one (§R07.1.45) in its §1.1 (b)" | CrystalsAndSyntomicWindowsPartV README, §1.1 (b) step (3), its *Needs:* line, its Dependencies | step (3) takes `dim_k Λ = p^(dim_k Lie N)` from §R07.1.45; Dependencies list §R07.1.45 under §1.1 (b) only, not under (a), (c), (d) | true | none |
| §R07.1.45 (cited by the new item): height one gives order `p^(dim_k Lie N)` | `α_p`; `μ_p`; trivial group; `𝔾_a[F²]` | `α_p`, `μ_p`: `dim 𝔪/𝔪² = 1`, order `p = p¹`; trivial: `0`, `1 = p⁰`; `𝔾_a[F²]`: `X^p ≠ 0`, not height one, order `p² ≠ p¹` | holds | none |
| Placement of the new item | `## Downstream consumers` (README line 9487 on) | last item of the list, in the list's form (bold roadmap name, sections used); no old line altered; 2 insertions, 0 deletions | as the rule on supplier lists asks | none |

The rows of the previous review for the untouched statements (the steps and Checks of §R07.1.45, its attributions) stand as in the previous review, of `513efd4`.

- Source locators checked against the text: 0 new (the diff adds no locator and no source; none of the fifteen seeded targets lies in the changed passage or in a passage it affects; no locator of the README is flagged unverified).
- Library declarations opened at the pin: 1 (`TauCeti.derivationLinearEquivTangentKer`, `TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`), still present.
- Cross-roadmap citations resolved: 2 (SchemeAndStackFoundations §0.29 on `main`; CrystalsAndSyntomicWindowsPartV §1.1 (b) at this pull request's head, with its 9 citations of §R07.1.45).
- Record: against the merge base `ece7efb` the folder has 44 insertions and 0 deletions; 7 layers at both; 1 heading added (`R07.1.45`); no Lean declaration changed. Outside the pull request's three roadmap folders nothing changes.
- Dependency check: `depcheck: 168 roadmaps, 1160 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ece7efb6978e (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed; no unit's fingerprint changes.
- Elaboration of `Suggested.lean` (unchanged by the pull request): 7 warnings, each `declaration uses sorry`, and nothing else.
- Overlaps: another open pull request (Abelian schemes and `p`-divisible groups, part 5) conflicts textually in this README; the description's shared-folders paragraph states that whichever merges second is rebased. No cited id is dropped and no id is added twice.
- Filed text: none found.

Pull request's text: the title and the description's prose were read against the head. The description names the addition of §R07.1.45 to this folder and that it is a new section at the end of a layer; one change is left unstated (C01). No sentence about this folder is contradicted by the head.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicDifferentialEquationsAndRigidCohomology, LocalGaloisDeformationRings; nothing shared with the changed passage.

Source independence: changed passages only; 1 passage (the new consumer item) compared with 0 sources, as it cites none and states no mathematics of a source; largest share of the pull request's passage Stix12, 1 of 2 locators, as in the previous review; arrangement not compared, as the diff adds, removes and reorders no layer.

Research link: finite flat group schemes and `p`-divisible groups as used in modularity lifting (Raynaud 1974; Fontaine–Laffaille 1982; Kisin 2006, per the README's references). The added §R07.1.45 (Demazure 1972; Stix 2012, Proposition 48) serves CrystalsAndSyntomicWindowsPartV §1.1 (b), on the route to function-field Birch–Swinnerton-Dyer, per that README.

Scope: mainstream mathematics — headline sources Raynaud, Bull. Soc. Math. France 102 (1974), Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982), Kisin, Progr. Math. 253, Birkhäuser (2006), as the README's references give them; §R07.1.45 is Demazure, LNM 302, Springer (1972), Ch. II §5, venue from Stix's bibliography (publisher page not read).

## Filed text

Filed text: none found.

## Not verifiable

- Demazure 1972, Chapter II §5: paywalled, no legal copy read (carried from the previous review; the changed lines do not bear on it).

## Source issues

- none

## For the human reviewers

- none
