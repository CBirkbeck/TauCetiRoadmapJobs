# Review of AutomorphicCongruences (pull request #4458 at 2f85327)

**Verdict:** accepted

**Summary.** An incremental re-review of the 20 lines changed since `b1a7249`. The one earlier finding is repaired: §§2.15–2.16 and the BeilinsonFlach contract now consume the supplier's ordinary construction and reciprocity law at p = 3 and keep as targets here only the CM/Shapiro/critical-twist transport, the ramified-prime conditions and the integral CW/CGS normalization, so the p = 3 geometric work has one owner. No finding remains. There are two small corrections, neither blocking; three points are left for a human, as before.

## C01 — The needs line of §2.15 still asks PadicFamilies for a "replacement control for the small-prime extension" that the subsection no longer uses

The needs line of §2.15 (line 932) reads "PadicFamilies §§4.0.1 and 4.1 (including the replacement control for the small-prime extension)". The sentence it glossed, "rerun its geometric construction and regulator proof with the explicitly stated replacement control", is gone from the proof paragraph: at p = 3 the subsection now consumes BeilinsonFlach §§3.2, 4.1–4.2 and 5.1, and it is BeilinsonFlach §4.1 that takes the p = 3 control, from PadicFamilies §0.17. Neither PadicFamilies §4.0.1 nor §4.1 (the big Galois representation) contains a statement under that name, so an implementer cannot tell what is asked. Drop the parenthesis, or, if the integral CW/CGS normalization at p = 3 needs the odd-prime control directly, cite PadicFamilies §0.17.

## C02 — Three places list the BeilinsonFlach sections §2.15 consumes, and they no longer agree

The changed hypotheses paragraph and the needs line of §2.15 consume "BeilinsonFlach §§3.2, 4.1–4.2, 5.1" (needs: "§§1.1–1.2, 3.1–3.3, 4.1–4.2, 5.1"), while the opening paragraph of §2.15 (line 889) still says the supply is "BeilinsonFlach §§1.1–1.2, 3.1–3.3 and 5.1", and the BeilinsonFlach contract (line 2364) says "Consume §§4.1 and 5.1", without §4.2, which §2.16 also needs. Add §§4.1–4.2 to the opening paragraph and §4.2 (the three-variable analytic function) to the contract.

## Previous findings

- R01 — repaired: "In the FW form consume BeilinsonFlach §§3.2, 4.1–4.2, 5.1 also at p=3 … they are not a second geometric construction or p=3 regulator proof"; likewise the fixed-form sentence, the proof paragraph and the contract.
- C01 — repaired: "Take this equality in the modular-forms fractional image target of BeilinsonFlach §4.1 … construct the inclusion of the cuspidal CM congruence image into this target"; the domain reads "For every odd p split in K, on the new cuspidal branches".
- N01 — repaired: the KatoEulerSystems row reads "§§2.1–2.3".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.15 FW form at p = 3, as reworded | 11a1-type family, p = 3; K ramified at ℓ ∥ N | BeilinsonFlach §4.1 "p any prime … for p=3 prove the same"; §4.2 "includes p=2 and p=3"; §5.1 "For every prime p". README: consume these, keep transport and ℓ-factors | one owner at p = 3 | none |
| §2.15 fixed-form at p = 3, as reworded | 11a1, p = 3, K = ℚ(√−2) (the README's Check) | a_3 = −1 unit, 3 split, D_K = −8 prime to 33: ordinary family data at p = 3, supplied by §§3.2, 4.1–4.2, 5.1; here: Shapiro transport, CGS23 lattice T_g | consistent with the Check; Check stays true | none |
| §2.15 proof paragraph and Check "At p = 3 … the FW form, whose proof is part of this target" | p = 3; p ≥ 5 | Proof: supplier's construction and law "also at p=3"; target here = comparison, ℓ-conditions, integral normalization. Check: FW-form proof (transport) still a target, not CW Thm 3.6 | no contradiction | none |
| §2.16 comparison, ambient module | CM branch as the eigenfunctional branch; both orderings | Cuspidal image λ(S) ⊆ λ(M) = I_a since S ⊆ M and the same functional is restricted; BeilinsonFlach §4.1: "I_a as the fractional image of modular forms" | inclusion in the stated direction | none |
| §2.15 needs line | sections named against suppliers at this head | BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1–4.2, 5.1 exist; PadicFamilies §§4.0.1, 4.1 exist; "replacement control" found in neither | stale gloss | C01 |
| BeilinsonFlach contract, p = 3 sentence | against §§2.15–2.16 as reworded | Contract: generic p = 3 construction and reciprocity consumed; integral comparisons at p = 3 remain here. Sections listed: 4.1, 5.1; §2.16 needs 4.2 as well | ownership agrees; list short by §4.2 | C02 |
| §3.5 and its contract, (LG_Em), (1_Em)–(2_Em) | CompletedCohomologyAndLocalGlobalCompatibility §§1.0, 4.4, 4.5, 4.7 on the base | §4.4 names (LG_Em) under p ≥ 3, End(ρ̄_p) = F; §4.7 exports (1_Em)–(2_Em) on H̃_(1,Em)^BM; these lines equal the base's text | resolved; not a change of this pull request | none |

The rows of the previous review for untouched statements stand as in that review, of `b1a7249`.

- Source locators checked against the text: none; the changed passages add no source locator (they cite roadmap sections only).
- Seeded sample: none of the fifteen sampled sections lies in a changed passage (the changes are in §§2.15, 2.16, 3.5, the neighbour table and two contracts).
- Cross-roadmap citations resolved at this head: BeilinsonFlach §§3.2, 4.1, 4.2, 5.1; PadicFamilies §§0.17, 4.0.1, 4.1; CompletedCohomologyAndLocalGlobalCompatibility §§1.0, 4.4, 4.5, 4.7.
- Library declarations opened: none (`Suggested.lean` is unchanged and declares nothing).
- Layers: the change adds, removes and reorders none; against the base no layer id is lost or retitled, and §2.15 keeps its number, its subject and its former anchor.
- Automatic checks: one form check flagged (set aside below); the rest passed. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: no error, no warning. No change outside the four folders of the pull request.
- Dependency check output: `depcheck: 52 roadmaps, 259 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's title and description: no sentence contradicted by this folder at the head; "AutomorphicCongruences §§2.15–2.16 consumes the new construction and proved reciprocity law, retaining the CM/Shapiro/critical-twist and CW/CGS integral comparisons" now matches the text at p = 3 too. The other open pull request listed as overlapping conflicts in other folders only, not in this one.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, RankOneConverse, KatoEulerSystems (scope as in the previous review) and BeilinsonFlach at this head; the p = 3 ordinary Beilinson–Flach construction and reciprocity proof now have the single owner BeilinsonFlach §§3.2, 4.1–5.1; the CM/Shapiro specialization and the CM-function comparison have the single owner §§2.15–2.16 here; nothing else shared.

Source independence: changed passages only; 5 changed passages read (the FW-form and fixed-form sentences and the proof paragraph of §2.15, the §2.16 comparison sentences, the contract sentence), none carries a source locator or wording from a source, so none was set beside a source text this round; largest share and arrangement as in the previous review (the change adds, removes and reorders no layer).

Research link: §§2.15–2.16 and 2.20 specialize the Beilinson–Flach classes and explicit reciprocity law of Kings–Loeffler–Zerbes (2017) to CM families, as used by Castella–Wan (2020), Fouquet–Wan (2021) and Burungale–Castella–Skinner (2024) for Iwasawa main conjectures for GL₂; rests on the README's sources and KLZ17 as read.

## Not verifiable

- Whether the p = 3 extensions that BeilinsonFlach §§4.1–4.2 and 5.1 set as targets hold as stated: that is the subject of that folder's own review; here only the citation and the ownership were checked.

Automatic checks set aside as false positives: the anchor line before the heading of §2.15 was flagged as leftover markup; it is the kept anchor of a retitled heading, which the rules allow.

## Source issues

- none

## For the human reviewers

- Supplier not on `main`: this revision of a roadmap on `main` names BeilinsonFlach as supplier, a roadmap added by the same pull request and absent from the merge order. The dependency check reports no problem; whether same-pull-request supply is acceptable is yours.
- Gap record: the slug `hida-rankin-selberg-cm`, whose contract this pull request rewrites, is stated in the README (as on `main`) but is not among the gaps recorded in the board's plan, and PadicFamilies at this head does not mention it.
- Not tested: LZ16 and KLZ15, cited through BeilinsonFlach, were not read; no changed passage of this folder cites them directly.
