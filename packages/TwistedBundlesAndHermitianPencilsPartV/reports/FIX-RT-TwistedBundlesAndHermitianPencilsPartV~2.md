# FIX-RT-TwistedBundlesAndHermitianPencilsPartV~2

This repairs red-team round 2 (passes a and b) on `packages/TwistedBundlesAndHermitianPencilsPartV`.

The two passes raise the same finding, each as its F01 (P2), and it is settled once below. Pass b
heads the finding "Re-raised: RT~1a/N03, RT~1b/N02". The finding is right and is applied.

The small corrections and format notes:

- Pass a: C01, N01, N02.
- Pass b: C01, C02, C03, N01, N02.

All are applied, except the ones where nothing in this package should change (listed below). One,
RT~2b/C03, is applied differently, and its section says why.

## RT-TwistedBundlesAndHermitianPencilsPartV~2a/F01, RT-TwistedBundlesAndHermitianPencilsPartV~2b/F01 (P2) — applied

Old: the needs lines and Dependencies paragraphs wrote `TwistedBundlesAndHermitianPencilsPartIV 1.1,
TwistedBundlesAndHermitianPencilsPartIV 1.2 and TwistedBundlesAndHermitianPencilsPartIV 3.1`, and
likewise elsewhere. That is 22 runs over 35 lines.

New: `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`, and `§` for a single section.

The places changed:

- the *Needs:* lines of 3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2, 12.1, 12.2, 12.3 and 12.4;
- the Dependencies paragraphs of Layers 1–4.

No section id changed.

Evidence:

- **The old reason has lapsed.** The round-1 reason was that Part IV was neither on main nor in an
  open pull request. Part IV is now an open roadmap pull request, #8224 at head 0205b7e, listed among
  the open roadmap pull requests given to this job.
- **Every cited section exists at that head.** These are 0.3, 0.4, 0.7, 1.1, 1.2, 2.1, 2.2, 2.3, 2.4,
  3.1, 3.2 and 12.1 (its README headings at lines 273, 308, 428, 478, 523, 548, 570, 587, 627, 660,
  697 and 1689).
- **The section check now reads them.** After the edit it lists
  "TwistedBundlesAndHermitianPencilsPartIV (#8224 at 0205b7e)" among the roadmaps it reads, and it
  reports 0 findings.

Pattern:

- No unsigned form `TwistedBundlesAndHermitianPencilsPartIV <id>` is left anywhere in the README (a
  grep finds none). The prose and the supplier contracts already carried the sign.
- The citations of RankTestsAndBlockApproximationPartII in 11.2 and in the Layer 3 Dependencies stay
  unsigned, as both passes advise (RT~2b/N01). That roadmap is still neither on main nor an open pull
  request: the citation resolver reports "no roadmap RankTestsAndBlockApproximationPartII on main or
  in an open pull request". The signed form would be refused.

## RT-TwistedBundlesAndHermitianPencilsPartV~2b/C03 (small correction) — applied differently

The unit §3.10 (`additions/simultaneously-nonspecial-twists.md`) now ends its route with a sentence
naming the pinned one-bundle case:

- Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_twist_step` lowers h⁰ by one
  and keeps H¹ = 0.
- `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_nonspecial_twist` iterates it to
  h⁰ = 1 and H¹ = 0, which by Riemann–Roch is degree g − deg L_1.
- Both are in `TauCeti/AlgebraicGeometry/Curves/NonspecialTwist.lean`, over a separably closed field.
- The sentence also says what the unit adds: one point P outside every base locus at once, and the
  stop at the prescribed degree δ.

The names go into the route, not onto the *Needs:* line, which holds prerequisites only. The pinned
step picks a point avoiding the base locus of one line bundle. It cannot give a point common to ν
bundles, so the route for ν ≥ 2 does not use it, and it is not a prerequisite of the unit.

## Small corrections and format notes

Applied:

- **RT~2a/N01 and RT~2b/C01 (12.2).** Old: "… derives that form from the compression statement); by
  11.2(b) that form holds for it." New: the sentence ends at "… compression statement)."
  - Under 12.2's hypothesis Comp(k), TwistedBundlesAndHermitianPencilsPartIV §12.1 ("Comp(k) implies
    its geometric form", at the open head) already gives the geometric form.
  - So 12.2 stays an implication, and its needs line is complete.
  - The filed §12(b) has no such clause.
  - Pattern: no other statement of Layer 4 invokes 11.2. The sentence of Scope and ownership
    "(TwistedBundlesAndHermitianPencilsPartIV §12.1, with 11.2)" is prose about the discharge of the
    formal route, and it stays.
- **RT~2a/N02 (Check of 8.4).** Old: "τ ↦ τ^p on k[τ]/(τ^(jp))". New: "τ ↦ τ^(p^q) makes
  k[τ]/(τ^(jp^q)) free of rank p^q over k[τ]/(τ^j)". Recomputed in the table below.
- **RT~2b/N02 (8.3).** Old: "Let k be infinite." New: "Let k be infinite, of any characteristic (8.3
  does not use the characteristic p of this layer)."
  - The route uses only the tensor and generation rules, generation along thickenings (§2.27) and
    general position over an infinite field (§2.26). None of these involves Frobenius or p.
  - The status line already says that the library's compare_jet is stated in every characteristic.
  - The filed §8 says the same: "(c) in every characteristic" in the Lean.
  - The filed form (k algebraically closed, of characteristic p under the filed Conventions (i)) is
    still stated in the section, as "In particular … every algebraically closed field".

Nothing to change in this package:

- **RT~2a/C01, RT~2b/C02 (shared ids §§0.32, 2.26, 2.27, 3.9, 4.26).** These are the next free ids on
  main, which a unit must carry. The second to merge renumbers its addition and its citations, as both
  passes say.
- **RT~2b/N01.** RankTestsAndBlockApproximationPartII stays unsigned, for the reason given under F01.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| signed Part IV citations (11 needs lines, 4 Dependencies paragraphs) | the 12 cited ids at #8224 head 0205b7e | headings found: 0.3 (pair classes), 0.4, 0.7 (generic lines), 1.1 (flat, fit, good), 1.2 (iterated extensions, hits), 2.1 (tame, templates), 2.2 (admissible), 2.3 (sampling), 2.4 (Avail(k)), 3.1 (push laws), 3.2 (dilation laws), 12.1 (Comp(k) and its geometric form) | every id resolves to what the citing section uses; the section check reads Part IV, 0 findings | form only |
| 12.2 without the 11.2(b) clause | hypothesis Comp(k), panel of B with U.X smooth | Part IV §12.1: Comp(k) ⇒ geometric form; route step (1) uses compression for (panel of B, Δ) only | the implication holds as stated; needs line {12.1; Part IV §§0.3, 12.1; …} is complete | clause removed |
| 8.4 Check, jet-direction rank | q = 1, j = 1, p = 2; q = 2, j = 3, p = 2 | k[τ]/(τ²) over k: rank 2 = p^q; k[τ]/(τ^12) over k[τ]/(τ³) via τ ↦ τ⁴: basis 1, τ, τ², τ³, rank 4 = p^q (the old map τ ↦ τ² on k[τ]/(τ⁶) gives rank 2 ≠ 4); total p^q·p^(2q) = 4·16 = 64 = 2^6 = p^(3q) | true for every q | wording |
| 8.3 in any characteristic | k = ℚ (char 0), ℙ¹ with marks 0, ∞, B = O, E = O(1), j = 1, a = e = 1 | Hom(O, O(1)) = H⁰(O(1)) = ⟨x, y⟩, globally generated; x + y is nonzero at (0 : 1) and (1 : 0), so bijective at both | the conclusion holds; no route step uses p | hypothesis stated |
| 8.3, infinite field needed (existing Check) | 𝔽₂, ℙ¹, three rational points | Hom(O, O(1)) = {0, x, y, x + y}; each nonzero map vanishes at one of the points | still a valid negative control (the field is finite, any characteristic) | — |
| 8.3, degenerate j | j = 1 | X_1 = X; generation along thickenings is the identity step; general position on X | holds | — |
| unit §3.10, new sentence | ν = 1, elliptic curve, L_1 = O | pinned twist: h⁰(M) = 1, H¹(M) = 0 ⇒ χ = 1 = deg M + 1 − 1, deg M = 1 = g − deg L_1; the unit with δ = 1 asks deg L_1 + δ = 1 ≥ g − 1 = 0, and A = O(P) has H¹ = 0 | consistent | sentence added |
| unit §3.10, ν = 2 | g = 1, L_1 = O, L_2 = O(P₀ − Q₀), δ = 0, start e = 1 | both L_i ⊗ A of degree 1, h⁰ = 1 each, base locus one point each; P outside both gives H¹(L_i ⊗ A(−P)) = 0 for i = 1, 2 | the simultaneous choice is what the pinned single-bundle step does not give | — |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1 | yes, open head 0205b7e | yes | flat, fit and good modules; iterated extensions and hits; the push laws |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | yes, open head | yes | the dilation laws and vanishing on dilated families |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV §2.2 | yes, open head | yes | admissible gerbes for (L, n) |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head 0f6964b | yes | paths and jets over any field k |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3 | yes, open head | yes | covering with a multiplicity; admissibility; sampling |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV §§1.1 and 2.1 | yes, open head | yes | good modules; tame modules |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV §2.4 | yes, open head | yes | abundance and Avail(k) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 2.4, 3.1, 3.2 and 12.1 | yes, open head | yes | pair classes; the three endpoint statements; Comp(k) and its geometric form |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7 | yes, open head | yes | pair classes; generic lines (0.7: noetherian integral, regular local rings, n invertible) |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3 and 12.1 | yes, open head | yes | the class 0 gives a twisted line trivial on D; Comp(k) ⇒ geometric form |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes, open head | yes | as for 12.2 |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes, open head | yes | as for 12.2 |
| unit §3.10 | Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_twist_step`, `…exists_groundField_nonspecial_twist` (route only) | yes, pin, `TauCeti/AlgebraicGeometry/Curves/NonspecialTwist.lean` | yes, the case ν = 1 over a separably closed field | named in the route, not on the needs line |

## Checks

- **Elaboration.** `lake env lean` on `packages/TwistedBundlesAndHermitianPencilsPartV/Suggested.lean`,
  run from the content checkout, gives exit 0 with no output.
  - The file is unchanged and declares nothing, so there was no `#check` comparison to make.
- **Dependency check:**

      depcheck: 93 roadmaps, 400 edges, 0 problem(s)

- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIV (#8224 at 0205b7e); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); RankTestsAndBlockApproximation (#7661 at 1531293)
      sections: 0 finding(s) against 9c95e31ed7c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- No gate failures were listed for this round.

## Notes for the maintainer

- **Part IV is now a recorded dependency.** The needs lines cite TwistedBundlesAndHermitianPencilsPartIV
  with the sign, so the section check now records its edges.
  - Part IV comes before this roadmap in the merge order.
  - Its cited ids are read at #8224. A renumbering there now shows up in this roadmap's section check.
- **What changed outside the README.** Only the unit §3.10 under `additions/`, inside the unit (one
  route sentence). Its id, its title and `additions.json` are unchanged.
- **Unchanged files.** `design/plan.json`, `metadata.toml`, `sources.toml` and `Suggested.lean`.
- **Nothing other roadmaps cite has moved.** No section id, Lean name or heading changed.
- **Sources.** No new source was fetched.
- **Ownership.** No new object is stated, so ownership was not rechecked beyond the citations above.
- **Text in the reviews.** Nothing in them asked for any action outside the roadmap.

## Beyond the filed text

- In unit §3.10, a route sentence naming the pinned one-bundle twists.
- 8.3 stated in any characteristic. The filed form is its special case, stated in the section.

## Filed text

| filed section | where | status |
|---|---|---|
| §8(c) (comparison on a jet) | 8.3 | reworded: stated for infinite k of any characteristic (RT~2b/N02). The filed form, k algebraically closed (characteristic p by the filed Conventions (i)), is stated in the section as its special case. The filed remark "(c) in every characteristic" for the Lean now matches the statement. |
| §8(d) (comparison of samples) | 8.4 | same statement; the Check's jet-direction map is given for general q |
| §12(b) (the bound from bounded exponent) | 12.2 | same: the clause citing 11.2(b), absent from the filed text, is removed |
| §10 Needs, the addition (simultaneously nonspecial twists) | unit SchemeAndStackFoundations §3.10 | same statement; a route sentence names the pinned single-bundle case |
| Needs of §§3, 4, 5, 7(c), 8(d), 10(c), 12(a)–(d) (Part IV citations) | needs lines of 3.1, 4.1, 11.1, 7.3, 8.4, 10.3, 12.1–12.4 and 11.2 | same sections cited, now written with the section sign; Part IV's ids at its open head (the filed "§2(a)–(c)" is §§2.1–2.3, "§12(a)" is §12.1), as the package mapped them |
