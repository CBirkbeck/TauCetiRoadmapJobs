# Review of QuantumGroupsAtRootsOfUnity (pull request #10235 at c03d57d)
**Verdict:** accepted

**Summary.** An incremental re-review of the 9 lines changed since `4e93485`: the Summary, 10.3 and the route of 10.7 now say "finitely supported" `ℤ`-graded objects for `GL₂`, which is what 1.7 proves, and the earlier small correction is repaired. Accepted: no finding. One small correction (the description still says the whole change is recorded as `editorial`, while the record now classifies 1.7 and 10.3 as `strengthened`), no format note, nothing for a human to decide.

## C01 — The description says the change is recorded as `editorial`, but the record now classifies 1.7 and 10.3 as `strengthened`

The last paragraph of the description's prose reads "The fingerprints of all sections change because Milestone A and the Summary are in the opening material, and the change is recorded as `editorial`." At this head `goals/fingerprint-changes/QuantumGroupsAtRootsOfUnity-9a9f990f.toml` has 80 entries, 78 `editorial` and 2 `strengthened`: `QuantumGroupsAtRootsOfUnity.1.7` (product corrected to direct sum) and `QuantumGroupsAtRootsOfUnity.10.3` (all graded objects corrected to finitely supported ones). A reader of the description would not learn that completions recorded for those two sections do not carry over. The sentence would be right as: "…and the change is recorded as `editorial`, except for 1.7 and 10.3, whose corrected conclusions are recorded as `strengthened`." The title and the rest of the description (the paragraph on the three `GL₂` sentences included) agree with the head.

## Previous findings

The previous review raised no finding. Its one small correction:

- C01 — repaired: 10.3 now reads "the finitely supported `ℤ`-graded objects of `Rep_q(SL₂)` whose degree-`c` part has weights congruent to `c` mod `2`"; the Summary and the route of 10.7 read "parity-matched, finitely supported `ℤ`-graded objects". The repair introduced no new problem.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 10.3: `Rep_q(GL₂)` = finitely supported parity-matched `ℤ`-graded objects of `Rep_q(SL₂)` | `V = Δ(ε₁)`; `D = Δ(ε₁+ε₂)`; family `(D^⊗d)_(d∈ℤ)` | weight `(a,b)` has degree `a+b`: `V` is `Δ(ω)` in degree 1 (parity 1 ≡ 1), `D` trivial in degree 2; the family has infinite total dimension, now excluded | agrees with 1.7 bullets 1 and 4 | none |
| 10.3: `Tilt_q(GL₂)` = those with tilting components | `T(a,b)` | one degree `a+b`, component `T(a−b)`, `a−b ≡ a+b` mod 2; finite sums of these are finitely supported | holds | none |
| 10.7 route: `Hom(V^⊗n⊗D^⊗a, V^⊗m⊗D^⊗b)` | `(n,a,m,b) = (2,0,0,1)`; `(2,0,0,0)` | degrees `2 = 2`: `Hom_(SL₂)(Δ(ω)^⊗2, k)`, the cap; degrees `2 ≠ 0`: `0`, matching TemperleyLieb §8.6's `Hom((2,0),(0,0)) = 0` | holds | none |
| Summary: `Tilt_q(GL₂)` and its graded objects | same as 10.3 | Summary and 10.3 now use the same words | equal | none |

Statements the change does not touch stand as in the previous review, of `4e93485`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.7 | TemperleyLieb §8.1 | yes | yes | recognition criterion: fully faithful and every object a summand of a biproduct of images gives an equivalence from `Karoubi (Mat_ C)` |
| 10.7 | TemperleyLieb §8.2 | yes | yes | comodule categories as linear monoidal targets |
| 10.7 | TemperleyLieb §8.3 | yes | yes | twist by a monoidal involution |
| 10.7 | TemperleyLieb §8.5 | yes | yes | `δ = +2` twisted evaluation functor |
| 10.7 | TemperleyLieb §8.6 | yes | yes | TLDetCat: objects `(n, a)`, Hom nonzero only when `n + 2a = m + 2b`; the functor `Ψ` |

10.3's *Needs:* line cites sections of this roadmap only (10.1, 10.2, 1.7, 1.8, 8.1, 3.2).

- Supplier citations: 5 rows, resolved in TemperleyLieb on main (`a5b19a2`).
- Seeded sample: of the fifteen sampled targets none lies in changed text ("10.1" and "10.2" are adjacent and unchanged); the change adds or alters no source locator, so none was re-read.
- Automatic checks: all passed at this head; none set aside. Rerun: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; `sections: 0 finding(s) against 86d392c87988 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` is unchanged since `4e93485`; `lake env lean` exits 0 with 19 warnings, all `declaration uses sorry`. No declaration changed, so the signature and one-tactic probes were not repeated.
- Fingerprints: 80 transitions, 78 `editorial` and 2 `strengthened` (1.7, 10.3), each read by the check as recorded. 10.7 is `editorial`: its statement `Karoubi (Mat_ (TLDetCat k (−[2]_q))) ≌ Tilt_q(GL₂)` is unchanged and only its route quotes 10.3. In 1.7 and 10.3 a conclusion is corrected, not reworded, so `strengthened` is no remark. The other 77 change only through the opening material or a layer's Dependencies.
- Pull-request text: title and description checked against the head; one sentence out of date (C01). No heading, layer or Lean declaration removed; nothing changed outside the folder except the pull request's own fingerprint record. `core = true` is present.
- Overlaps: one other open pull request conflicts in this README (the description's shared-folder paragraph names it) and one merges cleanly; no cited id is dropped.
- Filed text: none found.

Overlap check: read TemperleyLieb, SpidersAndWebs, KacMoodyPartII and QuantumEnvelopingAlgebras; the determinant-graded Temperley–Lieb category is owned by TemperleyLieb §8.6 and cited here; nothing shared.

Source independence: changed passages only; 3 passages compared (the Summary sentence, the `GL₂` bullet of 10.3, the route of 10.7) with the 1 supplier README they cite; they cite no external source and none is shared; no layer added, removed or reordered, so the arrangement was not compared again.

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
