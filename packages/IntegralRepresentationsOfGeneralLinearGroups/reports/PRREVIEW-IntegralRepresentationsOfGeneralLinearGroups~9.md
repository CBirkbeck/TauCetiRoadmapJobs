# Review of IntegralRepresentationsOfGeneralLinearGroups (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `c985849` (0 lines), so this round reads the pull request's title and description against this head and re-resolves the citations into the sibling roadmaps that did change. The title and the description agree with the head for this folder, and the two sections of GaloisRepresentationsOfUnitaryEigenforms that this roadmap uses (§1.1, §5.2 (c), (d)) keep their numbers and still supply what is used after the renaming. Accepted, with two format notes carried from the previous review, neither blocking; one point is left to the human reviewers (Green (1955) could not be read).

## N01 — The Origin of 7.4 writes out Carter's identity but gives no proposition or page

The identity `R_T^G(θ)·St_G = ε_Gε_T·Ind_{T^F}^{G^F}θ` (line 1734) is attributed to Carter (1985) without a proposition number; the number would let a reader find it in the book. I could not read the book, so I do not propose the number.

## N02 — Three sentences narrate the library's history (1.2 line 261, 2.3 line 491, 6.8 line 1547)

The sentences beginning "On Tau Ceti's main branch, later than the revision pinned here" describe a state of the library rather than a fact at the pin. For a separate pull request: drop them, or restate them as `*In Tau Ceti:*` lines once the pin has the declarations.

## Previous findings

The previous review had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 (previous) — not repaired, untouched text: line 1734 reads "(Carter (1985); …" with no proposition number (N01).
- N02 (previous) — not repaired, untouched text: lines 261, 491, 1547 still begin "On Tau Ceti's main branch, later than the revision pinned here" (N02).

## Verified sound

| Statement | Instances tried | Values computed (one side / other) | Result |
|---|---|---|---|
| 5.1 method: a `σ`-fixed unit `c` of `k′[C]` is a norm, by GaloisRepresentationsOfUnitaryEigenforms §5.2 (c), (d) | §5.2 (c) at this head: "`R` finite or `ℤ`-adically profinite"; `R = k′[C]`, `C` cyclic of order `|GL_n(k₀)|`, `k′` finite | `|R| = |k′|^{|C|}` finite, so the "finite" branch applies; the renamed branch is not used | citation holds after the renaming |
| 6.1: `P_x(X) = Σ_j (−1)^j q^{j(j−1)/2} t_j X^{N−j}` is `H_{q,N}(t)` of GaloisRepresentationsOfUnitaryEigenforms §1.1 | `N = 1`; `N = 2`; §1.1 line 155 at this head | `X − t₁` both sides; `X² − t₁X + q·t₂` both sides; same formula with `n` for `N` | agrees |
| Description, Layer 7 bullet: nine comparisons, 7.1–7.9 | headings of Layer 7 at this head | 7.1 Weyl modules, 7.2 Harish-Chandra induction, 7.3 Green's characters, 7.4 Steinberg, 7.5 Shintani, 7.6 Jacquet modules, 7.7 Hecke polynomial, 7.8 unitary dual, 7.9 branching: nine of nine | agrees |
| Description and title: counts | the family at this head against the base | 22 READMEs with a last layer of that title; 122 `###` sections in those layers; 243 paragraphs opening **In standard terms.** added (21 in this folder); 30 files, all in the family | agrees |
| Description: three names replaced, "no section number" changed | this README; the diff of the siblings since `c985849` | no occurrence here of "sigma function", "even classes" or "profinite"; only heading texts of §5.3 and §10.8 of GaloisRepresentationsOfUnitaryEigenforms change, numbers kept | agrees; this folder needs no change |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c985849`.

- Source locators checked: none new; the folder's text is unchanged and the sampled sections were not read again.
- Cross-roadmap citations resolved at this head: GaloisRepresentationsOfUnitaryEigenforms §1.1 (line 155) and §5.2 (c), (d) (headings 5.1–5.11 present with the same numbers); CongruencesOfTwistedThetaLifts cites §§6.1, 6.8 of this roadmap, both present.
- Title and description read against the head: the Layer 7 bullet, the counts, the renaming paragraph and "Lean declarations: 0 removed, 0 added" for this folder hold. The quoted description is cut before the bullet on this roadmap's suppliers, which the previous review read and found in agreement with README lines 2057–2063; the folder has not changed since.
- Record against the merge base: Layers 1–6 keep ids and titles; Layer 7 added; nothing removed.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no output (it declares nothing, so no `#check` comparison and no one-tactic probe applies).
- Headline theorems: unchanged; `Suggested.lean` declares nothing and its docstring names each headline with the missing carriers.
- Changes outside the folder: none outside the family's own folders and its index; the index changes one line, on ThetaFunctionsAndUnitsOfCMLattices.
- Overlap check: read FiniteReductiveGroups, IntegralWeylModulesOfGeneralLinearGroups, DeterminantsOfThetaLiftChains (main), DeligneLusztigTheory, LocalFactorsOfTwistsAndTypes, BaseChangeAndGaloisRepresentationsForUnitaryGroups (open and main), as in the previous review; shared objects and owners unchanged: the values of the Steinberg character, owner FiniteReductiveGroups §4.6 (b) (cited); the Iwahori–Jacquet bijection, owner LocalFactorsOfTwistsAndTypes §2.1 (cited); Green's characters and Shintani descent, owner FiniteReductiveGroups §§5.2–5.11 (cited).

Source independence: changed passages only. 0 passages compared, since the folder's text is unchanged since `c985849`; among the literature sources Green (1955) has the largest share, 7 dated citations; its text and contents could not be read. The change adds, removes or reorders no layer.
Research link: Layer 7 identifies the route's objects with Green's characters of `GL_n(𝔽_q)` (Green 1955), Shintani descent (Shintani 1976), Casselman's comparison of Iwahori-fixed vectors with Jacquet modules (Casselman 1980) and Tadić's unitary dual of `GL_N` (Tadić 1986); rests on the README's Summary and Origin lines and on Tadic1986 and Casselman1980 as read.

## Not verifiable

- Carter (1985) (Origin of 7.4): a book with no legal open copy; as in the previous review.
- Shintani (1976), Green (1955), Goodman and Wallach (2009), Fulton and Harris (1991), Bernstein (1984): as in the previous reviews; untouched by this change.
- The description beyond the point where its quotation is cut was not read in this round.
- The seeded sample falls in untouched text and was not read again.

Automatic checks set aside as false positives: when run by hand without the list of the family's folders, the check for changes outside the roadmap folder lists the 29 files of the sibling roadmaps and the family index, which are the pull request's own.

## Source issues

- none

## For the human reviewers

- Not tested: Green (1955), the literature source cited most in the README (7 dated citations), could not be read; wording and arrangement were not compared with it. Layer 7 follows the roadmap's own layer order.
