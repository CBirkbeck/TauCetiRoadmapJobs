# Review of BiserialAlgebras (pull request #9357 at a2f0934)
Folder: `TauCetiRoadmap/RepresentationTheory/BiserialAlgebras/`
**Verdict:** needs changes

**Summary.** An incremental re-review of the 64 lines changed since `d130ecf`. The repairs are mathematically right: the descent to 𝕜Q/I in §4.3, the edge-counting rule of §4.6 and the new arbitrary-field brick criterion of §4.12 all held under the instances I computed, and the earlier finding on QuiverRepresentations Layer 3 is repaired in substance. One finding blocks, a one-line fix: the rewritten `*Needs:*` line of §4.3 names QuiverRepresentations §3.2 in a form the repository's tools do not read, so that supplier edge is lost. There are three format notes, none blocking, and three facts for the human reviewers.

## R01 (P2) — The `*Needs:*` line of §4.3 cites QuiverRepresentations §3.2 as a bare "§3.2" in a later clause, and the supplier edge is not recorded

The project schedules §4.3 from this line. It reads (line 195) "QuiverRepresentations §1.1 supplies the equivalence for path algebras and §3.2 supplies admissible presentations." The "§3.2" stands without the roadmap's name, after intervening words, and this roadmap has a §3.2 of its own (relations and filtration subquotients). I ran the content repository's citation reader on the README at this head: for line 195 it returns the own sections 0.1, 2.1, 3.1, 4.2 and the single supplier citation QuiverRepresentations §1.1. QuiverRepresentations §3.2 is not returned at all, so §4.3 can be scheduled before the section that supplies admissible presentations and bound quiver algebras, and no check reports it. The mathematics of the citation is right: QuiverRepresentations §1.1 on `main` gives the equivalence of representations with left modules over the path algebra, and its §3.2 gives admissible presentations and that 𝕜Q/I with I admissible is basic with radical the image of the arrow ideal.

The smallest change is the citation in list form with the roadmap's name and a double sign, for instance: "*Needs:* §§0.1, 2.1, 3.1 and 4.2 for the presentation, valency, lines and windings; QuiverRepresentations §§1.1 and 3.2 for the path-algebra equivalence and admissible presentations." The supplier table (line 553) already writes it that way.

## N01 — The kept anchor for the old Layer 4 heading stands inside §4.3, with a link line under it

Lines 184–185 put `<a id="layer-4-special-biserial-modules-and-their-homomorphisms"></a>` and a link "Layer 4 overview and classification" in the body of §4.3, so an old link lands in the tree-module section and §4.3 opens with a navigation line. The anchor line belongs directly before the `## Layer 4` heading (line 144), and the link line can then go. No roadmap on `main` links to the old anchor.

## N02 — The Summary still does not mention the almost-split sequences, tree modules or brick finiteness

Carried from the previous review: one clause in the opening Summary would tell a reader that Layer 4 now carries them.

## N03 — §4.11 uses ArtinAlgebras §4.2 in the sentence after its `*Needs:*` line, which no longer lists it

The split of the paragraph left "Apply additivity of Ext¹ and the stable duality formula of ArtinAlgebras §4.2" (line 326) outside the `*Needs:*` line (line 324). The citation is still read as one of §4.11, and §4.10, which the line lists, needs the same section, so nothing is unsupplied; adding "and ArtinAlgebras §4.2" to the line would make it complete.

## Previous findings

- R01 — repaired: §4.3 now cites "QuiverRepresentations §1.1 … and §3.2", proves the descent to 𝕜Q/I itself, and the table row reads "QuiverRepresentations §§1.1 and 3.2"; the form of the new line is R01 of this report.
- C01 — repaired: the docstring now reads "Auxiliary coordinate step for §4.4 … The tree application separately identifies these classes with overlap components."
- C02 — repaired: §4.12 has a paragraph "Arbitrary fields" deducing the criterion over any 𝕜 from §4.5 and the algebraically closed case; checked below.
- C03 — partly repaired: the anchor line exists but under §4.3, not before the Layer 4 heading; N01.
- C04 — repaired: §4.6 cites "ArtinAlgebras §§4.1–4.2"; the table row no longer lists §1.5.
- C05 — repaired: "Include projective types as sinks and count edges, so a nonzero projective first syzygy gives length one."
- N01 — repaired: [CPS] Canad. J. Math. 73 (2021), 249–292 and [STV] Math. Z. 299 (2021), 2405–2417, both confirmed against the Crossref records.
- N02 — repaired: sources and remarks now stand on `Sources:` lines or in separate sentences after the `*Needs:*` lines of §§4.3–4.12.
- N03 — not repaired: the Summary is unchanged; N02 of this report.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 4.12 arbitrary fields: a brick band gives infinitely many bricks | 𝔽₂ with empty list, then list {t+1}; ℝ-Kronecker band | 1+t; 1+t(t+1)=t²+t+1, irreducible; every factor g of 1+t∏f has g(0)=1≠0 and is coprime to each f; End M(b,𝕜[t]/(f)) = 𝕜[t]/(f), a field | holds over every field, finite ones included | none |
| 4.12 arbitrary fields: no brick band gives finitely many bricks | 𝕜[x]/(x²) over 𝔽₂; passage to the closure for B=A/L | no band; bricks: the simple only (End of the regular module has dimension 2); brick test for strings and bands is a condition on words (§4.5), same monomial relations over the closure | holds; both sides finite in the instance | none |
| 4.12 inversion identifies at most two parameters | f=t−λ | f*=t−λ⁻¹ by §3.1; the classes {f,f*} have at most two members, so infinitely many f give infinitely many modules | holds | none |
| 4.6 longest path with projective sinks | X projective; ΩX projective nonzero; ΩX=U⊕P with ΩU projective; 𝕜[x]/(xᴺ), r<N, 2r≠N | lengths 0, 1, 2 against projective dimensions 0, 1, 2; a 2-cycle between lengths r and N−r, dimension infinite | agree | none |
| 4.3 descent to C=𝕜Q/I | I=0; a representation not killed by I; morphisms | C=𝕜Q and the descent is the identity; no C-module arises, as the path test requires; Hom over C equals Hom over 𝕜Q since 𝕜Q→C is onto | holds | R01 (form of the citation only) |
| `TreeOverlap.componentCoordinates` | statement unchanged; docstring only | elaborated type as in the previous review | unchanged | none |

The rows for the untouched statements stand as in the previous review, of `d130ecf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.3 | QuiverRepresentations §1.1 | yes | yes | equivalence of representations with left modules over the path algebra |
| 4.3 | QuiverRepresentations §3.2 | yes | yes | admissible presentations, bound quiver algebras; the citation is not read from the line: R01 |
| 4.5 | ArtinAlgebras §§0.1–0.6 | yes | yes | local endomorphism rings, radical ideal |
| 4.6 | ArtinAlgebras §§4.1–4.2 | yes | yes | projective covers of modules, minimal presentation, transpose |
| 4.7 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | as in the previous review |
| 4.8 | ArtinAlgebras §§3.3 and 4.1–4.3 | yes | yes | as in the previous review |
| 4.9 | ArtinAlgebras §§0.6 and 5.1–5.3 | yes | yes | as in the previous review |
| 4.10 | ArtinAlgebras §§3.1 and 4.1–4.2 | yes | yes | as in the previous review |
| 4.11 | ArtinAlgebras §4.2 | yes | yes | cited in the sentence after the `*Needs:*` line: N03 |

- Cross-roadmap citations resolved on `main`: QuiverRepresentations §§1.1 and 3.2 opened and read; the ArtinAlgebras headings 0.1–0.6, 4.1, 4.2 confirmed present. The citation reader was run on the README at this head: 19 supplier citations in Layer 4, none dropped as ambiguous, one not read (R01).
- Source locators: none new; the [STV] locator of §4.12 is unchanged and stands as read in the previous review. The two journal references added were confirmed (Crossref: Canad. J. Math. 73, 249–292; Math. Z. 299, 2405–2417).
- Automatic checks at this head: the build, the dependency check (`depcheck: 169 roadmaps, 952 edges, 0 problem(s)`), the section check (`sections: 0 finding(s) against 83b55e7459fb (CYCLE, UNRESOLVED and HELD block)`) and the supplier-gap check passed. One form check flagged the anchor line of N01.
- Elaboration of `Suggested.lean`: ten `sorry` warnings, no error, no `set_option`; the change there is one docstring.
- Fingerprints: five transitions, Layer 4 strengthened, 4.1, 4.2, [BR87] and [Kr91] editorial; the record agrees with the check and with the text. No change outside the folder.
- Pull request text: the title and description agree with this head; the description states the descent of the brick criterion to arbitrary fields.
- Filed text: none found.

Overlap check: read QuiverRepresentations, ArtinAlgebras and SpeciesAndHereditaryArtinianRings on `main` (as in the previous review; the change adds no object); nothing shared.

Source independence: changed passages only; the three changed passages of mathematics (the descent in §4.3, the edge rule of §4.6, the arbitrary-field paragraph of §4.12) are the roadmap's own deductions and cite no new locator, so no passage was set beside a source this round; no layer added, removed or reordered; [Kr91] and [CB89M] could not be read.

Research link: The new sections state the tree-module Hom basis (Crawley-Boevey 1989, Krause 1991), the almost-split sequences of string algebras (Butler–Ringel 1987), extension bases for gentle algebras (Çanakçı–Pauksztello–Schroll) and brick finiteness of special biserial algebras (Schroll–Treffinger–Valdivieso); rests on the README's references and the three texts read.

Scope: mainstream mathematics — Butler–Ringel, Comm. Algebra 15 (1987); Krause, J. Algebra 137 (1991) and Crawley-Boevey, J. Algebra 126 (1989), by their Elsevier DOIs; Çanakçı–Pauksztello–Schroll, Canad. J. Math. 73 (2021) and Schroll–Treffinger–Valdivieso, Math. Z. 299 (2021), by their Crossref records.

## Filed text

Filed text: none found.

## Not verifiable

- [Kr91] pp.187–193 (cited in §§4.3–4.4): paywalled, and the repository copy is on a host with no licence class; not read.
- [CB89M] pp.259–263 (cited in §4.4): paywalled; not read.

## Source issues

- none

## For the human reviewers

- Licence: [Kr91] links a Paderborn University Library record and PDF (README references); the host could not be classified and the text was not read.
- Licence: [BR87] was read, in the previous review, from the German National Library scan linked in the README references.
- Scope: several statements of §§4.4–4.12 are given as the roadmap's own deductions, not located in a source: the nilpotence bound, the syzygy iteration rules, the commutative-ring form, the inflation sequence, and the arbitrary-field forms, now including the brick criterion of §4.12.
