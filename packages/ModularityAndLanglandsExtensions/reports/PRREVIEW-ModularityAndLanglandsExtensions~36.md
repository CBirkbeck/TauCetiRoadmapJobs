# Review of ModularityAndLanglandsExtensions (pull request #7284 at 7ae4c71)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 36 lines changed since `c72263e`. The three findings, three small corrections and one format note of the previous review are all repaired, and each repaired citation was opened in AutomorphicLFunctionsAndLocalFactors at this head. One repair introduced a new problem: the rewritten `*Needs:*` line of §3.4 ends "EndoscopicTransferAndUnitaryTraceComparison §11.0h and §3.17", and the repository's needs reader takes `§3.17` as that roadmap's §3.17 (Ngô's support theorem) instead of this roadmap's §3.17, so §3.4 gains a false supplier edge and loses its own. One small correction, not blocking; nothing is left for a human to decide.

## R01 (P2) — The repaired `*Needs:*` line of §3.4 now cites EndoscopicTransferAndUnitaryTraceComparison §3.17 (Ngô's support theorem), where this roadmap's own §3.17 is meant

The change exists so that the generated prerequisite graph carries only the sections used; for §3.4 it now carries an unrelated deep theorem of another roadmap, and the dependence on this roadmap's §3.17 (Arthur's multiplicity formula, Theorem 1.5.2) is not recorded. The line (line 1420) reads "For the equivalence with transfer, additionally EndoscopicTransferAndUnitaryTraceComparison §11.0h and §3.17." An id that follows a roadmap's name in a list is read as that roadmap's, with or without its own sign: reading this README with the repository's needs reader (`.github/scripts/gen_umbrella.py`, `Tree.refs`) gives for line 1420 the six references §3.3 (own), AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.6.1, AL.4.1.1, EndoscopicTransferAndUnitaryTraceComparison §11.0h and EndoscopicTransferAndUnitaryTraceComparison §3.17. The last resolves, because that roadmap has a section "3.17 Ngô's support theorem" (its README, line 1594), so no check reports it. Nothing in §3.4 uses the support theorem; at `c72263e` the line read "ET §11.0h and [§3.17]" and produced no such edge.

Smallest change: put the own section before the roadmap's name, "additionally §3.17 and EndoscopicTransferAndUnitaryTraceComparison §11.0h." Read with the same reader, that line gives the own reference §3.17 and the single outside reference §11.0h.

## C01 — The transfer-equivalence bullet of §3.4 rests on §3.17, which rests on §3.8, which rests on §3.4

Untouched by this change, and noted only because the repair of R01 makes the edge §3.4 → §3.17 visible to the tools: §3.17's `*Needs:*` line (line 1651) lists [§3.8], and §3.8's (line 1510) lists [§3.4]. The pole dichotomy of §3.4 needs only §3.3 and the three AutomorphicLFunctionsAndLocalFactors sections; only its last bullet (symplectic type equals simple generic transfer from split `SO_(N+1)`) needs §3.17. The line already separates the two uses in words; if the loop is to disappear from the section graph, that bullet would move to a section of its own after §3.17.

## Previous findings

- R01 — repaired: §1.6 "uniqueness by isobaric strong multiplicity one (AutomorphicLFunctionsAndLocalFactors §AL.3.7.2)"; the `*Needs:*` lines of §§1.6, 1.11 and 3.8 cite §AL.3.7.2 (strong multiplicity one for isobaric sums). §§2.24 and 4.42 keep §AL.3.7.1.
- R02 — repaired: the contracts are regrouped under four headings (§§AL.2.1.4 and AL.2.4.1; §§AL.3.2.3, AL.3.3.1, AL.3.3.8 and AL.3.5.3; §§AL.3.6.1–AL.3.6.3 and AL.3.7.1–AL.3.7.2; §§AL.4.1.1 and AL.4.2.2), each paragraph naming what its sections state.
- R03 — repaired, with a new problem (R01 above): "§3.3 and AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.6.1 and AL.4.1.1" is now read as three supplier references.
- C01 — repaired: §§4.19 and 5.11 read "§AL.3.3.8 (the Jacquet–Shalika Satake bound)".
- C02 — repaired: §3.4 cites §AL.4.1.1 in place of §AL.4.2.3.
- C03 — repaired: the four contract headings cover the thirteen sections the `*Needs:*` lines cite; §AL.4.1.2 is no longer named.
- N01 — repaired: §0.1 cites §AL.2.4.1, §3.3 cites §AL.4.1.1, and the "Layer AL.2" heading is gone.

## Verified sound

Scope: mainstream mathematics — the revision adds no section, target or source, so the check passes without more; the headline targets are those of the README on `main` (Barnet-Lamb–Gee–Geraghty–Taylor, Boxer–Calegari–Gee–Newton–Thorne, Kim, Kim–Shahidi), venues as the README's reference list gives them, not re-verified in this review.

Source independence: changed passages only — 20 added lines compared with the supplier's text and no source; they are citation lists, glosses and four contract paragraphs in the roadmap's own words; no layer added, removed or reordered, so the arrangement was not compared; largest share of locators not recomputed.

Research link: the roadmap states Langlands functoriality and potential automorphy results (Kim 2003; Kim–Shahidi 2002; Barnet-Lamb–Gee–Geraghty–Taylor 2014; Boxer–Calegari–Gee–Newton–Thorne) and the Sato–Tate theorem for non-CM elliptic curves over ℚ; this rests on the README's summary and reference list and on BLGGT §5.5 as read.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII (scope sections, as in the previous review); nothing shared: the change adds no object, section or target.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.6 uniqueness of the lift, now cited to §AL.3.7.2 | `π=AI(θ)`, `R=Sym²`; `R=std` | `Sym²π=AI(θ²)⊞θ|`: ranks 2+1, isobaric; §AL.3.7.2 fixes the multiset `{AI(θ²), θ|}`; `std`: one constituent | supported | none |
| §3.4 `*Needs:*` as read by the tools | line 1420 at this head; with the own section first | head: 6 references, one of them EndoscopicTransfer… §3.17 = Ngô's support theorem; reordered: own §3.17 and §11.0h only | false edge | R01 |
| §3.4 dichotomy with the factor of §AL.4.1.1, `r=∧²`, `Sym²` | N=1 quadratic `χ`; N=2, `ω_π=1` | N=1: `∧²=0`, `P=1`, no pole; `Sym²=χ²=1`, `ζ^S` pole: orthogonal. N=2: `∧²π=ω_π=1`, pole: symplectic | agrees with the Checks | none |
| Contract paragraph: pole of `L^S(π×π′∨,s)` at 1 | §AL.3.6.1 with `σ=0`; §AL.3.6.3 with `π₂=π′∨`, twist `|det|^(it)` | `σ=0`: pole iff `π≅π′`, simple; `π′≅π⊗|det|^(it)`: pole at 1+it | matches both sections | none |
| Contract paragraph: Satake bound of §AL.3.3.8 for §4.19 | exponent k=n−1=1, 2 | `|α|<q^(1/2)` unitary; after the weight shift `|α|^k<q^(km/2+1/2)` | as in the previous review | none |
| §0.1 route with §AL.2.4.1 | n=1, n=2 | n=1 is the Hecke case of §AL.2.4.1 (shift 0); n=2: `L(R_π,s)=L(π,s−1/2)`, centre 1/2 ↦ 1 | consistent | none |

The rows of the previous review for untouched statements stand as in that review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AutomorphicLFunctionsAndLocalFactors §§AL.2.1.4 and AL.2.4.1 | yes | yes | local standard factor; continuation and functional equation; route now names §AL.2.4.1 |
| 0.1 | PotentialModularityAndCompatibleSystems §1.15; AutomorphicGaloisRepresentationsPartII Layer AG2.2 | yes | yes | unchanged; headings present at this head |
| 1.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | isobaric sums: multiset of cuspidal constituents determined |
| 1.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | boundary nonvanishing, unchanged |
| 1.6 | SmoothRepresentationsOfLocalGroups §SR.5.2; AutomorphicLFunctionsAndLocalFactors, Representation prerequisites | yes | yes | unchanged |
| 1.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2 | yes | yes | route ends with isobaric strong multiplicity one for the `GL₄` product |
| 1.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes | yes | unchanged |
| 3.3 | AutomorphicLFunctionsAndLocalFactors §AL.4.1.1; §§AL.3.6.1, AL.3.3.1 | yes | yes | statement now names §AL.4.1.1 for the unramified factors |
| 3.3 | AutomorphicSpectralTheory §2.1 | yes | yes | unchanged |
| 3.4 | AutomorphicLFunctionsAndLocalFactors §§AL.3.3.1, AL.3.6.1 and AL.4.1.1 | yes | yes | `P_{t,r}` with `r=∧²`, `Sym²`; pole criterion for the self-pair |
| 3.4 | EndoscopicTransferAndUnitaryTraceComparison §11.0h | yes | yes | symplectic and orthogonal global classification |
| 3.4 | "§3.17" after the roadmap's name, read as EndoscopicTransferAndUnitaryTraceComparison §3.17 | yes | no | Ngô's support theorem; own §3.17 is meant (R01) |
| 3.8 | AutomorphicLFunctionsAndLocalFactors §AL.3.7.2; §AL.3.6.3 | yes | yes | the `GL_N` representation of a parameter is an isobaric sum |
| 3.8 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes | unchanged |
| 4.19 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | gloss now the section's title |
| 4.19 | PotentialModularityAndCompatibleSystems §§1.7–1.8 | yes | yes | unchanged |
| 4.34 | AutomorphicLFunctionsAndLocalFactors §AL.2.4.1; §§AL.3.6.1, AL.3.6.3 | yes | yes | route now names §AL.2.4.1 for entireness |
| 4.34 | PotentialAutomorphyInfrastructure §2.3; PotentialModularityAndCompatibleSystems §1.16 | yes | yes | unchanged |
| 4.34 | RepresentationTheory.CompactGroups Layers 5–6 and §§E.2–E.5 | yes | yes | unchanged; §5.2 density of representative functions, §§6.2–6.3 character orthonormality and basis of class functions, §E.2 `Symⁿ(ℂ²)` models, §E.4 Weyl measure `(2/π)sin²θ dθ`, §E.5 irreducibles of `SU(2)` are the symmetric powers |
| 5.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.8 | yes | yes | gloss now the section's title |
| 5.11 | AutomorphicSpectralTheory §7.1; EndoscopicTransferAndUnitaryTraceComparison §6.24 | yes | yes | unchanged |

- Source locators checked against the text: 0; the changed passages hold no source locator, and no sampled target's statement or locator is changed (of the sample, only §0.1's proof route is touched, by a supplier citation).
- Supplier sections opened at this head: 13 (AL.2.4.1, AL.3.2.3, AL.3.3.1, AL.3.3.8, AL.3.5.3, AL.3.6.1, AL.3.6.2, AL.3.6.3, AL.3.7.1, AL.3.7.2, AL.4.1.1, AL.4.2.2 in AutomorphicLFunctionsAndLocalFactors; §3.17 in EndoscopicTransferAndUnitaryTraceComparison).
- Library declarations opened: none; `Suggested.lean` is unchanged since `c72263e` (3 declarations).
- Dependency check: `depcheck: 66 roadmaps, 275 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/ModularityAndLanglandsExtensions/Suggested.lean`: `sorry` warnings only. Automatic checks at this head: all passed.
- Record at the merge base: 6 layers, none removed, retitled or added; the three headings removed and four added are supplier-contract headings.
- Pull request text: the last bullet of the description (isobaric strong multiplicity one; explicit section dependencies of the pole dichotomy) describes this folder's change; no section, headline or declaration is removed. The head's conflicts with `main` lie in AutomorphicGaloisRepresentations and ModularSymbolsPadicLFunctions, which the merge-order paragraph addresses; this folder merges cleanly.
- Filed text: none found.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds of the fingerprint changes: no merge of this head into `main` could be made (the head conflicts with `main` in two other folders), so the record under `goals/fingerprint-changes/` was not checked against a computed report.
- The locators of the sampled targets were not reopened: all lie in text this change does not touch.

## Source issues

- none

## For the human reviewers

- none
