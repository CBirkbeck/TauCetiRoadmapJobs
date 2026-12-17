# Review of ArithmeticGaloisDuality (pull request #6704 at 2e1b24c)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9c74256`, and this round reads the pull request's title and description against the head. What they say of this roadmap is true at this head: §D7.6a is the one section added, and the description now states the overlap with HeckeIdealsAndTaylorWilesRelations 10.1 that the previous review asked for. Accepted with no finding, one small correction (the count in "except in eleven roadmaps" is contradicted by the list that follows it and by the head) and two format notes carried over. One fact is left for the human reviewers.

## C01 — The description says the text is carried unchanged from #3027 "except in eleven roadmaps", but lists twelve, and a thirteenth differs

A reader who wants to know where this part departs from the originating pull request is told eleven roadmaps, and so cannot tell whether the list is complete. The sentences that follow name twelve: AnabelianGeometryAndNonabelianChabauty, PadicFamilies, WachLatticesOverTheCyclotomicTower, StableHomotopyKTheory, ArithmeticKTheory, DeformationAndDerivedPatchingAlgebra, GlobalGaloisDeformations, IntegralIwasawaTheory, PadicHodgeTheory, LubinTateFormalModulesAndQuasiCanonicalLifts, PhiGammaModulesAndIwasawaCohomology and VonNeumannAlgebras. Comparing each folder of this head with the head of #3027 (`5181fd7`) gives one more: in AutomorphicGaloisRepresentations the sentence on a fixed lattice reads "PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a" here and "§§6.0–6.1" there. ArithmeticGaloisDuality itself is identical to #3027's text, as the description implies, and KatoEulerSystems differs only by what `main` has gained.

The text would be right as "except in thirteen roadmaps", with one more sentence, for example: "In AutomorphicGaloisRepresentations, the sentence on a fixed lattice also cites PhiGammaModulesAndIwasawaCohomology §6.4a for the filtered reduction, where #3027 cites §§6.0–6.1 alone."

## N01 — In the source list of §D7.6a (line 6230), Milne's Theorem 4.10 (a) is cited at p. 56; the theorem opens on printed p. 56 but part (a) is on printed p. 57. "pp. 56–57" would be exact.

## N02 — Untouched text: Layer D7, *Module-derived limits and the explicit tower API* and its echoes (lines 4623–4624, 4646, 7685–7686, 7928) name `Tower.toModuleFunctor`, `Tower.limComparison` and `Tower.limOneComparison` without their namespace; at the pin they are `TauCeti.CompactCoefficients.Tower.*` (file `TauCeti/Algebra/Category/ModuleCat/Tower/AddCommGroup.lean`).

## Previous findings

The previous review had no finding; its small correction and two format notes:

- C01 — repaired: the description now has "Likewise, the family roadmap HeckeIdealsAndTaylorWilesRelations states on `main`, in its 10.1 (a)–(c), the limits, the perfect pairing … until that change merges, both roadmaps state the duality."
- N01 — not repaired: "Theorem 4.10 (a), p. 56" still stands at line 6230; written again above as N01.
- N02 — not repaired: the three tower names still lack their namespace; written again above as N02.

<details><summary>What was checked</summary>

The worker's automatic checks all passed at this head; their one note is about the form of the import header and is not a remark. The elaboration of `Suggested.lean` gives 12 `sorry` warnings and no other message. The dependency check shows no upward or cyclic edge. The folder is byte-identical to the one the previous review read, so no passage was reviewed again; the commits since changed only other folders of this pull request, and the pull request changes nothing outside its own roadmap folders. The title and description were read against the change and the head: the counts of the title, the bullet for §D7.6a, the sentences on HeckeIdealsAndTaylorWilesRelations 10.1 (read on `main` and at the head of #3027), and the comparison with #3027's text (C01).

</details>

## Verified sound

| Statement | Instances tried | Computed: one side | Computed: other side | Result |
|---|---|---|---|---|
| Title: "19 sections in twelve roadmaps" | sections per roadmap in the description's bullets | 5 + 3 + 2 + 9 × 1 = 19 sections | 3 + 9 = 12 roadmaps; 3 more with citations only; 15 folders changed at the head | agrees |
| Description: "ArithmeticGaloisDuality §D7.6a: Poitou–Tate duality for the `Ш` kernels of a lattice" | headings added against the merge base | one heading added, `### D7.6a` (README line 6174); 88 insertions, 3 deletions; no layer or Lean declaration changed | description names one section, no Lean change for this folder | agrees |
| Description: 10.1 (b), (c) and the case `Σ = S` of (a) become corollaries of §D7.6a in #3027 | HeckeIdealsAndTaylorWilesRelations README on `main` and at `5181fd7` | `main`: no mention of §D7.6a; "It owns 3.13a, 4.2a, 9.9 and 10.1" (line 772) | `5181fd7`: `*Corollary of:*` §D7.6a (line 731); "10.1 (b), (c) and the case `Σ = S` of 10.1 (a) follow" (line 854) | agrees |
| Description: "except in eleven roadmaps" | `git diff --shortstat` of each folder, this head against `5181fd7` | twelve named in the list; AutomorphicGaloisRepresentations differs by 1 line; ArithmeticGaloisDuality by 0 | "eleven" | C01 |
| §D7.6a Check 2 (cited by the description's bullet): 3 is a cube modulo 61 | powers of 3 modulo 61 | `3⁴ = 81 ≡ 20`, `3⁵ ≡ 60 ≡ −1`, `3¹⁰ ≡ 1`, so `3²⁰ ≡ 1` | `(61 − 1)/3 = 20`: cube iff `x²⁰ ≡ 1` | true |

The rows for the untouched statements stand as in the previous review, of `9c74256`.

No changed section cites another roadmap (the folder is unchanged), so there is no citation table this round; the five citations of §D7.6a stand as tabled in the previous review.

- Source locators checked against the text: none this round (no changed passage; the seeded sample falls outside the change); venues read from the texts for the `Scope:` line: 3 (Kolster–Movahhedi title page, Lim arXiv v3 header, Milne copyright page).
- Library declarations opened: none this round.
- Cross-roadmap citations resolved: HeckeIdealsAndTaylorWilesRelations 10.1 on `main` and at the head of #3027 (inward).
- Record of layers: 8 layers at the merge base, the same ids and titles at the head; one heading added, none removed.
- Dependency check: `depcheck: 41 roadmaps, 151 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/ArithmeticGaloisDuality/Suggested.lean`: 12 `sorry` warnings, no other message; the file is unchanged, so no signature was compared again.
- Changes outside the folder: none beyond the pull request's own roadmap folders.

Overlap check: read SelmerIwasawaCohomology, ArithmeticGaloisRepresentations, InverseGaloisAndArithmeticFundamentalGroups; nothing shared with them. Outside those lists, the `Ш` kernels of a lattice are shared with HeckeIdealsAndTaylorWilesRelations 10.1 on `main`, owner ArithmeticGaloisDuality §D7.6a, as the description now states. No open pull request drops or alone defines an id this README cites; #3027 adds §D7.6a too with identical text in this folder, and the description says this part merges first.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round (previous review: 5 passages with 3 sources, none shared). The arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: §D7.6a is the kernel form of Poitou–Tate duality for `ℤ_p`-lattices: Tate's finite-level theorem (Milne 2006, I.4.10) passed to the limit, as in the derived duality of Nekovář (2006) and Lim (2012); for `T = ℤ_p(i)`, (d) is the étale wild kernel sequence of Kolster–Movahhedi (2000). Rests on README §D7.6a and the three texts read.

Scope: mainstream mathematics — §D7.6a, the one addition, is Poitou–Tate duality for lattices: Milne, *Arithmetic Duality Theorems* (Academic Press 1986; 2nd ed. BookSurge 2006, copyright page read); Kolster–Movahhedi, Ann. Inst. Fourier 50 (2000), title page read; Nekovář, Astérisque 310 (2006), venue from the README only; Lim, arXiv v3 read. No source by the pull request's author.

## Not verifiable

- Nekovář, *Selmer complexes*, Proposition 5.4.3 (i): not opened; read only as Lim's introduction quotes it, which is how §D7.6a cites it. Its venue was not verified from the text.
- The journal of the published version of Lim's paper, and its numbering against arXiv v3, which the README links: only arXiv v3 was read.

## Source issues

- none

## For the human reviewers

- After this merge and until #3027 merges, `main` states the lattice `Ш` duality twice: ArithmeticGaloisDuality §D7.6a and HeckeIdealsAndTaylorWilesRelations 10.1 (a)–(c), whose ownership paragraph claims 10.1. The description now says so; whether that interval is acceptable is yours to decide.
