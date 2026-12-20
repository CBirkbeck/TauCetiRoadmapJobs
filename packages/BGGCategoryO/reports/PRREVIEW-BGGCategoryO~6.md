# Review of BGGCategoryO (pull request #7170 at f308064)
**Verdict:** accepted

**Summary.** Accepted: the sixteen lines changed since the previous review only correct source locators (Soergel's paper in §§4.3 and 4.4, Humphreys in §§0.2 and 2.2), and no statement changed. The four Soergel locators were read in the 1989 Max-Planck-Institut preprint of the paper and are right; the two Humphreys locators could not be read here. There is one small correction (the reference entry for Soergel still lists the old locators) and no format note. Left for humans as before: Humphreys, the most-cited source, could not be read.

## C01 — The reference entry for Soergel's paper still lists the locators as they were before this change

A reader who goes from §4.3 or §4.4 to the list of references finds, for Soergel, "Struktursatz 9, Theorems 10–12" (in `## References`, line 1131). After this change no layer cites Theorem 12, and the layers cite three places the entry does not name: §2.4 with Korollar 1 of Theorem 10 (§4.3), the Bemerkung after Theorem 11 and Endomorphismensatz 7 (§4.4). The entry would be right as "Endomorphismensatz 7, Struktursatz 9, §2.4 Theorem 10 and Korollar 1, Theorem 11 and the Bemerkung after it".

## Previous findings

- none: the previous report, of `211c0a8`, had no finding, no small correction and no format note. Its two questions for the author are answered by this change: §4.3 now reads "Soergel §2.4, Theorem 10 and its Korollar 1", §4.4 "Soergel Theorem 11 and the Bemerkung after it" (both verified below), and §0.2 "Humphreys Theorem 1.3" (not readable here).

## Verified sound

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| §4.3, `V ∘ Θ_s ≅ C ⊗_{C^s} V` (locator changed) | `sl₂`, `M = M(0)`, `M(−2)`, `L(0)` | `Θ_s M(0) = Θ_s M(−2) = P(−2)`, `V P(−2) = C`, dim 2; `C ⊗_K K = C`, dim 2. `Θ_s L(0) = 0` and `V L(0) = 0` | holds; Soergel Korollar 1 of Theorem 10 states it | none |
| §4.4 route, translation onto a wall is restriction of scalars under `V` (sentence added) | `sl₂`, wall `−ρ`, `P(−2)` | `T P(−2) = M(−1)²`, `V = K²`; `Res` of `C = K[x]/(x²)` to `C^W = K` is `K²`; multiplicity `2 = #W_λ` | holds; Soergel Theorem 10 i.) | none |
| §4.4, block equivalence, dominant (Soergel) against antidominant (README) labelling | `λ_anti = w_Λ · λ` | `S ∩ W_{λ_anti} = w_Λ(S ∩ W_λ)w_Λ`, an isomorphism of Coxeter systems fixes `w_Λ`; `L(x w_Λ · λ) ↦ L(x′ w_Λ′ · λ′)` | the two statements agree | none |
| §2.2, `dim Hom(M(μ), M(λ)^∨) = δ`, `Ext^1 = 0` (locator narrowed) | `sl₂`, `λ = 0`, `μ = −2, 0` | socle of `M(0)^∨` is `L(0)`: `Hom(M(−2), M(0)^∨) = 0`, `Hom(M(0), M(0)^∨) = K`; `Ext^1(L(−2), M(0)^∨) = 0` since `K = Hom(L(−2), L(−2)) → Ext^1(L(−2), L(0)) = K` is onto | holds | none |
| §0.2, simple objects have endomorphism ring `k` (locator changed) | `sl₂` over `ℚ`, `L(0)`, `L(1)` | `End = ℚ` in both (highest weight space of dimension 1) | holds | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `211c0a8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.2 | KacMoody §3.4 | yes, on main: "Restricted and contravariant duals" | yes | unchanged citation |
| §2.2 | KacMoody §3.4 | yes, on main | yes | unchanged citation |
| §2.2 | LocallyAnalyticRepresentationsOfLocalGroups §4.4 | yes, on main: "The restricted BGG duality" | yes | unchanged citation |
| §4.3 | SoergelBimodules §§1.2–1.4 | yes, at the head of the open pull request that adds SoergelBimodules | yes: Bott–Samelson and Soergel bimodules, filtrations and character, Hom formula and classification | named in the description as merging first |
| §4.3 | SoergelBimodules §4.5 | yes, at that head | yes: Soergel's conjecture over fields of characteristic zero | as above |
| §4.4 | ReflectionInvariantTheory §3.1 | yes, on main: "Chambers and the Coxeter presentation" | yes | unchanged citation |

- Source locators checked against the text: 8 in Soergel's paper, read in the preprint MPI/89-46 (Soergel line N of the worker's extraction): §2.4, Theorem 10 and Korollar 1 (lines 631–651); Theorem 11 and the Bemerkung after it, which gives the Verma modules (lines 659–665); Endomorphismensatz 7 (line 405); Struktursatz 9 (line 547); the use of Theorem 10 to reduce to regular `λ` in the proof of Theorem 11 (lines 673–676); and, from the previous report's unverified list, Endomorphismensatz 3 with Bemerkung 2 (lines 195–204), Struktursatz 2 and Proposition 1 (lines 174–182). Theorem 12, the locator §4.3 had before, is the action of the Weyl group on Grothendieck groups (line 693), so the correction was needed.
- Library declarations opened at the pin: 0 (no Lean statement changed).
- Cross-roadmap citations resolved: the six of the table above.
- Dependency check output: `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check output: nine lines `UNRESOLVED: … SoergelBimodules §… : no roadmap has that name` (README lines 675, 676, 768, 824); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; set aside below.
- Elaboration: `lake env lean` on `Suggested.lean` gives eleven `sorry` warnings and nothing else; the file is unchanged since `211c0a8`.
- Pull request text: the title and description read against this head; the change corrects locators only and no sentence of the description is contradicted.
- Nothing changed outside the roadmap folder since `211c0a8`; `metadata.toml` still has `core = true`.

Overlap check: read SoergelBimodules, KacMoody, LieHighestWeight (scope as recorded in the previous rounds; the change moves no ownership). Soergel bimodules and Soergel's conjecture: SoergelBimodules. Kac–Moody algebra, invariant form: KacMoody. Nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (Soergel, preprint), none shared; largest share Humphreys, about 76 of 136 locators in the layers, text unreadable; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: Layer 5 extends the Kazhdan–Lusztig multiplicity theorem to all blocks by Soergel's functor (Soergel 1990) and grades the principal block through Elias–Williamson (2014, Theorem 1.1); Layer 6 is the Koszul duality of Beilinson–Ginzburg–Soergel (1996, Theorems 1.1.1, 1.1.3). Rests on the sources read (BGS, Elias–Williamson).

Scope: mainstream mathematics — BGS, J. Amer. Math. Soc. 9 (1996) (read: first page of the text); Bernstein–Gelfand, Compositio Math. 41 (1980) (read: running head, Numdam); Elias–Williamson, Ann. of Math. 180 (2014) (arXiv text read); Humphreys, AMS GSM 94 (2008), not opened. The author `kim-em` is an author of no cited source.

## Not verifiable

- Humphreys, GSM 94: no legal copy readable here. The two locators this change rewrote, Theorem 1.3 (§0.2) and Theorem 3.3 (b)–(d) (§2.2), are unchecked, as are the book's other locators.
- Soergel 1990, published version (J. Amer. Math. Soc. 3): the publisher refuses the request. The locators were read in the 1989 institute preprint; that the journal version keeps the preprint's numbering was not checked against its text.
- Kumar 2002 (Birkhäuser): paywalled; Definition 1.5.6 and Corollary 3.2.10 (§1.1) are unchecked.

Automatic checks set aside as false positives: the check that every cross-roadmap citation on a needs line names an existing roadmap reported the nine citations of SoergelBimodules as naming no roadmap; it looks only at the roadmaps on main, while SoergelBimodules is a new roadmap added by an open pull request, which the description names as a supplier merging first, and the cited sections exist at that head.

## Source issues

- none

## For the human reviewers

- Not tested: Humphreys, the source with the largest share (about 76 of 136 locators), could not be read here, so wording and arrangement were compared with it through its section numbers only; Kumar, Kac–Kazhdan and Cline–Parshall–Scott were not read either; Soergel 1990 was read in its 1989 preprint only.
- Licence: the description says the author read "the 2008 preprint version" of Humphreys' book; the status of that copy was not settled here.
