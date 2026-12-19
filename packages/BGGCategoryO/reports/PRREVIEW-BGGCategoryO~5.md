# Review of BGGCategoryO (pull request #7170 at 211c0a8)
**Verdict:** accepted

**Summary.** Accepted: the one line changed since the previous review marks the roadmap as core in `TauCetiRoadmap/BGGCategoryO/metadata.toml`, which is right for a roadmap in the representation theory of Lie algebras; the README and `Suggested.lean` are unchanged, the file still elaborates with `sorry` as its only warning, and the dependency check shows no upward or cyclic supply. The previous review had no finding to carry. There are no small corrections and no format notes. Left for humans as before: Humphreys, the most-cited source, and Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott could not be read here.

## Previous findings

- none: the previous report, of `3f835ad`, had no finding, no small correction and no format note; its two questions for the author stand below, the passages they concern being unchanged.

## Questions for the author

- §4.3 cites "Soergel Theorem 12 and the Bemerkung after it" for `V ∘ Θ_s ≅ C ⊗_{C^s} V`, and §4.4 cites "Soergel Theorems 10 and 11" for the equivalences of blocks. Is that the paper's numbering? Soergel 1990 could not be read here (the publisher refuses the request), so the assignment of the three numbers is still unchecked.
- §0.2 cites "Humphreys Theorem 3.3" for the fact that every simple object of `O` has endomorphism ring `k`; §2.2 cites the same theorem for `Ext^1_O(M(μ), M(λ)^∨) = 0`. Is the first locator intended? Humphreys could not be read here.

## Verified sound

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| `core = true` in `metadata.toml` | topic `math.RT`; what the roadmap builds; KacMoody on main | category `O`, Verma modules, Koszul duality: algebra; KacMoody's file has the same two lines; the key is written after the topic, never `false` | correct | none |
| §1.5 and Lean `isIrreducible_vermaModule_iff` (unchanged; the roadmap the key classifies) | `sl₂`, `λ = n ∈ ℕ`; `λ = −1`; `λ = 1/2` | `⟨λ+ρ, α^∨⟩ = n+1 > 0`: not antidominant, `M(n) ⊋ M(−n−2)`; `0`, `3/2` not positive integers: antidominant, `M(λ)` simple | holds | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `3f835ad`.

- The change since `3f835ad`: one inserted line in `TauCetiRoadmap/BGGCategoryO/metadata.toml`; `README.md` and `Suggested.lean` identical; nothing changed outside the roadmap folder.
- Source locators checked against the text: 0 (no passage of the README or the Lean file changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 0 new; the definition `IsAntidominant` of `Suggested.lean` was read for the row above.
- Cross-roadmap citations resolved: the nine citations of SoergelBimodules §§1.2, 1.3, 1.4, 4.2, 4.5 (in the needs of §§4.3, 5.2, 6.2), against the head of the open pull request that adds SoergelBimodules: all five sections exist there under those ids (Bott–Samelson and Soergel bimodules; standard filtrations and the character; Soergel's theorems; Hard Lefschetz, Hodge–Riemann and Soergel's conjecture; Soergel's conjecture over fields of characteristic zero). No needs line of SoergelBimodules names BGGCategoryO, so there is no cycle.
- Dependency check output: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check output: nine lines `UNRESOLVED: … SoergelBimodules §… : no roadmap has that name` (lines 675, 676, 766, 822 of the README), no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; set aside below.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the eleven `sorry` warnings; no `set_option`, no sorried data.
- Pull request text: title and description read against this head; the description does not mention `metadata.toml`, and nothing it says is changed by the core key. No sentence contradicts this head.

No section changed, so there is no changed section citing another roadmap and the table of supplier citations of changed sections has no row:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |

Overlap check: read SoergelBimodules, KacMoody, LieHighestWeight (scope as recorded in the previous rounds; the change moves no ownership). Soergel bimodules and Soergel's conjecture: SoergelBimodules. Kac–Moody algebra, invariant form: KacMoody. Nothing else shared.

Source independence: changed passages only; the change adds no prose, so 0 passages compared with 0 sources; largest share Humphreys, about 76 of 136 locators in the layers, text unreadable; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layer 5 extends the Kazhdan–Lusztig multiplicity theorem to all blocks by Soergel's functor (Soergel 1990) and grades the principal block through Elias–Williamson (2014, Theorem 1.1); Layer 6 is the Koszul duality of Beilinson–Ginzburg–Soergel (1996, Theorems 1.1.1, 1.1.3). Rests on the sources read (BGS, Elias–Williamson).

Scope: mainstream mathematics — BGS, J. Amer. Math. Soc. 9 (1996) (read: first page of the text); Bernstein–Gelfand, Compositio Math. 41 (1980) (read: running head, Numdam); Elias–Williamson, Ann. of Math. 180 (2014) (arXiv text read); Humphreys, AMS GSM 94 (2008), not opened. The author `kim-em` is an author of no cited source.

## Not verifiable

- Humphreys, GSM 94: no legal copy readable here; its locators remain unchecked, as in the previous rounds.
- Kumar 2002 (Birkhäuser): paywalled; Definition 1.5.6 and Corollary 3.2.10 (§1.1) are unchecked.
- Soergel 1990 (J. Amer. Math. Soc. 3): the publisher refuses the request; Endomorphismensatz 3 and Bemerkung 2 (§4.1) are unchecked.

Automatic checks set aside as false positives: the check that every cross-roadmap citation on a needs line names an existing roadmap reported the nine citations of SoergelBimodules as naming no roadmap; it looks only at the roadmaps on main, while SoergelBimodules is a new roadmap added by an open pull request, which the description names as a supplier merging first, and the cited sections exist at that head.

## Source issues

- none

## For the human reviewers

- Not tested: Humphreys, the source with the largest share (about 76 of 136 locators), could not be read here, so wording and arrangement were compared with it through its section numbers only; Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott were not read either.
- Licence: the description says the author read "the 2008 preprint version" of Humphreys' book; the status of that copy was not settled here.
