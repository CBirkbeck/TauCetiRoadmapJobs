# Review of GeometricQuantization (pull request #4352 at 2279c5e)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines added since `89f0334`: accepted. The one finding of the previous review is repaired (the pull request no longer changes `Completed/AnalyticToricGeometry/README.md`), the old link anchor of the retitled heading 6.1 is kept, and the description now states the order against the other open pull requests. One small correction remains, on untouched mathematics that belongs in a separate pull request; there is no format note, and two points are left for a human (the terminology and one licence question).

## C01 — Untouched mathematics: in the last Check of §3.2 (README lines 465–466) the test `exp(2πiμ)=1` is the criterion only at ℏ=1, which the bullet does not say

The pull request changed only the nouns of this bullet. Section 3.2 states the criterion as `λ(exp(tξ))=exp(it μ₀(ξ)/ℏ)`, so on a point orbit of Circle the condition is `exp(2πiμ/ℏ)=1`: at ℏ=1/2 the momentum 1/2 gives `exp(2πi)=1` and the character z, and does not fail. The two Checks before it say "With ℏ=1" or "and ℏ=1"; this one would read correctly with the same words, or with μ/ℏ in the exponent. It does not block this rename and is better made in a separate pull request.

## Previous findings

- R01 — repaired: the diff against `main` lists 21 files, all in the fourteen roadmap folders and the SymplecticGeometry index; `Completed/AnalyticToricGeometry/README.md` line 48 reads "symplectic moment maps" as on `main`, and the description says "The completed roadmaps are left alone."
- C01 (small correction) — repaired: the description now says "This rename is mechanical and cheap to redo, so they can go first: if one of them merges before this one, I will merge main here and reapply the rename to their lines."
- C02 (small correction) — repaired: line 922 is `<a id="61-the-geometric-character-and-moment-map"></a>`, before "### 6.1 The geometric character and momentum map"; the description says every renamed heading keeps its old anchor.
- C03 (small correction) — not repaired, and not expected in this pull request: "momenta 0 and 1 give characters 1 and z, whereas momentum 1/2 fails exp(2πiμ)=1." Raised again as C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.1 (the section whose heading carries the added anchor): weights of `H⁰(ℂP¹,O(n))` under the section action, and the twist rule λ↦λ+nκ | coordinate weights (0,2); n=1, 2; twist κ=1; a point with fibre character κ | Degree-n monomials `x^a y^b`: weights −2b, b=0..n, i.e. 0,−2,…,−2n, n+1 of them = dim H⁰(O(n)). Twist: n−2b, i.e. n,…,−n; n=1 gives 1, −1, total multiplicity 2. Point: weight nκ, rescaled nκ/n=κ | Checks agree with the statement | none |
| The anchor line itself | GitHub's anchor of the heading on `main`, "6.1 The geometric character and moment map" | lower-case, punctuation dropped, spaces to hyphens: `61-the-geometric-character-and-moment-map`; the added line has exactly this id | matches | none |
| §3.2 last Check (touched by C01) | Circle point orbit, μ=0, 1, 1/2 at ℏ=1 and ℏ=1/2 | ℏ=1: exp(2πiμ)=1, 1, −1. ℏ=1/2: exp(4πiμ)=1, 1, 1; μ=1/2 gives z | holds at ℏ=1 only | C01 |

The rows for untouched statements stand as in the previous review, of `89f0334`.

- Change since `89f0334`: 2 inserted lines in `TauCetiRoadmap/GeometricQuantization/README.md` (the anchor and a blank line); no statement, Needs line, supplier or Lean declaration changes.
- Source locators checked against the text: 0 new (no cited passage changed); the seeded sample falls in no changed passage beyond the heading of 6.1, whose text and locator are unchanged.
- Library declarations opened: none new; no Lean line changed.
- Cross-roadmap citations: none changed; no roadmap on `main` or in the pull request links to the old or the new anchor of 6.1.
- Record: 6 layers at the merge base, 6 at the head; the heading of 6.1 keeps its id and subject and now its old anchor; 0 Lean declarations removed, added or restated.
- Dependency check: `depcheck: 52 roadmaps, 234 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/GeometricQuantization/Suggested.lean`: one warning, `declaration uses sorry` at line 93; single `import Mathlib`, no `set_option`.
- Pull-request text against this head: title and description agree with the head (roadmaps named, completed roadmaps left alone, anchors kept, order against the conflicting pull requests stated); files changed outside this folder since `89f0334` lie in the pull request's other roadmap folders, apart from the revert of the completed roadmap's line.

Overlap check: read HamiltonianReduction, ConvexityToric, SymplecticGeometry (index); the momentum map and its cocycle are Tau Ceti's, the group-level defect is HamiltonianReduction R1's, the norm-square flow and the Duistermaat–Heckman measure are ConvexityToric T3/T4's; this roadmap cites each and the change moves no ownership.

Source independence: changed passages only; the change adds an anchor line and no prose, so 0 new passages compared (the earlier review compared 4 passages with 2 sources, Sjamaar1995 and Vergne, none shared); most-cited work Sjamaar1995, named 9 times in the README; contents not compared (no layer added, removed or reordered). Graham–Vogan could not be read.

Research link: Layer 6 states the torus multiplicity asymptotics and the regular-chamber case of quantization commuting with reduction, after Sjamaar (alg-geom/9304004), Meinrenken, Meinrenken–Sjamaar and Vergne (arXiv 1612.04651); Layer 3 uses Graham–Vogan's orbit data. Rests on the README's references and the two texts read.

## Not verifiable

- Graham–Vogan, Definition 6.4, p. 37 (cited in §3.2 beside the Check of C01): the README links a copy on a personal page that the sources service does not accept as shown to be an author's page; not read. The sentence carrying the locator is unchanged.

Automatic checks set aside as false positives: the scan for leftover HTML anchor tags flags the new line before the heading of 6.1. It is the old anchor of a retitled heading, which is the permitted use; the scan allows it only when another roadmap is found linking to the old id, and none does yet, but the line protects outside links all the same.

## Source issues

- none

## For the human reviewers

- Terminology: the README's prose now says "momentum map" while the Tau Ceti declarations it names keep `IsMomentMap`, `momentCocycle` and `MomentMap.lean`; Sjamaar's text uses "momentum map", Vergne's "moment map". Whether the project adopts the term is a human's choice.
- Licence: the README's link for Graham–Vogan is `math.mit.edu/~dav/quant.pdf`, described there as an author manuscript; the sources service could not classify the host as an author's page.
