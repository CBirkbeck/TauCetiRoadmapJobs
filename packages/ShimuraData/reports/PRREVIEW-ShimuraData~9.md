# Review of ShimuraData (pull request #4856 at 49e29ba)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `e010cdd`: the definition of the vertex set `S` in §4.12, its source line and *Needs:* line, the two list lines that follow from them, and four places where "AA" is now written out as AdelicAlgebraicGroups. The previous review had no finding; its three small corrections on §4.12 are repaired, and the new definition of `S` was recomputed type by type and read against Deligne 1.3.6–1.3.8, Table 2.3.8 and Remark 2.3.11. No finding; two small corrections and two format notes, all on untouched text and none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: README §3.19, `boundedNormHodgeClasses` (line 694), still names no route or supplier

Raised by the earlier reviews and unchanged: the theorem of Cattani–Deligne–Kaplan is "not derived in this section", and its inputs (the nilpotent-orbit results of ShimuraVarieties §§3.5b.1–3.5b.2, GAGA, a normal-crossings compactification) are not listed. For a separate pull request.

## C02 — Untouched text: §§5.19–5.21 cite "LocalFieldsRamification, Layer 0 (local fields and their finite extensions)", but that layer is "complements on the native carriers" and does not extend the valuation to an algebraic closure

A reader who opens the cited layer finds the unit filtration of `ℚ_p`, a norm inclusion and the dyadic square-class count (§§0.1–0.3). Finite extensions with the normalized valuation and `v_K(ℓ)=e` are in that roadmap's Conventions and §0.3, which covers the ramification index; the extension of `v` to `ℚ̄_ℓ` that §§5.19–5.21 use is stated nowhere in it. The pinned Mathlib has the unique extension of the norm to algebraic extensions (`spectralNorm`, `spectralNorm_unique_of_finiteDimensional_normal`, in `Mathlib/Analysis/Normed/Unbundled/SpectralNorm.lean`).

The *Needs:* lines of §§5.19–5.21 (lines 1510, 1528, 1552), the Layer 5 Dependencies and the supplier contract (line 1635) would cite LocalFieldsRamification's Conventions and §0.3 for the normalized valuation and ramification index, and Mathlib's `spectralNorm` for the extension to the algebraic closure. No stated result changes.

## N01 — Untouched text: "How to read the build" (line 21) places §§4.10–4.11 but not §3.19 or §§4.12–4.13

A clause such as "§4.12 follows §§4.7 and 4.10, and §4.13 follows §4.12" would complete the guide.

## N02 — Untouched text: in Scope and ownership (line 1570), "uniqueness (§4.12)" means ShimuraVarieties §4.12, and this README has a §4.12 of its own

Writing "ShimuraVarieties §4.12" there would prevent the misreading.

## Previous findings

The previous report (of `e010cdd`) had no finding (R); its small corrections and format notes, at this head:

- C01 (locator for the set `S` of type `A`) — repaired: the source line of §4.12 now adds "and Remark 2.3.11, pp.273–274, for the set `S` of type `A`".
- C02 (`S` defined by a table's typography; `D₄` under-determined) — repaired: "satisfy `⟨μ_v,ϖ_s+τ(ϖ_s)⟩=1`" with Deligne (1.3.6.1), and for `n=4` "the unique extremity of `D_v` outside the `Gal(ℚ̄/ℚ)`-orbit of the special vertices".
- C03 (no supplier for the Dynkin diagram and its Galois action) — repaired: *Needs:* now lists "ReductiveGroups, Layer 7 (root data, bases and Weyl groups, and the absolute root datum with its Galois action …)"; the Layer 4 Dependencies and the supplier contract follow.
- C04 (the description's paragraph on sources) — not checked again: the description as quoted to this review is cut off before its paragraph on sources (see Not verifiable).
- C05, N01, N02 (untouched text) — not repaired: repeated above as C01, N01, N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §4.12, `S` by `⟨μ_v,ϖ_s+τ(ϖ_s)⟩=1`, type `B_n` | special vertex `α₁`, `τ=1` | coefficient of `α₁`: `ϖ₁` 1 (sum 2), `ϖ_n` ½ (sum 1); `S` = spin vertex | agrees with Deligne 1.3.9 |
| same, type `C_n` | special vertex `α_n`, `τ=1` | coefficient of `α_n` in `ϖ_i` is `i/2`; sum `i`; equals 1 only for `i=1` | `S` = first vertex |
| same, type `D^ℝ_n` | special vertex `α₁` | `ϖ₁`: 1 (sum 2); `ϖ_{n−1}`, `ϖ_n`: ½ each, sum 1 whether `τ` swaps them or not | `S` = both spin vertices |
| same formula on `D^ℍ_n` (handled separately) | special `α_n` | `ϖ₁`: ½+½=1; `ϖ_{n−1}`: `(n−2)/4`, with `τ`: sum `(n−1)/2` (n odd), `(n−2)/2` (n even); 1 only for `n=3,4` | "first vertex" consistent, `n≥5` |
| §4.12, `D₄` clause | orbit of special vertices meets each `D_v` in 1 or 2 extremities | 1: two extremities remain, each coefficient ½, sum 1, Galois-stable: `D^ℝ_4`; 2: one remains, in no orbit of a failing vertex: unique | determined; Deligne Table 2.3.8, p.272 |
| §4.12, `D₄`, same count at every place | `Gal` transitive on the `D_v` (`G₂^ad` `ℚ`-simple) | orbit ∩ `D_v` has constant size, so "every `D_v`" loses nothing | holds |
| §4.12, pairing `⟨μ_v,ϖ⟩` | Deligne 1.3.8, p.261 | `μ` pairs 1 with the special simple root, 0 with the others: coefficient at the special vertex | as stated |
| §4.12 source line, type `A` | Deligne Remark 2.3.11, pp.273–274 | any `𝒮` with 2.3.7(b),(c): derived group `G(𝒮)`, reflex field compositum of `E(G,X)` and `E(K^×,h)` | supports (c), (e) for the smaller `S` |
| §0.1, §0.2, §5.21 (name written out) | AdelicAlgebraicGroups §§1.3, 1.4, 4.3 at this head | §1.4 local factors of restriction of scalars; §1.3 functoriality; §4.3 defines `Neat.IsNeatAut` | citations unchanged in content |

The rows of the previous review for untouched statements stand as in that review, of `e010cdd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | AdelicAlgebraicGroups §1.4 | yes, this head | yes | local factors of restriction of scalars, archimedean case |
| §0.2 | AdelicAlgebraicGroups §1.4 | yes, this head | yes | adelic restriction-of-scalars isomorphism |
| §0.2 | AdelicAlgebraicGroups §1.3 | yes, this head | yes | functoriality of adelic points |
| §4.12 | ShimuraVarieties §§P.1–P.5 | yes, `main` | yes | Hodge and abelian type, reflex fields |
| §4.12 | ReductiveGroupsPartII §RG2.0a | yes, `main` | yes | Weil restriction |
| §4.12 | ReductiveGroups, Layer 6 | yes, `main` | yes | centres, derived groups, isogenies |
| §4.12 | ReductiveGroups, Layer 7 | yes, `main` | yes | §7.2: root datum, bases, Weyl group, "absolute root datum with Galois action"; the opposition involution is `−w₀` on that datum |
| §4.12 | ReductiveGroups, Layer 10 | yes, `main` | yes | simple modules of fundamental highest weight |
| §5.21 | AdelicAlgebraicGroups §4.3 | yes, this head | yes | `Neat.IsNeatAut`, neat elements |
| §5.21 | ReductiveGroupsPartII §RG2.3 | yes, this head | yes | §RG2.3.3: Iwahori subgroups, pro-unipotent radical as the kernel of reduction to the reductive quotient |
| §5.21 | ReductiveGroups, Layer 1 | yes, `main` | yes | "Layer 1: representations = comodules": rational representations of an affine group scheme, used for the faithful representation |
| §5.21 | LocalFieldsRamification, Layer 0 | yes, `main` (under `Completed/`) | partly | finite extensions, `v_K` and `v_K(ℓ)=e` are in its Conventions and §0.3; Layer 0 is "complements on the native carriers" and states no extension to an algebraic closure (C02) |

- Source locators checked against the text: 5, in Deligne (1.3.6 with (1.3.6.1), pp.260–261; 1.3.8, p.261; Table 2.3.8, `D₄` paragraph, p.272; Remark 2.3.11, pp.273–274; printed page numbers read from the running heads). None of the seeded targets lies in the changed passages; the README flags no locator as unverified.
- Record: the change removes, renumbers or retitles nothing; five old lines change by wording inside them ("AA" written out, one sentence extended in the Layer 4 Dependencies and in the ReductiveGroups contract). `Suggested.lean` is unchanged.
- Library at the pins: no statement changed; §4.12 stays not statable (no pure Shimura datum carrier), as the module docstring says of Layer 4.
- Cross-roadmap citations resolved: 9 (table above).
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks on this head: all pass. Elaboration of `TauCetiRoadmap/ShimuraData/Suggested.lean` gives the single warning `declaration uses sorry` at 50:8. Outside `TauCetiRoadmap/` the pull request changes nothing.
- Overlap check: read ShimuraVarieties, PerfectoidShimuraVarieties, ReductiveGroupsPartIII; nothing shared. No id of this roadmap is dropped or defined only by an open revision; the open pull requests that conflict with this one do so in other folders; the three ids added twice to suppliers are not cited by this README.
- Source independence: changed passages only; 3 passages compared with 1 source (Deligne 1.3.6–1.3.8, Table 2.3.8 `D₄`, Remark 2.3.11), none shared beyond the formula (1.3.6.1); largest share Milne, *Introduction to Shimura varieties*; contents not compared, since the diff adds, removes or reorders no layer.
- Research link: §4.12 states Deligne's Hodge-type liftings of abelian-type data (Deligne 1979, Proposition 2.3.10) in the form Kisin–Pappas (2018, Lemma 4.6.22) and Kisin–Pappas–Zhou (2026, §7.2) use, and §4.13 their Lemma 7.2.8; ShimuraVarietiesPartII uses both for integral models of abelian-type Shimura varieties at parahoric level. Rests on the README and the sources read.

## Not verifiable

- The pull request's description reached this review cut off after about 20,000 characters, before its table of new units and its paragraph on sources: the part read does not contradict this folder at this head, and the rest was not read.
- Deligne's text is an image-only scan read through OCR: the underlining in Table 1.3.9 and the vertex named in the "Types A, B, C" line of Table 2.3.8 are not legible; the sets were computed from (1.3.6.1) instead.

## Source issues

- none

## For the human reviewers

- none
