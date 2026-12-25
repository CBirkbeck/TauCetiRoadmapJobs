# Review of SchemeAndStackFoundations (pull request #7685 at 0eaa575)
**Verdict:** accepted

**Summary.** An incremental re-review of the 21 lines changed since `2ce376f`, and of the pull request's title and description against this head. The four repairs to the mathematics (the comparison of `ω_f` with §2.20, explicit Godement cofaces and the non-abelian cocycle and coboundary formulas, the point-system sentence, and §2.29(b) in every dimension) are correct as written; I recomputed each. No findings: accepted, with one small correction (the description's list of colliding section ids is now short by three pull requests) and two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description counts five pull requests that add sections under the same ids of this README; at their present heads there are eight, and §§2.27 and 2.28 now collide too

The description says "Five other open pull requests append differently titled sections under some of the same ids of SchemeAndStackFoundations" and names #4629, #7690, #7710, #7673 and #8015. Read at their heads, three more do:

- #8224 adds §2.26 "Layers of modules flat along a multiple divisor";
- #8268 adds §0.32 "Frobenius through a thickening", §2.26 "General position and covers by unit loci" and §2.27 "Generation along thickenings";
- #8864 adds §2.26 "The split low-degree Leray sequence", §2.27 "Cohomology of henselian local rings with arbitrary coefficients" and §2.28 "Torsion of cohomology above the non-torsion locus".

So the paragraph's account of Layer 2 (only §2.26 shared) no longer holds: §2.27, which RankGapsOnThickCrosses cites most, is also claimed by #8268 and #8864, and §2.28 by #8864. The rule the paragraph states (the later to merge renumbers) is right and covers them; would change "Five" to "Eight" and add the three pull requests with their sections to the lists for Layer 0 and Layer 2.

## N01 — `## Downstream consumers` still does not name RankGapsOnThickCrosses, which uses all seven new sections

For example: "RankGapsOnThickCrosses uses §§0.32–0.34 and 2.26–2.29: direct images, Frobenius on thickenings, Godement cochains on the étale site and Euler characteristics on thickenings."

## N02 — `GL_I(O_X)` in *etaleGodement_groups* (§2.27) is notation this README defines nowhere

It is the consumer's index-set notation. `GL_n(O_X)`, or "the general linear group on a finite index set `I`", reads without the consumer.

## Previous findings

The previous report had no findings; its small corrections and format notes are accounted for here.

- C01 — partly repaired: the description now lists the colliding ids of five pull requests and the renumbering rule; three further pull requests collide at their present heads (C01 above).
- C02 — repaired: "For `Y` noetherian, `ω_f` is §2.20's relative dualising module *relativeDualizingModule* in relative dimension 0; this section states the duality over any base and without the derived category."
- C03 — repaired: (b) now reads "on `X` proper over a field `k`, an injective morphism `A → B` of coherent modules whose cokernel has finite support"; (c) keeps `dim X ≤ 1` where it is needed.
- C04 — repaired: "The first four statements (resolution, acyclicity, cohomology and local triviality of 1-cocycles) hold for `G′ = ∏_{p ∈ P′}`."
- C05 — repaired: "The same formulas define `G(𝒢)`, `η` and the cofaces for a sheaf of sets or of groups"; a 1-cocycle is `g` in `G²(𝒢)` with `d¹g = d⁰g · d²g`, a coboundary `d⁰h · (d¹h)⁻¹`.
- N01 — not repaired: `## Downstream consumers` has no sentence for RankGapsOnThickCrosses (N01 above).
- N02 — not repaired: "for instance `GL_I(O_X)` or `𝔾_m`" (N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.32 comparison of `ω_f` with §2.20 | `Y = Spec k`, `X = Spec k[s,t]/(s,t)²`; `f = id`; §2.20's hypotheses for finite flat `f` | `f^!k = Hom_k(A, k)` in degree 0, dimension 3, 2 generators on both sides; `O_X` both sides; fibres artinian, so Cohen–Macaulay of pure dimension `d = 0` | holds | none |
| §2.27 cofaces `d^i = G^i(η_{G^{n−i}(F)})` | `n = 0, 1, 2`; `X = Spec k` separably closed, system `{id}` | 1, 2, 3 maps (`η_F`; `η_{GF}`, `G(η_F)`); `G(η_F)∘η_F = η_{GF}∘η_F` by naturality; all `d^i = id`, alternating sums `0, id, 0`, as Check 2 says | holds | none |
| §2.27 *etaleGodement_groups*, cocycle and coboundary | `g = d⁰h·(d¹h)⁻¹`; abelian `𝒢`; stalk contraction `s` (`s d⁰ = id`, `s d^i = d^{i−1} s`) | `d⁰g·d²g = d⁰d⁰h·(d¹d¹h)⁻¹ = d¹g`; reduces to `d⁰g − d¹g + d²g = 0`; applying `s`: `g = d⁰(sg)·(d¹(sg))⁻¹` | holds; the two formulas are consistent with each other and with the route | none |
| §2.27 *etaleGodement_pointSystem* | one point per residue field, `f : Spec k(t^{1/3}) → Spec k`, `k = 𝔽₃(t)^sep` | `f ∘ q ∉ P′`, so functoriality (fifth bullet) is rightly excluded; bullets 1–4 are those named | holds | none |
| §2.29(b) without `dim X ≤ 1` | `ℙ²`, `I_Z ⊂ O` for `Z` two reduced points; `ℙ¹`, `O(−2) ⊂ O`; `A = B` | `1 − (−1) = 2 = h⁰(O_Z)`; `1 − (−1) = 2`; `0 = 0` | holds in every dimension | none |
| §2.29(c) after the change to (b) | `dim X ≤ 1`, `A` a vector bundle | cokernel supported on a proper closed subset of a curve, so finite; (b) applies | holds | none |

The rows for untouched statements stand as in the previous review, of `2ce376f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.32 | §§0.2, 0.4 (own); §2.20 in prose, outside its *Needs:* line | yes | yes: `relativeDualizingModule f d hd hCM = H^{−d}(f^! O_Y)`, `Y` Noetherian | no other roadmap cited; a comparison remark, not a need |
| §2.27 | §§0.12, 2.1, 2.5, 2.15, 2.26 (own) | yes | yes | *Needs:* line unchanged |
| §2.29 | §§2.5, 2.6 (own) | yes | yes | *Needs:* line unchanged |

- Changed passages: 4 (one in §0.32, two in §2.27, one in §2.29), all read at the head; no statement, section, target, source or *Needs:* line added or removed; no Lean declaration touched.
- Consumer side: RankGapsOnThickCrosses cites §2.29 only through (c) and for "injections with cokernel of finite support", and §2.27 for local triviality of 1-cocycles of `GL_I`; all still covered, (b) now more generally.
- Seeded sample: none of the 15 sampled targets lies in the changed passages (§0.33, the one sampled target among the pull request's sections, is unchanged since `2ce376f` and has its row in the previous review).
- Other pull requests' heads read for C01: 8 (#4629, #7690, #7710, #7673, #8015, #8224, #8268, #8864), their §§0.32–0.34 and 2.26–2.28 headings.
- Automatic checks, rerun: `depcheck: 130 roadmaps, 638 edges, 0 problem(s)`; `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD block)`. `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` elaborates with exit 0 and `sorry` warnings only. No unit's fingerprint changes; no file outside the pull request's four folders changes.
- Title and description against the head: the title, the summary block and the prose describe the change (a new roadmap with supplier additions; SchemeAndStackFoundations §§0.32–0.34 and 2.26–2.29, 341 insertions, no deletion, no Lean change); the one sentence the heads contradict is C01.
- Filed text: none found.

Overlap check: read PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII (the lists by vocabulary; the list by results is empty); nothing shared by the changed passages. Inside this README, `ω_f` of §0.32 and §2.20's dualising module are now identified by the sentence the change adds.

Source independence: 4 passages compared, changed passages only; they add no source locator and were set beside §2.20 of this README and the Stacks text at tag 03PO already cited by §2.27, none shared; largest share stacks-project, 5 of 5 locators of the pull request's sections; arrangement not compared, no layer added, removed or reordered.

Research link: the sections are scheme and étale foundations (integral direct images, Godement resolutions, Frobenius on thickenings) that RankGapsOnThickCrosses uses for its cochain model of twisted bundles, which through a proposed continuation serves Tate's conjecture for divisors on surfaces over finite fields; rests on the consumer's README and this README's Summary.

Scope: mainstream mathematics — standard scheme theory and étale cohomology; Stacks tags 03PO, 04HX, 04C2, 04FZ, 03QP read in the Stacks project book, which follows EGA and SGA 4 (Springer LNM 269, 270, 305, 1972–73); no statement is the pull request author's own.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
