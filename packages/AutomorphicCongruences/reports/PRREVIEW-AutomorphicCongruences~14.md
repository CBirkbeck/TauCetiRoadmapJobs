# Review of AutomorphicCongruences (pull request #4458 at b1a7249)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 23 lines changed since `c874316`. Both earlier findings are repaired: the supplier contract `gap:hida-rankin-selberg-cm` is again a self-contained construction at every odd prime, and its comparison with BeilinsonFlach §4.2 is now a target of §2.16 here. One new finding remains, caused by the same pull request's extension of BeilinsonFlach to p = 2 and 3: §§2.15–2.16 and the BeilinsonFlach contract still describe that supplier as p ≥ 5 and keep the p = 3 geometric construction and regulator proof as targets here, so that work now has two owners. There is one small correction and one format note; two points are left for a human.

## R01 (P2) — §2.15 still plans the p = 3 ordinary construction and reciprocity proof that BeilinsonFlach §§4.1, 4.2 and 5.1 now own at this head

An implementer of §2.15 at p = 3 is told to rebuild what the supplier in the same pull request proves, and a reader is told the supplier stops at p ≥ 5 when it does not.

The proof paragraph of §2.15 (line 905) says: "For the FW and fixed-form extensions outside the supplier's p≥5 ordinary domain, rerun its geometric construction and regulator proof with the explicitly stated replacement control and local input; those extensions remain targets of this subsection". The hypotheses paragraph of §2.15 says of the FW form "Ohta's description of ordinary cohomology at p = 3 replaces the p ≥ 5 citation", and the BeilinsonFlach contract (line 2370) says "Their p=3 and source-specific extensions remain explicit targets here". At the head the previous review read, BeilinsonFlach §4.1 had "p≥5" and §5.1 began "For p≥5"; at this head §4.1 reads "with p any prime … for p=3 prove the same differential and fractional-target comparisons from PadicFamilies §0.17 and its §§4.1–4.2", §4.2 "The target includes p=2 and p=3", and §5.1 "For every prime p and the ordinary family data constructed in §§3.2, 4.1–4.2". On the README's own instance (11a1, p = 3, K = ℚ(√−2)) the Hida family through 11a1 and the CM family of K are ordinary family data at p = 3, so BeilinsonFlach §§3.2, 4.1 and 5.1 supply the classes, the differential pairing and the three-variable law there, and §2.15 plans the same geometric construction and regulator proof a second time.

The smallest change: in the three sentences, consume BeilinsonFlach §§3.2, 4.1, 4.2 and 5.1 at p = 3 as well, and keep as targets here only what the supplier does not state: the local conditions and Euler factors at the ramified prime ℓ ∥ N of the FW form, the CM/Shapiro/critical-twist transport, and the integral CW/CGS normalization at p = 3. The Check "At p = 3 … the CW form does not apply" and the sentence of §2.16 "at p = 3 they are part of the fixed-form target of §2.15" then stay true as they are.

## C01 — The new comparison sentence of §2.16 does not say in which fractional module the two functions are compared

The sentence added at the head of §2.16 (line 936) asks that the CM function of `gap:hida-rankin-selberg-cm` agree with the specialization of BeilinsonFlach §4.2 "with … the congruence denominator … retained". The two sides have different denominators as written: the gap takes coefficients in "I_g ⊂ Frac(Λ_g) the cuspidal congruence module of the CM branch", while BeilinsonFlach §4.1 defines I_a as "the fractional image of **modular forms**" and warns against "substituting the cuspidal congruence ideal without hypotheses". Say that the equality is taken in the larger target (the modular-forms image, which contains the cuspidal one), or state the inclusion that is used. "On the common domain" would also be clearer as "for every odd p split in K, on the new cuspidal branches of BeilinsonFlach §4.1".

## N01 — Stray space in the neighbour table

The KatoEulerSystems row (line 2222) now reads "§§ 2.1–2.3"; elsewhere the README writes "§§2.1–2.3".

## Previous findings

- R01 — repaired: "the construction, denominator and interpolation formula of the CM Hida Rankin–Selberg p-adic L-function … a self-contained construction at every odd p, including p=3 and the Eisenstein weight-one CM boundary" (PadicFamilies contract, line 2301).
- R02 — repaired: "It does not consume BeilinsonFlach. The comparison with the general BeilinsonFlach function on their common domain is a target of §2.16 here"; §2.16 states it and lists BeilinsonFlach §4.2 in its needs; the neighbour-table row was reworded to match.
- C01 — repaired: "(BeilinsonFlach §2.2)" in §2.16.
- C02 — repaired: §2.20 and the BeilinsonFlach contract now cite "BeilinsonFlach §7.2"; no "LZ addendum" or "LZ §9" remains.
- C03 — repaired: Layer 2's dependencies list "BeilinsonFlach §§1.1–1.2, 3.1–3.3, 4.1–4.2, 5.1, 7.1–7.2", the union of the needs of §§2.15, 2.16 and 2.20; KatoEulerSystems §0.1 is gone from all three places.
- N01 — repaired: the former anchor of §2.15 stands before its heading, and the doubled blank lines are gone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `gap:hida-rankin-selberg-cm` as reworded | 11a1, p = 3, K = ℚ(√−2); §6.5 at p > 2; trivial character | Gap domain: odd p split in K, p = 3 named, Eisenstein weight-one boundary named. Consumers §§0.9, 1.x, 2.10, 2.11, 2.16, 6.5, 7.x need odd p only | constructor exists at p = 3 | none |
| Direction of supply of the gap | PadicFamilies ↔ BeilinsonFlach | Gap: "does not consume BeilinsonFlach". BeilinsonFlach §§4.1–4.2 need PadicFamilies §§0.7–0.18, 4.x. PadicFamilies at this head names BeilinsonFlach only as consumer | one direction | none |
| §2.16 new comparison target | common domain; both orderings; denominators | Gap: odd p, I_g cuspidal congruence module. BeilinsonFlach §4.2: every p, I_a image of modular forms. Common domain: odd p split in K; I_cusp-image ⊆ I_a | statable; ambient module unstated | C01 |
| §2.15 proof paragraph, "supplier's p≥5 ordinary domain" | 11a1, p = 3, K = ℚ(√−2) | BeilinsonFlach §4.1 "p any prime", §4.2 "includes p=2 and p=3", §5.1 "every prime p". README: rerun construction at p = 3 here | two owners at p = 3 | R01 |
| §2.20 opening, ranges "specified in BeilinsonFlach §7.2" | BeilinsonFlach §7.2 at this head | §7.2: k ≥ 0, k′ ≥ −1, (k+k′+1)/2 ≤ j ≤ k; slices with poles on {0,…,2t−2}; noble, distinct roots (§7.1) | the cited section carries the ranges | none |
| Layer 2 dependency list | needs of §§2.15, 2.16, 2.20 | §2.15: 1.1–1.2, 3.1–3.3, 5.1; §2.16: 4.1, 4.2, 5.1; §2.20: 5.1, 7.1–7.2. Union = listed set | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `c874316`.

- Source locators checked against the text: none; the changed passages add no source locator (they cite roadmap sections only).
- Seeded sample: none of the fifteen sampled sections lies in a changed passage; §6.1 is touched only through §2.16's unchanged fixed-form paragraph.
- Cross-roadmap citations resolved at this head: BeilinsonFlach §§2.2, 3.2, 4.1, 4.2, 5.1, 7.1, 7.2 and its scope and PadicFamilies contract; PadicFamilies §§0.17–0.18 mentions; KatoEulerSystems §0.1 no longer cited.
- Library declarations opened: none (`Suggested.lean` is unchanged and declares nothing).
- Layers: the change adds, removes and reorders none; §2.15 keeps its number and subject.
- Automatic checks: one form check flagged (set aside below); the rest passed. Elaboration of `TauCetiRoadmap/AutomorphicCongruences/Suggested.lean`: no error, no warning. No change outside the four folders of the pull request.
- Dependency check output: `depcheck: 48 roadmaps, 240 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request's title and description: no sentence contradicted by this folder at the head; the description's "Ordinary family targets include p=3 through PadicFamilies §0.17" is the supplier change behind R01. The other open pull request named as overlapping conflicts in the PadicFamilies folder only, not in this one.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, RankOneConverse, KatoEulerSystems (scope as in the previous review) and BeilinsonFlach at this head; shared object: the p = 3 ordinary Beilinson–Flach construction and reciprocity proof, owner BeilinsonFlach §§4.1–5.1 (R01); the CM/Shapiro specialization and the CM-function comparison have the single owner §§2.15–2.16 here.

Source independence: changed passages only; 3 changed passages read (the §2.16 comparison sentence, the reworded gap, the §2.20 range sentence), none carries a source locator or wording from a source, so none was set beside a source text this round; largest share and arrangement as in the previous review (the change adds, removes and reorders no layer).

Research link: §§2.15–2.16 and 2.20 specialize the Beilinson–Flach classes and explicit reciprocity law of Kings–Loeffler–Zerbes (2017) to CM families, as used by Castella–Wan (2020), Fouquet–Wan (2021) and Burungale–Castella–Skinner (2024) for Iwasawa main conjectures for GL₂; rests on the README's sources and KLZ17 as read.

## Not verifiable

- The ranges of BeilinsonFlach §7.2 against the Coleman-families paper it cites (LZ16): the text is not held for this roadmap; this README now cites only the supplier section, which was read.

Automatic checks set aside as false positives: the anchor line before the heading of §2.15 was flagged as leftover markup; it is the kept anchor of a retitled heading, which the rules allow.

## Source issues

- none

## For the human reviewers

- Supplier not on `main`: this revision of a roadmap on `main` names BeilinsonFlach as supplier, a roadmap added by the same pull request and absent from the merge order. The dependency check reports no problem; whether same-pull-request supply is acceptable is yours.
- Gap record: the slug `hida-rankin-selberg-cm`, whose contract this pull request rewrites, is stated in the README (as on `main`) but is not among the gaps recorded in the board's plan, and PadicFamilies at this head does not mention it.
- Not tested: LZ16 and KLZ15, cited through BeilinsonFlach, were not read; no changed passage of this folder cites them directly any more.
