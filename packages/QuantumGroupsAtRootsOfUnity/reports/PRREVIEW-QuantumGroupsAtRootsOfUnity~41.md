# Review of QuantumGroupsAtRootsOfUnity (pull request #9991 at 0fc5018)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 13 changed lines since `e145b3d`. I checked the rewritten Milestone A paragraph, item by item, against the *Needs:* lines of every section of Layers 0–4 and 7–10, and resolved each section it cites on main. Every roadmap section it names exists, states what the milestone uses, and is asked for by a *Needs:* line; the new sentence on 10.4–10.7 equals the union of their *Needs:* lines. The three small corrections of the previous review that concerned this pull request are repaired, and I found no finding. There are two small corrections, none blocking: the paragraph is silent on the SchubertGeometry sections that 7.1's *Needs:* line names, and, for a separate pull request, two places in untouched text use a supplier section their *Needs:* line omits. There is no format note and nothing for a human to decide.

## C01 — The Milestone A paragraph does not say whether rank one needs the SchubertGeometry sections that 7.1's *Needs:* line names

A reader who schedules Milestone A from this paragraph and then opens 7.1 finds a supplier the paragraph does not mention: 7.1's *Needs:* line (line 1278) asks for "SchubertGeometry S3.2, S5.5–S5.6", used for Kempf vanishing at `q = 1`. The paragraph says of 7.1 only that "In rank one, 7.1 is a direct computation with `H^•_q` of `B_k(sl₂)` and needs no crystal bases" (lines 103–104), which disposes of the KacMoodyPartII sections on that line but says nothing of SchubertGeometry, while ReductiveGroups §10B, from the same line, is listed. The mathematics supports leaving it out: the direct computation is valid at every `q ∈ kˣ`, `q = 1` included, where it is `H¹(ℙ¹, O(n)) = 0` for `n ≥ −1` (dimension `max(0, −n − 1)`: `0` at `n = 0`, `1` at `n = −2`).

The smallest repair is in that sentence: "… and needs neither crystal bases nor SchubertGeometry's Kempf vanishing"; or, if the sections are meant to be scheduled, add "SchubertGeometry S3.2 and S5.5–S5.6 (7.1 at `q = 1`)" to the list. With either, the description's "completes the list of suppliers of Milestone A" is exact; as the head stands it is complete for every roadmap except this one. The edit changes the opening material again, so the fingerprint record would be regenerated with it.

## C02 — Untouched text: two sections use a supplier section their *Needs:* line omits (1.4, lines 391 and 393; 2.1, lines 712–713 and 721)

- 1.4's third bullet identifies `L(λ)` with "QuantumEnvelopingAlgebras 6.1's `L_ζ(λ)`" over a subfield of `ℂ`; neither its *Needs:* line ("1.3; Tau Ceti `TauCeti.SimpleClasses`") nor Layer 1's Dependencies lists QuantumEnvelopingAlgebras §6.1, and Milestone A's "Layers 0–4 and §§5.3 and 7.1" does not cover it either.
- 2.1's integrality route uses "the root vectors of QuantumEnvelopingAlgebras 2.2", which its *Needs:* line (§§1.2, 1.4, 3.1, 5.3) omits; Milestone A's "Layers 0–4" covers that section.

Neither passage is the pull request's; both are for a separate one.

## Previous findings

The previous review had no finding. Its small corrections:

- C01 (the list left out ReductiveGroups, QuantumGroups, ArtinAlgebras and TemperleyLieb): repaired. "It also needs ReductiveGroups §§9B, 9C, 10B and Layer 6, QuantumGroups 8.5, ArtinAlgebras §0.2 and TemperleyLieb Layers 3 and 7."
- C02 (the description's "completes the list"): repaired with C01, up to the SchubertGeometry sections of C01 above.
- C03 (no stated order with #6828): repaired. The description now says "This PR follows main and does not depend on it; if this PR merges first, that one can take the paragraph from main."
- C04 (untouched text, three places): the first is repaired by this head, "10.4–10.7 then need only Layers 1, 3, 8 and 10 here and TemperleyLieb §§8.1–8.6, with its §§3.4, 4.2 and 7.4"; the other two lie in untouched text and are C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Milestone A: QuantumEnvelopingAlgebras sections | union of Needs lines of Layers 0–4, 7–10 | needed §§0.1, 1.2, 1.4, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1; listed Layers 0–4, §§5.3, 7.1 | covered | none |
| Milestone A: KacMoodyPartII sections | Needs of 2.1, 3.1, 3.2 | needed §§0.1, 7.5; §1.2; §§1.3, 1.5; listed §§0.1, 1.2, 1.3, 1.5, 7.5 | equal | none |
| Milestone A: ReductiveGroups sections | Needs of 1.1, 1.8, 3.1, 3.2, 7.1 | needed §§9B, 9C (1.1, 1.8), 10A.2 (1.8), 10B (1.8, 3.1, 7.1), Layer 6 (3.2); listed the same | equal | none |
| Milestone A: QuantumGroups, ArtinAlgebras, TemperleyLieb | Needs of 1.1, 2.3, 8.1, 9.1, 9.7, 10.2 | needed 8.5; §0.2; Layer 7, §§7.1, 7.2, Layers 3 and 7; listed 8.5, §0.2, Layers 3 and 7 | covered | none |
| "10.4–10.7 then need only Layers 1, 3, 8 and 10 here …" | Needs of 10.4, 10.5, 10.6, 10.7 | own: 1.6, 1.7, 1.8; 3.2; 8.2, 8.4; 10.2–10.5 → Layers 1, 3, 8, 10. TemperleyLieb: 3.4, 4.2, 7.4, 8.1–8.6 | equal on both sides | none |
| "7.1 … needs no crystal bases" in rank one; SchubertGeometry | 7.1 Needs; `SL₂`, `q = 1` | Needs: KacMoodyPartII §§2.2, 3.2, 5.5, 6.4; SchubertGeometry S3.2, S5.5–S5.6. `dim H¹(ℙ¹, O(n)) = max(0, −n−1)`: 0 at `n = 0`, 1 at `n = −2` | claim true; SchubertGeometry unmentioned | C01 |
| 7.1 Check cited by the paragraph: one string for `SL₂` | `λ = nω`, `n = 1`, `k = 1` | `E^(1)F^(1)v_λ = [1]v_λ = F^(0)v_λ` | agrees with `E^(k)F^(n)v_λ = F^(n−k)v_λ` | none |
| Layer 3 at `q = ±1` needs ReductiveGroups (now listed) | `SL₂`, `V(ω) ⊗ V(ω)` | Casimir ratio `q^((3ω,3ω) − (ω,ω)) = q⁴`: 1 at `q = ±1`, so KacMoodyPartII §1.3's route does not separate | ReductiveGroups Layer 6 needed, listed | none |
| C02: 1.4 and 2.1 Needs lines | bullets at lines 391, 712 | QuantumEnvelopingAlgebras §6.1 used, absent from line 393; §2.2 used, absent from line 721 | omissions in untouched text | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Milestone A | QuantumEnvelopingAlgebras Layers 0–4 | yes | yes | 0.1, 1.2, 1.4, 2.1, 2.3, 3.1–3.3, 4.1, 4.2 all present |
| Milestone A | QuantumEnvelopingAlgebras §§5.3, 7.1 | yes | yes | modified algebra and sign comparison; contraction and weight laws |
| Milestone A | KacMoodyPartII §§0.1, 1.2, 1.3, 1.5, 7.5 | yes | yes | Kashiwara's generators; `V(λ)`; complete reducibility; signed modules; quasi-R-matrix |
| Milestone A | ReductiveGroups §§9B, 9C, 10A.2, 10B | yes | yes | pinned groups; distributions; integration equivalence; induction, Weyl modules |
| Milestone A | ReductiveGroups Layer 6 | yes | yes | reductive and semisimple groups (linear reductivity, used by 3.2) |
| Milestone A | QuantumGroups 8.5 | yes | yes | tensor, dual and Clebsch–Gordan theory with the pivotal traces |
| Milestone A | ArtinAlgebras §0.2 | yes | yes | Krull–Schmidt categories; the roadmap is nested under RepresentationTheory |
| Milestone A | TemperleyLieb Layers 3 and 7 | yes | yes | the linear category; the Karoubi envelope and quotients |
| Milestone A | TemperleyLieb §§3.4, 4.2, 7.4, 8.1–8.6 | yes | yes | all nine headings present on main |

- Cross-roadmap citations: 22 section or layer ids in the changed paragraph, each resolved on main (`b137f3d`); the *Needs:* lines of all 50 sections of Layers 0–4 and 7–10 read against it.
- Automatic checks: all passed. Dependency check: `depcheck: 166 roadmaps, 1163 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e145b3d16013 (CYCLE, UNRESOLVED and HELD block)`. Outside the folder only the pull request's own fingerprint record changes.
- Elaboration of `Suggested.lean`, which the pull request leaves unchanged: exit 0, 19 warnings, all `declaration uses sorry`. No declaration changed, so no signature comparison or one-tactic probe was owed.
- Fingerprints: 80 units recorded `editorial`, all read so by the check. Only lines 99–106 change, above the first layer heading; no unit's own text, hypothesis or conclusion changes. The kind is right.
- Record: the README at the merge base and at this head have the same 11 layers; no heading or Lean declaration removed or added. `metadata.toml` has `core = true`.
- Seeded sample: no sampled target lies in changed or affected text; the change adds no locator and alters no section. The README flags no unverified locator.
- Title and description: each bullet of the description checked against the *Needs:* line it names; all hold, and the order with #6828 is stated. See C01 for "completes".
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; the change adds no object, and nothing is shared. #6828 conflicts in this README on the same paragraph, and the description states the order (this one follows main); #6810 merges cleanly.

Source independence: changed passages only. One passage (the Milestone A paragraph) compared with no source: it cites roadmap sections only and has no counterpart in any source. The largest share was not recomputed, since no locator changed; the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 8–9 are the tilting-module construction of fusion categories of Andersen 1992 and Andersen–Paradowski 1995, with Sawin 2006's bound. Layer 7 is Andersen 2003's strong linkage principle. This rests on the README's Summary and References.

Scope: mainstream mathematics — headline targets stated in Andersen, Comm. Math. Phys. 149 (1992); Sawin, J. Knot Theory Ramifications 15 (2006); Andersen, J. Algebra 260 (2003), these three venues verified by Crossref DOI records; also Andersen–Paradowski, Comm. Math. Phys. 169 (1995) and Lusztig, Birkhäuser 1993. The change adds no target.

## Not verifiable

- none

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
