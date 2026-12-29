# Review of QuasiHopfAlgebrasAndTwists (pull request #5469 at d99c949)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `0497947`. The change replaces the inline class-equation proof of the order bound in §4.4 by a citation of FiniteGroupConjugacyAndCentralizers §0.1, a roadmap this pull request adds, and lists that supplier; the cited section was read and states the bound §4.4 uses, the arithmetic was recomputed, and the statements of §4.4 are unchanged. Accepted with no finding, one small correction and no format note; two questions are left to the human reviewers.

## C01 — At α=1 the bound of §4.4 is sharper than the one HopfBraidingAndDoubles states, and the sections it points to state no bound

In §4.4 (`README.md` line 548) the sentence "At α=1 this is the bound for the ordinary double D(kG) of HopfBraidingAndDoubles §§3.1–3.2" sends a reader to two sections that construct the double and state no order bound. At this head the bound for the untwisted double is HopfBraidingAndDoubles §3.7, `r(G)≤R ⇒ |G|≤R^(2^(R−1))`, obtained from `k(G)≤r(G)`; §4.4 uses `r_α≥2k(G)−1` and gets `Q^(2^(Q−1))` with `Q=⌊(R+1)/2⌋≤R`. At R=3 the two give 4 and 81. Nothing stated is false, since the smaller bound implies the larger.

The sentence would be exact as: "At α=1 this bounds the groups of the ordinary double D(kG) of HopfBraidingAndDoubles §§3.1–3.2 and implies the bound `R^(2^(R−1))` of HopfBraidingAndDoubles §3.7."

## Previous findings

The previous report (pull request #5372 at `8ad0fc3`) had no finding, no small correction and no format note open; nothing to repair.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4: `r_α≥2k(G)−1` | trivial group; ℤ/2, α=1; S₃, α=1 | trivial: 1≥1. ℤ/2: r=4≥3. S₃: centralizers S₃, C₃, C₂ give 3+3+2=8≥5. Identity is b_a-regular, so each other class gives ≥1 | holds |
| 4.4: `r_α≤R ⇒ k(G)≤Q`, `Q=⌊(R+1)/2⌋` | R=1,2,3,8 | 2k−1≤R gives k≤(R+1)/2: Q=1,1,2,4. R=2: only trivial group (ℤ/2 has r=4). R=8: S₃ has k=3≤4 | holds |
| 4.4: `|G|≤Q^(2^(Q−1))` from supplier §0.1 at K=Q | Q=1,2,4; K≥1 needs R≥1 | Q=1: 1. Q=2: 4, and k≤2 gives ℤ/1, ℤ/2. Q=4: 4^8=65536≥|S₃|. R≥1 gives Q≥1; R=0 excluded in the text | holds |
| Supplier §0.1: `k(G)≤K ⇒ |G|≤K^(2^(K−1))` | induction step; k=1; S₃; Q₈ | d₁≤k; P_j≤k^(2^(j−1)−1), so d_j≤(k−j+1)P_j≤k^(2^(j−1)). k=1: 1. S₃: 1/6+1/3+1/2=1, 6≤81. Q₈: k=5, 8≤5^16 | holds |
| 4.4, finiteness statement with `1≤n≤Q^(2^(Q−1))` | same bound before and after the change | base text: `|G|≤Q^(2^(Q−1))`, same Q; head: same; only the proof's owner moved | unchanged |
| C01: α=1 comparison | R=3; R=1 | 4.4: Q=2, bound 4. HopfBraidingAndDoubles §3.7: 3^4=81. R=1: both 1 | 4.4 sharper; not the same bound |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | FiniteGroupConjugacyAndCentralizers §0.1 | added by this pull request, heading "0.1 The class-number order bound and finiteness" | yes: `k(G)≤K ⇒ |G|≤K^(2^(K−1))` for every K≥1, every finite G | its consumer lines name this roadmap and §0.1 |
| 4.4 | CohomologyOfGroups §6.1 | on main, "6.1 Normalized cochains and the extension filtration" | yes: normalized cochains | citation unchanged; the line it stands on was edited |

- Source locators checked against the text: 1 in the sampled section 4.4 ([CGR] Theorem 4, printed p. 27: `cgr` line 1181, printed foot 27). The changed sentences cite no source.
- Library declarations opened at the pin: `groupCohomology.natCard_nsmul_eq_zero` (Tau Ceti `RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`), and the two Mathlib declarations the supplier's §0.1 needs, `sum_conjClasses_card_eq_card` (`GroupTheory/ClassEquation.lean`) and `MulAction.card_orbit_mul_card_stabilizer_eq_card_group` (`GroupTheory/GroupAction/Quotient.lean`).
- Cross-roadmap citations resolved: 2 (the table above); the tool lists no citation or Lean name found nowhere.
- Record: against the merge base, 0 headings removed, 1 added (the supplier subsection); 0 layers removed or retitled; 0 Lean declarations removed, added or restated. Outside the folder the pull request changes only its own two other roadmap folders and its fingerprint record.
- Dependency check: `depcheck: 170 roadmaps, 1171 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04979471e136 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (lines 77 and 86). No Lean change, so no padding probe and no signature comparison were due.
- Fingerprints: unit 4.4 recorded `editorial`, and read so by the check. Base and head compared: same hypotheses, same bound `Q^(2^(Q−1))`, same finite family and coverage statement; the proof of the bound is now a cited supplier section rather than an inline argument, and no result the unit rested on is lost. The kind stands.
- Pull request text: the paragraph on this roadmap ("§4.4 now applies the shared class-number order bound of FiniteGroupConjugacyAndCentralizers §0.1 instead of re-deriving it. Its statements are unchanged.") and the fingerprint paragraph agree with the head; the added supplier is named.
- Filed text: none found.

Overlap check: read HopfBraidingAndDoubles (this head), FiniteGroupConjugacyAndCentralizers (this head), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; the class-number order bound is owned by FiniteGroupConjugacyAndCentralizers §0.1 and cited by both §4.4 here and HopfBraidingAndDoubles §3.7; the twisted family stays here (HopfBraidingAndDoubles says so in its ownership paragraph). Another open pull request touches this roadmap and merges cleanly with this one.

Source independence: changed passages only; 3 changed passages (the bound paragraph of 4.4, its needs line, the supplier subsection) compared with 1 source ([CGR] §5.3), none shared; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), the congruence property of Dong–Lin–Ng (2015). Rests on the README's sources and the texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources: Etingof–Gelaki–Nikshych–Ostrik, AMS Mathematical Surveys and Monographs 205 (2015), read from its title pages; Kassel, Springer (1995), and Dong–Lin–Ng, Algebra & Number Theory 9 (2015), venues as the README gives them; Coste–Gannon–Ruelle and Majid read as arXiv texts.

## Filed text

Filed text: none found.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, all in untouched text) could not be read; its numbers, pages and wording were not compared.
- Scope: the roadmap's generated `STATUS.md` (lines 17 and 35) and `PROGRESS.md` (line 12) still describe the class-equation bound as §4.4's own remaining work, with library pieces credited to it; after this change that bound belongs to FiniteGroupConjugacyAndCentralizers §0.1. Whether the record of those pieces moves with it is yours to decide.
