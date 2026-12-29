# Review of QuantumGroupsAtRootsOfUnity (pull request #9991 at 12214f4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `e145b3d`. I checked the rewritten Milestone A sentence against the *Needs:* lines of every section of Layers 0–4 and 7–10. Each QuantumEnvelopingAlgebras and KacMoodyPartII section that it adds exists on main and states what the milestone uses. The chain from 2.1 through KacMoodyPartII §7.5 reaches no crystal-basis section. The change repairs the small correction of the previous review, and I found no finding. There are four small corrections, none blocking. The sentence still leaves out the milestone's other suppliers (ReductiveGroups, QuantumGroups, ArtinAlgebras, TemperleyLieb), and the description overstates it as complete. The description does not say how this pull request is ordered with #6828, which changes the same lines. The fourth correction is for a separate pull request: three places in untouched text miss a supplier section they use. There is no format note and nothing for a human to decide.

## C01 — Milestone A's list is now complete for QuantumEnvelopingAlgebras and KacMoodyPartII, but still leaves out other roadmaps its sections need

The sentence this pull request rewrites ("How to read the build", lines 99–102) is the list a reader schedules Milestone A from. It names QuantumEnvelopingAlgebras, KacMoodyPartII, and ReductiveGroups §10A.2 through 1.8. The *Needs:* lines of the milestone's sections also ask for:

- ReductiveGroups §§9B and 9C (1.1, 1.8), §10B (1.8, 3.1, 7.1) and Layer 6 (3.2). Layer 3 at `q = ±1` in characteristic 0 goes through the classical theory, since KacMoodyPartII §1.3's route needs `q` not a root of unity; the "for Layer 3" clause covers only the generic case.
- QuantumGroups 8.5 (1.1, 2.3).
- ArtinAlgebras §0.2 (8.1, 9.1).
- TemperleyLieb Layers 3 and 7 (9.1, 9.7, 10.2).

Several of these are partial on main by their STATUS files (TemperleyLieb Layers 3 and 7; ReductiveGroups Layers 6, 9 and 10). So someone scheduling from the sentence would still find Layers 3, 9 and 10 waiting.

The smallest repair is one more clause: "…, and ReductiveGroups §§9B, 9C, 10B and Layer 6, QuantumGroups 8.5, ArtinAlgebras §0.2 and TemperleyLieb Layers 3 and 7". If the sentence is meant to list only the quantum-group suppliers, it could say so instead. Either edit changes the opening material again, so the pull request's fingerprint record would be regenerated with it.

## C02 — The description says the pull request "completes the list of suppliers of Milestone A"; it completes the QuantumEnvelopingAlgebras and KacMoodyPartII part of it

The other suppliers listed under C01 are still missing at this head. The sentence is right as written once C01 is applied. Otherwise it would read: "This PR completes the QuantumEnvelopingAlgebras and KacMoodyPartII sections in the list of suppliers of Milestone A".

## C03 — The description does not say how this pull request is ordered with #6828, whose head rewrites the same Milestone A sentence

At its head, #6828 (Deligne envelopes, bounded tensor homotopy and quantum comparison roadmaps) carries an older form of this sentence. It ends the QuantumEnvelopingAlgebras clause at "for `q = ±1`." with no KacMoodyPartII clause (its README, line 98). It conflicts with this head in `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/README.md`. One of the two is rebased on the other before either merges. One sentence in the description saying which would settle it, for instance that #6828 is rebased on this one, which follows main.

## C04 — Untouched text: three places omit a supplier section that their own text uses ("How to read the build", lines 103–104; 1.4, line 391; 2.1, line 719)

- "10.4–10.7 then need only 10.2, 10.3, 1.8 and TemperleyLieb's evaluation functors (its §§8.4–8.6)": the *Needs:* lines of 10.4–10.7 also ask for TemperleyLieb §§3.4, 4.2, 7.4 and 8.1–8.3, and Layer 10's Dependencies (line 2048) name §§8.1–8.6. A correct version would read "TemperleyLieb §§8.1–8.6, with its §§3.4, 4.2 and 7.4".
- 1.4's third bullet identifies `L(λ)` with QuantumEnvelopingAlgebras 6.1's `L_ζ(λ)` over a subfield of `ℂ`. Neither its *Needs:* line nor Layer 1's Dependencies lists QuantumEnvelopingAlgebras §6.1. That section is also outside the milestone's list, which would need it beside §§5.3 and 7.1.
- 2.1's integrality route uses the root vectors of QuantumEnvelopingAlgebras 2.2, which its *Needs:* line and Layer 2's Dependencies omit. The milestone's "Layers 0–4" already covers that section.

None of this text is the pull request's. It is for a separate one.

## Previous findings

- The previous review had no finding. Its one small correction, C01, said that Milestone A's list of QuantumEnvelopingAlgebras layers omitted §§2.1, 2.3, 5.3 (the modified algebra) and 7.1. It is repaired: "This needs QuantumEnvelopingAlgebras Layers 0–4 and §§5.3 and 7.1 in rank one only (5.3 for `U̇_A` and, at `q = ±1`, for the sign comparison)". The change also adds the KacMoodyPartII sections that Layers 2 and 3 cite.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed sentence: QuantumEnvelopingAlgebras sections Milestone A needs | union of the Needs lines of Layers 0–4 and 7–10 | needed: QEA §§0.1, 1.2, 1.4, 2.1, 2.3, 3.1–3.3, 4.1, 4.2, 5.3, 7.1; listed: Layers 0–4, §§5.3, 7.1 | every Needs-line item covered | none |
| Changed sentence: KacMoodyPartII sections | Needs of 2.1, 3.1, 3.2 (7.1 general only) | needed §§0.1, 7.5 (2.1); §1.2 (3.1); §§1.3, 1.5 (3.2); listed §§0.1, 1.2, 1.3, 1.5, 7.5 | equal | none |
| 2.1 vs KacMoodyPartII §7.5: `Θ` is the inverse of Lusztig's | `U_q(sl₂)`, degree `α` | §7.5: `Θ^L_α = −(v − v⁻¹)F ⊗ E`; 2.1: `(ψ ⊗ ψ)` gives `+(v − v⁻¹)F ⊗ E`; degree-`α` part of `ΘΘ^L` is `0` | inverse to first order, as Conventions say | none |
| "uses no crystal bases" (2.1 via §7.5) | Needs closure in KacMoodyPartII | §7.5 → §§0.1, 7.3; §7.3 → §§0.1, 1.1, 1.2; §1.2 → §1.1; no Layer 2–5 section | holds | none |
| Layer 3 via KacMoodyPartII §1.3 (generic `q`) | `SL₂`, `V(ω) ⊗ V(ω)` | `(3ω,3ω) − (ω,ω) = 9/2 − 1/2 = 4`; Casimir ratio `q⁴`: `≠ 1` for `q` not a root of unity, `= 1` at `q = ±1` | separates for generic `q`; fails at `q = ±1` | C01 (ReductiveGroups needed there) |
| QEA 5.3 sign comparison used "at `q = ±1`" (1.6) | `SL₂`, `[E,F]1_λ`, `⟨λ,h⟩ = n` | source `[n]_(−q) = (−1)^(n−1)[n]_q`; target: `Ψ(EF1_λ) = (−1)^(n−2)(−1)EF1_λ`, `Ψ(FE1_λ) = (−1)(−1)^n FE1_λ`, both `(−1)^(n−1)` | relation preserved; `n = 2`: `−[2]_q` | none |
| QEA 7.1 weight laws (1.1) | counit module; `μ = ω`, `y = h`, `n = 1` | `[0 choose n]_ζ = 0` for `n ≥ 1`; `[1 choose 1]_ζ = 1` | as 1.1 imposes | none |
| C01: other suppliers of Milestone A | Needs of 1.1, 1.8, 2.3, 3.1, 3.2, 8.1, 9.1, 9.7, 10.2 | ReductiveGroups §§9B, 9C, 10B, Layer 6; QuantumGroups 8.5; ArtinAlgebras §0.2; TemperleyLieb Layers 3, 7; none listed | list incomplete | C01, C02 |
| C04: "10.4–10.7 then need only …" | Needs of 10.4 to 10.7 | TemperleyLieb §§3.4, 4.2, 7.4, 8.1–8.6 needed; §§8.4–8.6 stated | `need only` too narrow | C04 |
| C04: 1.4 and 2.1 Needs lines | the bullets at lines 389, 711 | QEA §6.1 used (absent from line 391); QEA §2.2 used (absent from line 719) | omissions | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Milestone A | QuantumEnvelopingAlgebras Layers 0–4 | yes | yes | holds 0.1, 1.2, 1.4, 2.1, 2.3, 3.1–3.3, 4.1, 4.2 |
| Milestone A | QuantumEnvelopingAlgebras §5.3 | yes | yes | modified algebra over `A`, sign isomorphism `Ψ` for `v ↦ −v` |
| Milestone A | QuantumEnvelopingAlgebras §7.1 | yes | yes | weight laws of type-1 modules (odd nondivisible order there) |
| Milestone A | ReductiveGroups §10A.2 | yes | yes | integration equivalence; text unchanged by the pull request |
| Milestone A | KacMoodyPartII §0.1 | yes | yes | Kashiwara's generators, `ψ`, used by 2.1 |
| Milestone A | KacMoodyPartII §1.2 | yes | yes | `V(λ)` unique and simple |
| Milestone A | KacMoodyPartII §1.3 | yes | yes | complete reducibility of `O_int`, `q` not a root of unity |
| Milestone A | KacMoodyPartII §1.5 | yes | yes | signed modules in finite type |
| Milestone A | KacMoodyPartII §7.5 | yes | yes | quasi-R-matrix with `Θ_(αᵢ) = −(vᵢ − vᵢ⁻¹)Fᵢ ⊗ Eᵢ` |

- Cross-roadmap citations: 9 in the changed sentence, resolved on main at `a9661a8`. I also read the *Needs:* lines of every section of Layers 0–4 and 7–10, and the Needs closure of KacMoodyPartII §7.5.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against e145b3d16013 (CYCLE, UNRESOLVED and HELD block)`. Outside the folder, only the pull request's own fingerprint record changes.
- Elaboration of `Suggested.lean`, which the pull request leaves unchanged: exit 0, 19 warnings, all `declaration uses sorry`.
- Fingerprints: 80 units are recorded `editorial` and read so. Only lines 99–102 change, which lie above the first layer heading; no unit's own text changes. The kind is right.
- Record: the README at the merge base and at this head have the same 11 layers. No heading or Lean declaration is removed or added. `metadata.toml` has `core = true`.
- Seeded sample: no sampled target lies in changed or affected text. The change adds no locator and alters no section. The Needs lines of 1.8, 2.1, 7.1 and 10.2–10.5 were read against the changed sentence. The README flags no unverified locator.
- Title and description: checked against this head; see C02 and C03. The other sentences are accurate, including the section-by-section list of what Layers 1 to 3 need, and "No section changes".
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; the change adds no object, and nothing is shared. KacMoodyPartII owns `V(λ)`, complete reducibility, the signed modules and `Θ`. QuantumEnvelopingAlgebras owns `U̇_A` and the sign comparison. This roadmap cites both.

Source independence: changed passages only. One passage (the Milestone A sentence) was compared with no source, because it cites roadmap sections only and has no counterpart in any source. The largest share was not recomputed, since no locator changed. The arrangement was not compared, since no layer is added, removed or reordered.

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
