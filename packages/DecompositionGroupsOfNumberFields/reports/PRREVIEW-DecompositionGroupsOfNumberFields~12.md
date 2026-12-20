# Review of DecompositionGroupsOfNumberFields (pull request #6684 at e814744)
**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of a seven-line change, which widens the page locator in the second Check of §4.2 to "pp. 422–423" and adds a citation of the errata of Neukirch–Schmidt–Wingberg, with its reference entry. The errata were read and carry the entry as cited. No finding remains. There is one small correction, carried over (the locator into Hoshi–Nishio 2022 still could not be opened), and one format note, neither blocking. The three questions for the human reviewers stand.

## C01 — The existence of outer automorphisms for `κ/ℚ_p` quadratic rests on a locator that was not opened

The second Check of §4.2 (line 597) says outer automorphisms of `G_κ` "exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]"; this head leaves the sentence as it was. The article (Res. Number Theory 8 (2022), Paper 56) is behind the publisher's wall, so the lemma number and its hypotheses were again not checked. The claim carries no target. If the lemma's hypothesis is wider or narrower than "quadratic" (even degree, abelian over `ℚ_p`), give it as the source does; a theorem number from the article's introduction would be easier for a reader to find.

## N01 — The Check of §4.2 uses `ψ`, `W` and `V` without saying what they are

Lines 599–600 ("its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`") take the three letters from Ishii's note: `V` is the wild inertia subgroup of `G_{ℚ_p}`, `W` the free pro-`p` operator group of rank two over the tame quotient that surjects onto `V`, and `ψ` the automorphism the book builds on it. The errata now cited name the free group `F` instead, so a reader who follows that citation meets different letters. A clause naming them, or the plain statement "the automorphism it builds on the free operator group does not induce one of `G_{ℚ_p}`", would let the Check be read without either text.

## Questions for the author

- Does Hoshi–Nishio 2022, Lemma 2.4, state the existence of an outer automorphism under exactly "`p` odd, `[κ : ℚ_p] = 2`"? The text could not be read (C01).

## Previous findings

- C01 — not repaired: "which exist for `p` odd and `κ/ℚ_p` quadratic [Hoshi–Nishio 2022, Lemma 2.4]" is unchanged and the article is still unreadable; written again as C01 above.
- N01 — not repaired: "its automorphism `ψ` does not preserve the kernel of `W/W³ → V/V³`" still leaves the three letters unnamed; written again as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2 second Check, "the official errata record this [NSW errata]" | the errata file at the URL of the reference entry, 3 pages | entry "p. 422–423 (noticed by S. Ishii)": the construction of a nontrivial outer automorphism of `G_{ℚ_p}` contains a mistake; `ψ` of p. 422 does not induce the claimed automorphisms (NSW errata lines 20–22, again 92–94) | the errata say what the README attributes to them; the entry's label is as the reference quotes it | none |
| 4.2 second Check, locator "NSW VII §5, pp. 422–423" | Ishii's note and the errata | the note cites p. 422, second paragraph, and the last paragraph of p. 423 (Ishii2026 lines 50, 66); the errata entry is headed p. 422–423 | the two pages are the ones both texts name | none |
| References, entry [NSW errata] | title, maintainer, URL | file header: errata for *Cohomology of Number Fields*, Online Edition 2.3, May 2020, comments to A. Schmidt; host is Schmidt's page at Heidelberg | entry agrees with the file | none |
| 4.2 second Check, sentence on `κ/ℚ_p` quadratic | — | locator not opened | not verifiable | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `455922e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | LocalAnabelianGeometry §§2.1–2.3 | yes, main | yes | unchanged *Needs:* line; as in the previous review |
| 4.2 | ArithmeticGaloisRepresentations §2.1 (*The local embedding*) | yes, main | yes | the bold label *The local embedding* defines `GaloisRep.localEmbeddingMap` there, a proposed name of that roadmap |
| 4.2 | LocalGaloisGroups Layer 0 | yes, main (under `Completed/`) | yes | `TauCeti.localCyclotomicCharacter` |
| 4.2 | LocalFieldsRamification | yes, main (under `Completed/`) | yes | `TauCeti.IsArithFrobeniusLift` |

- Source locators checked against the text: 2 (the errata entry; the two pages of NSW as Ishii's note and the errata name them); 1 not readable (Hoshi–Nishio Lemma 2.4).
- Library declarations opened at the pin: none new; the change touches no Lean statement.
- Cross-roadmap citations resolved: the 4 rows above, on main.
- Dependency check: `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.
- Automatic checks: all passed. Elaboration of `TauCetiRoadmap/DecompositionGroupsOfNumberFields/Suggested.lean`: succeeded, `sorry` the only warning (8 admitted theorems).
- Files outside the folder: none. Pull request text against this head: no sentence contradicted; the change alters nothing the title or description describe.

Overlap check: read LocalAnabelianGeometry, FilteredLocalGaloisGroups and LocalAnabelianGeometryPartII on main, and the open roadmaps NeukirchUchida and StableSetsOfPrimes, as in the previous review; the trivial centre of `G_k` for a number field is AnabelianGeometryAndNonabelianChabauty §3.9's, and §1.3 and the scope say so; nothing else shared. The other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only: 1 passage compared with 2 sources (the NSW errata, Ishii's note), none shared (the added clause is seven words of the roadmap's own); largest share NSW, 16 of 32 locators, text and contents not readable; no layer added, removed or reordered.

Research link: Layers 1, 3 and 4 are the local half of the Neukirch–Uchida theorem (Neukirch 1969, 1977; Uchida 1976), the input of the global theorem (the open roadmap NeukirchUchida) and of its m-step solvable form (Saïdi–Tamagawa 2022, read as arXiv v2); rests on the README and the texts read.

Scope: mainstream mathematics — Neukirch, Invent. Math. 6 (1969) and J. reine angew. Math. 238 (1969), read on the GDZ scans; Neukirch, Astérisque 41–42 (1977), read on Numdam; Neukirch–Schmidt–Wingberg, Springer Grundlehren 323 (2008), on its author's page, text not read; the pull request's author is none of these authors.

## Not verifiable

- Hoshi–Nishio 2022, Lemma 2.4 (the Check of §4.2): behind the publisher's wall; no legal copy was read.
- NSW VII §5, pp. 422–423: no legal copy of the book was read, so the construction itself was not compared with the note's and the errata's account of it; the README attributes the claim to those two texts.
- Saïdi–Tamagawa 2022, journal version; Jarden–Ritter 1979, Uchida 1977 and the repository `adamtopaz/NeukirchUchida`: as in the previous review, not opened.

## Source issues

- **Error** in NSW at VII §5, pp. 422–423: the source says a certain homomorphism of a free operator group induces automorphisms giving a nontrivial outer automorphism of `G_{ℚ_p}`; it should be that this homomorphism induces no such automorphisms, so the construction fails; affects the proof; corrected in print at the authors' errata, entry "p. 422–423" (as the errata and Ishii's note report it; the book itself was not read).

## For the human reviewers

- Provenance (README, the section before References) says the author of `adamtopaz/NeukirchUchida` (Apache-2.0) has agreed to its use, that the route here differs, and where the two overlap (§§0.3, 1.2, 2.2, 3.2, 4.2). The repository was not read; no Lean statement was compared with it.
- Not tested: NSW carries the largest share of the locators (16 of 32) and could not be read, so wording and arrangement were not compared with it. Layers 0, 2 and 4 draw on other sources, and §1.4 precedes §3.2 against NSW's numbering.
- The References list an unrefereed note on its author's page ([Ishii 2026]), cited in a Check of §4.2; the book's errata now confirm its point. LocalAnabelianGeometry on main (its line 858) cites the same passage of NSW for `Out(G_{ℚ_p}) ≠ 1`.
