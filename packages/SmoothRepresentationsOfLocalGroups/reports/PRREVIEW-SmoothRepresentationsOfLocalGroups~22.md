# Review of SmoothRepresentationsOfLocalGroups (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 76 lines changed since `6f088b9`: the module docstring of `Suggested.lean` now accounts for SR.5.2a and SR.7, one import and one file path follow the renamed Tau Ceti module, and the rest is the generated progress files from `main`. No statement changed, the file elaborates, and both small corrections of the previous review are repaired. Accepted with no findings, two small corrections (both from the newer Tau Ceti pin that came with `main`) and two format notes carried over. For the human reviewers: one decision was applied and the licence of one author-copy link is still open.

## C01 — The Tau Ceti contract names a declaration the pinned library does not have

Under "From Tau Ceti", for SR.1 (line 5463), the README lists `HeckeRing.GLn.polynomialRingEquivTwo` as "the GL_2 polynomial presentation, reused by the GL_n spherical generators". A reader who looks for it at the pin finds nothing: the name occurs nowhere in the pinned Tau Ceti. What the pin has is `HeckeRing.GLn.polynomialRingEquiv` in `TauCeti/NumberTheory/HeckeRing/GLn/PolynomialRing/Presentation.lean`, the isomorphism `ℤ[X₁, …, Xₙ] ≃+* R_p` for every n. Naming that declaration, with "the polynomial presentation for every n", would make the line true. The sentence is as on `main`; the pin moved under it.

## C02 — The docstring's sentence on induction describes an older pin

The module docstring of `Suggested.lean` says (lines 34–35) "The pins have algebraic induction and coinvariants but no smooth parabolic induction or Jacquet functors". The pinned Tau Ceti now has more than this suggests: `SmoothRep.indFunctor` with `resIndAdjunction` (`TauCeti/RepresentationTheory/Smooth/Induction.lean`), `Representation.compactInduction` and `cIndFunctor` (`TauCeti/RepresentationTheory/Smooth/CompactInduction.lean`), and `Representation.jacquetRep`, the Jacquet module of a `GL_m`-representation along the upper unitriangular subgroup (`TauCeti/RepresentationTheory/Jacquet.lean`). The conclusion stands, since there is still no induction from a parabolic through its Levi quotient and no Jacquet functor to representations of a Levi subgroup, but a reader is told the pin has less than it has. For example: "The pins have smooth and compact induction from a closed subgroup and the Jacquet module of GL_m along the upper unitriangular subgroup, but no parabolic induction from a Levi subgroup and no Jacquet functor for a general parabolic".

## N01 — The Checks of *depth-zero-jacquet* use B for two different groups

Unchanged since the previous review. In the first Check (line 5036) B is the Borel subgroup (P = B); in the last (line 5043), `V^B ≅ (V_N)^{M₀}` keeps the notation of *borel-casselman-invariants*, where B is the Iwahori subgroup. Writing "B the Iwahori subgroup" there would remove the clash.

## N02 — The Checks of *macdonald-formula-general* do not test the Hall–Littlewood parameter

Unchanged since the previous review. Both Checks (lines 3083–3084, λ = (1, 0) and n = 1) give the same value for every t. One that could tell t = q⁻¹ from t = q: for n = 2 and λ = (2, 0), `S(1_λ) = q(X₁² + X₂²) + (q − 1)X₁X₂`; with t = q the coefficient of X₁X₂ would be `q − q²`.

## Questions for the author

- Is the GL_n theorem of SR.7.2 now within reach of `Suggested.lean`? The new docstring sentence gives the Moy–Prasad filtration, the reductive quotients of parahoric subgroups and supercuspidal representations as what SR.7 lacks, which is right for SR.7.1. For SR.7.2 the README itself reads depth zero as `π^{K¹} ≠ 0`, and the pin now has `Representation.compactInduction` and the congruence subgroups of `GL_n`; what remains missing is supercuspidality and the extension σ̂_ω. I did not write the statement out, so I cannot say whether it needs only a few short definitions.
- Does [Ber84] assume characteristic zero? *unitary-product-irreducibility* is stated for every nonarchimedean local field, and I could not read [Ber84] (open from the previous review).
- The converse in (v) of *zelevinsky-classification* is an owned input for which no cited text gives a proof ([Zel80] 9.3 omits it). Is there a published proof the route could name? (open from the previous review)

## Previous findings

The previous review, of `6f088b9`, had no findings. Its other remarks:

- C01 (the description does not name what this roadmap gains) — repaired: the description now says the roadmap "gains §SR.4.3a … §SR.5.2a … and Layer SR.7" and "newly cites ReductiveGroups Layers 7c and 7e and further targets of ReductiveGroupsPartII".
- C02 (the docstring does not account for SR.7) — repaired: the docstring now says "The depth-zero theorems (SR.7) require the Moy–Prasad filtration, through which depth zero is defined, the reductive quotients of parahoric subgroups, and supercuspidal representations", and names SR.5.2a.
- N01, N02 — not repaired: the two Checks read as before; written again above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| `Representation.charTwist` at its new path (cited by the changed contract line and the changed import) | χ = 1; χ, ψ composed; g = 1 | body `(χ g : k) • ρ g`: χ = 1 gives ρ g; twice gives `(χ g · ψ g) • ρ g` = twist by χψ; g = 1 gives id | agrees with `charTwist_one`, `charTwist_charTwist` at the pin | none |
| Docstring: SR.5.2a needs normalised parabolic induction and segments of cuspidal representations | searched the pin by object | no normalised or parabolic induction; `Multisegment` at the pin is `Multiset (NonemptyInterval ℤ)` for quivers, not segments ρ, ρν, … | sentence true | none |
| Docstring: SR.7 needs the Moy–Prasad filtration, parahoric quotients, supercuspidals | searched the pin by object | 0 hits for Moy–Prasad; `parahoricSubgroup` only for `GL n R` block-triangular mod I; "supercuspidal" only in references (8 hits, 0 declarations) | sentence true for SR.7.1; SR.7.2 is a question | none |
| Docstring: no parabolic induction or Jacquet functors (SR.2a, SR.5.2) | opened the three pinned files | pin has `indFunctor`, `compactInduction`, `jacquetRep` (Borel of GL_m only) | conclusion stands, wording out of date | C02 |

No statement of the README or of `Suggested.lean` changed; the rows of the previous review for the untouched statements stand as in that review, of `6f088b9`.

- Changed passages read: the README's one changed line (the path `TauCeti/RepresentationTheory/Character/Twist.lean`), the changed import and the six changed docstring lines of `Suggested.lean`; `PROGRESS.md` and `STATUS.md` changed only as on `main` (the folder's change against `main` is the README and `Suggested.lean` alone).
- Library declarations opened at the pin: 8 in `TauCeti/RepresentationTheory/Character/Twist.lean` (`charTwist`, `charTwist_apply_apply`, `charTwist_one`, `charTwist_charTwist`, `charTwist_trivial`, `tprodEquivCharTwist`, `subrepresentationCharTwistOrderIso`, `isIrreducible_charTwist_iff`, all in `namespace Representation`); the old file `CharacterTwist.lean` is gone and the folder no longer names it; every `TauCeti/….lean` path the README gives exists at the pin.
- Cross-roadmap citations: the changed passages cite no other roadmap, so there is no table of supplier citations; the resolver finds no cross-roadmap citation of the README unresolved.
- Record kept: against the merge base 0 headings removed, 0 layer ids changed, 7 added, 0 Lean declarations removed, added or restated; nothing outside `TauCetiRoadmap/` changes against `main`.
- Dependency check: `depcheck: 38 roadmaps, 168 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else. No declaration was added or changed, so the one-tactic probe and the `#check` comparison had nothing new to test.
- Pull request text: the title and the description's sentences on this roadmap (what it gains, what it newly cites, that FiniteReductiveGroups cites Layer SR.7) agree with this head.

Overlap check: read LocalFactorsOfTwistsAndTypes and FiniteReductiveGroups (their `*Corollary of:*` lines still name SR.7.1, SR.7.2, SR.4.3a and SR.5.2a: owner SmoothRepresentationsOfLocalGroups), SmoothRepresentationsOfLocalGroupsPartII and LocallyAnalyticRepresentationsOfLocalGroups (nothing shared, as in the previous review; the change touches no owned object). No open pull request drops an id this README cites; the other open pull requests that change files of this pull request do not change this folder.

Source independence: changed passages only; 2 passages compared (the two new docstring sentences) with 3 sources ([Zel80], [MP96], [Dat09]), none shared beyond standard names. No layer was added, removed or reordered since `6f088b9`, so the arrangement was not compared again; largest share of the locators [Ber92], about 43, as before. [Ber84], [Mac], [BK93] and [BH06] could not be read.

Research link: SR.7 states the depth-zero comparison of Jacquet modules with parahoric restriction of Moy and Prasad (1996) and Dat (2009); SR.5.2a states Zelevinsky's classification (1980) and Bernstein's unitary irreducibility (1984). By the README's Summary, its integral GL_n families serve local–global compatibility and modularity lifting. Rests on the README and on [MP96], [Dat09], [Zel80].

## Not verifiable

- [Ber84] 0.2 Corollary p. 51, 8.2 Corollary (a) p. 89, Theorem A, 5.1, 5.4: no legal copy could be read; untouched by this change.
- [Mac] Chapter V, [BK93] (5.5.10), (6.1.2), §6.2, §8.4, and [BH06] §11: books with no open copy; untouched by this change.
- The description of the pull request beyond the point where the copy I was given is cut off.

## Source issues

- none

## For the human reviewers

- Decision applied (published theorems live in the general roadmaps): LocalFactorsOfTwistsAndTypes 2.1, 3.2, 4.1 and FiniteReductiveGroups 6.0–6.3 name SR.7.1, SR.7.2, SR.4.3a, SR.5.2a as the general theorems, and those sections state them.
- LocalFactorsOfTwistsAndTypes' ownership sentence (its README, line 1157) still lists 2.1 among what it owns, while 2.1 is now a corollary of SR.7.1; that folder's own review covers the sentence.
- Licence: the References link [Ber84] as an author copy under `~bernstei` on math.tau.ac.il. The sources service did not accept the URL as the author's page, and the text was not read.
