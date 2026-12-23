# FIX-PKG-TwistedBundlesAndHermitianPencilsPartIV~2

Repair of the package after REV-PKG-TwistedBundlesAndHermitianPencilsPartIV (one review: finding
F01; small corrections C01–C04; format notes N01–N02). F01 and every correction and note are
applied except C02, whose own condition does not hold yet (below), and C03, a remark that asks for
no edit.

## F01 (P2) — applied

The unit added to EtaleCohomologyFoundations is now `### F.9 Gerbes neutralised along a closed
subscheme` (was F.2): its heading in `additions/neutralised-gerbes-relative-class.md`, `"id": "F.9"` in
`additions.json`, and all seven README citations (0.6 (b), (c), route and Status; Downstream
consumers; Scope and ownership; the contract under EtaleCohomologyFoundations). `design/plan.json`
already planned F.9 and is unchanged.

Evidence that F.9 is the right id and that the worker's check takes it:

- On main (content e30fd47), Layer EC.3 of EtaleCohomologyFoundations has the units 0.5, 0.6, 0.7,
  F.1. F.2 is written as an id of its own nine times (the overview's "labels F.2 and F.10", "§F.2" in
  the EC.3 paragraph of §0.7, "§§0.7–0.8, F.2 and this section" in F.5, and others), and is the group
  label of F.2.1–F.2.7 and F.2.5a, cited by roadmaps on main as "EtaleCohomologyFoundations §F.2".
  F.3 and F.5–F.8 are headings; F.4 is mentioned (F.4.0–F.4.6 group); F.9 occurs nowhere in that
  README.
- The worker's own numbering function (`accepted_ids` of the tool, run read-only on main's README)
  returns `['F.2', 'F.4', 'F.9']` for the end of Layer EC.3: F.9 is accepted. The package's report
  had said that only F.2 was offered; that was wrong. With F.9 the package's additions check returns
  0 problems; a scratch copy carrying F.7 is refused ("F.7 is a section EtaleCohomologyFoundations has
  already"), so the check does test the id.
- `roadmaps grep` finds no citation of "EtaleCohomologyFoundations … F.9" on main or at any open head,
  and the open pull request that revises EtaleCohomologyFoundations has no F.9 and ends Layer EC.3 at
  F.1 as main does. No other board package adds an id to EtaleCohomologyFoundations.

This also answers the review's question for the author: the check accepts F.9.

## C02 (small correction) — not actionable in this package: the condition it sets does not hold yet

C02 asks for `RankTestsAndBlockApproximationPartII §3.1` and `TwistedBundlesAndHermitianPencilsPartIII
§§20.1 and 20.2` on the Needs lines "once the two suppliers are in the tree, and no later than the
port". Neither is in the tree: neither is on main nor at an open roadmap pull request (`roadmaps
list`; `roadmaps resolve` reports both as "no roadmap … on main or in an open pull request").
RankTestsAndBlockApproximationPartII is not in the merge order. A scratch copy of the README with
all 138 such citations signed gives 55 `UNRESOLVED: … no roadmap has that name` lines from the section
check, against 0 with the present form. The signs are put back when either supplier reaches a content
pull request, or at the port; nothing in this package can make that happen earlier.

## Small corrections and format notes applied

- C01: the Locator of 8.2 now names JetCompression/SheafCodes/Interpolate.lean first, for padding, J,
  long, short, φline, σline, route, fading, readiness and the outbound and inbound codes. I read the
  file at commit 25d68c0 through the sources service: `padding` = (m + B + m)·cost + 2, `jetLength` =
  padding·(m·(d·s + c) + 1), `long` = e·jetLength, `short` = e·padding, `route` = φline·(ℓ_φ^short)⁻¹·ℓ_φ
  (OAI26lib Interpolate.lean, file lines 35–90). These agree with 8.2. The filed Source of §8 also names
  Interpolate.lean.
- C03: the remark is true. No edit was needed (see the maintainer notes).
- C04: clause (2) of `additions/riemann-roch-along-divisor.md` (SchemeAndStackFoundations §3.9) now
  says "such that each quotient `O_(X,x_i)/(u_i^(l_i))` is of finite dimension over `k`". A
  negative-control Check was added: ℙ¹, L = O(1), u = 0, l = 1. The same clause in the contract under
  SchemeAndStackFoundations is changed the same way. 5.2's route already says that the quotient has
  dimension l there.
- N01: "specified" now reads "the form of the formal library" in four places: Conventions (vii), the
  heading of 7.2 ("Common rank: the form of the formal library"), the Check of 12.1 ("The formal
  library's form for every k") and the Ownership paragraph of Scope ("because the formal library
  states the compression statement for every panel"). The filed §7(b) calls this form "the Lean's
  class". No other README or package links to the old heading.
- N02: 0.7, 7.5 and 10.5 now carry a Locator line "no formal counterpart; derived from …":
  - 0.7: from 0.2(a), RankGapsOnThickCrosses §2.7(iii) and TwistedBundlesAndHermitianPencils §3.1.
  - 7.5: from 0.5 and PurityForFlatCohomology §7.16, through HeightsRationalPointsAndObstructions §2.30.
  - 10.5: from 10.4 and RankGapsOnThickCrossesPartII §§15.1 and 15.2. Its "no formal counterpart"
    clause moved from the Status line to the Locator.

  Each Locator names only what the section's route and Needs already cite. Every Status line in the
  README now has a Locator (46 of each).

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| SSF §3.9(2), with the new hypothesis | ℙ¹, L = O(1), closed point x, u = 0, l = 1 | quotient = O_(ℙ¹,x), infinite-dimensional over k; a section with zero germ at x vanishes on an open set of the integral ℙ¹, so it is 0. Read as dimension 0, h⁰ = 2 > 0 would wrongly promise a nonzero section | the hypothesis is needed | hypothesis and negative-control Check added |
| same | l = 0 at any point | u⁰ = 1, quotient 0; the condition on germs is empty; h⁰(L) > 0 gives a nonzero section | holds | none |
| same | ℙ¹, L = O(2), u a uniformiser at x = [0:1], l = 2 | dim = 2 < h⁰ = 3; x₀² vanishes to order 2 at x | holds | none |
| same | generic point η of a curve, u ≠ 0, l ≥ 1; u = 0 | u is a unit in the field O_η: quotient 0, condition trivial. u = 0: quotient K(X), infinite, excluded | holds | none |
| same | X with a zero-dimensional component Spec k[ε]/(ε²) | the local ring is Artinian of dimension 2: finite, hypothesis met | holds | none |
| same, in 5.2 | marks of a panel, D étale over ℙ¹ there | O_(D,p_σ)/(t_σ^l) has dimension l (t_σ a uniformiser at a rational point); Σ_σ l_σ < h⁰ as in the route | hypothesis met | none |
| SSF §3.9(2), route | same as above | the kernel of Γ(X, L) → ⊕_i L_(x_i)/u_i^(l_i)L_(x_i) is nonzero when h⁰ exceeds the dimension of the target, which is now finite: Σ_i dim_k O/(u_i^(l_i)), L being free at x_i | holds | none |
| ECF §F.9 (id only) | numbering at the end of EC.3 on main and at the open revision | accepted ids F.2, F.4, F.9; F.9 is mentioned nowhere and cited by no roadmap; the revision has no F.9 | id sound | F.2 → F.9 |
| 8.2 (Locator only) | the definitions in Interpolate.lean | padding = (2m + B)κ + 2; J = padding·(m(ds + q.c) + 1); long − short + 1 is the exponent of route = ℓ_φ^long·ℓ_φ^(−short)·ℓ_φ | agree | Locator |
| 0.7 (Locator only) | Spec ℝ, n = 2; n = 1 | quaternion class: no generic line, statement silent; n = 1: x = 0, exp = 0 | derivation as stated | Locator |
| 7.5 (Locator only) | empty family; Spec ℝ quaternions | r = 1; r ∈ {2, 4, …} | derivation as stated | Locator |
| 10.5 (Locator only) | k perfect, p = 2, e = 1 | ρ_1 = 4, #M = 4r on both sides | derivation as stated | Locator |
| 7.2 heading, Conventions (vii), 12.1 Check, Scope sentence | none (wording) | the statements are unchanged: 7.2 is the filed "(the Lean's class)" form; 0.4 from 0.7 and 7.2 from 7.5 as before | no change of content | wording |

## Checks

- **Elaboration.** `lake env lean packages/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean`,
  run from the content checkout: exit 0, no message. `Suggested.lean` is unchanged and declares
  nothing, so the `#check @name` comparison has nothing to compare. No Tau Ceti module needed
  building.
- **Dependency check:**

      depcheck: 88 roadmaps, 364 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Section check:**

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
      sections: 0 finding(s) against e30fd475c4c3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- **Signs** (`signs … --names ORDER.txt`): 0 problems.
- **Supplier additions** (the tool's `package_problems`, run read-only against main): 0 problems,
  with all five units and F.9.
- **Citation leads** (`roadmaps resolve`): four leads, each expected.
  - RankTestsAndBlockApproximationPartII and TwistedBundlesAndHermitianPencilsPartIII are board texts
    (C02).
  - EtaleCohomologyFoundations §F.9 and PurityForFlatCohomology §7.16 are this package's own units.

No gate failures were listed for this round.

## Sources

I read JetCompression/SheafCodes/Interpolate.lean of OAI26lib through the sources service, without
a manifest, so the recorded file of the key is not rewritten. It is the same work and the same commit,
under the existing key OAI26lib, and the key's `version_note` in `sources.toml` now lists it beside
the other files read. No new key and no missing text: `needs-references.toml` is not written.

## For the maintainer

- **Two packages add the same ids (C03).** SchemeAndStackFoundations §2.26 is also added by the open
  pull requests that add RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencils,
  RankGapsOnThickCrossesPartII and DivisorClassesOnSurfacesOverFiniteFields, and by their packages.
  HeightsRationalPointsAndObstructions §2.30 is also added by the pull request and package of
  RankGapsOnThickCrosses. The second to merge renumbers its addition and its citations. Here that is
  four citations of §2.26 (1.1, 8.3, Scope, contracts) and six of §2.30.
- **The id that changed.** EtaleCohomologyFoundations §F.9 replaces §F.2 for the unit on neutralised
  gerbes. No other roadmap cites it.
- **Signs to restore (C02).** Restore the signs on the Needs lines and Dependencies paragraphs that
  cite RankTestsAndBlockApproximationPartII and TwistedBundlesAndHermitianPencilsPartIII. Do it when
  those suppliers reach a content pull request, or at the port.

## Beyond the filed text

- The Locator lines of 0.7, 7.5 and 10.5 (sections beyond the filed text, or placed here: 0.7 and
  10.5 are additions, 7.5 is the general form of filed §7(b)).
- The negative-control Check in SchemeAndStackFoundations §3.9.
- The id F.9 of the EtaleCohomologyFoundations unit (the filed text names no id there).

## Filed text

| filed section | in the roadmap | result |
|---|---|---|
| Conventions | Conventions (vii) | reworded ("the formal library's form" for "specified") |
| §5 | 5.2 with SchemeAndStackFoundations §3.9 (unit and contract) | corrected: C04. Filed (2): "h⁰(L) > Σ_i dim_k O_{X,x_i}/(u_i^{l_i})" for any u_i. Now: the same, with each quotient finite-dimensional over k |
| §7 | 7.2 (heading), 7.5 (Locator) | reworded: the heading of 7.2 names the form of the formal library, as the filed §7(b) "(the Lean's class)" does; the statement is unchanged |
| §8 | 8.2 (Locator) | same; the Locator now names Interpolate.lean, as the filed Source of §8 does |
| §10 | 10.5 (Locator) | corrected: F02 (an earlier repair, unchanged); 10.5, added beyond the filed text, gains a Locator line |
| §12 | 12.1 (Check wording) | corrected: F02 (an earlier repair, unchanged); one Check reworded |
| §13 | Scope and ownership (one sentence) | reworded ("the formal library states the compression statement for every panel") |
