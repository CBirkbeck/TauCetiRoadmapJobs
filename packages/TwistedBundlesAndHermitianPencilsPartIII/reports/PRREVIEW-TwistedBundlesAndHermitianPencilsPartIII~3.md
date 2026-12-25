# Review of TwistedBundlesAndHermitianPencilsPartIII (pull request #8113 at b23250b)
**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the review of `0f6964b`; this round read the pull request's title and description against the head, and the three supplier sections the roadmap cites whose text changed since (EtaleCohomologyFoundations §F.2.8, SchemeAndStackFoundations §5.14, AdicEtaleGeometry §A1.17), which still state what 17.4, 18.2, 21.1, 21.2 and 22.4 use. There is one small correction, on the description (two sentences say that the AdicEtaleGeometry edits change no assertion, while the pull request's own fingerprint record classifies three sections as strengthened), and one format note carried from the previous review; neither blocks. One question of licence is left for the human reviewers.

## Deferred findings

- D01 — stands

## C01 — The description says the AdicEtaleGeometry edits leave every assertion unchanged, but the pull request's own record classifies three sections as strengthened

A reader of the description is told that the edits to AdicEtaleGeometry's `Suggested.lean` are a pure change of carriers: "What each statement asserts is unchanged." and "The README sections that name, in code font, a declaration these edits add or change move fingerprint; what they require is unchanged." The record file this pull request adds, `goals/fingerprint-changes/AdicEtaleGeometry-659a4031.toml`, says otherwise for three of its 27 entries: A1.2, A1.3 and A1.4 are `strengthened`, with the reason that `Pair.Hom.IsFiniteEtale.isFinite` now concludes Tau Ceti's `Pair.Hom.IsFinite` (topological finite type of the map of pairs, plus rings included, where AdicSpacesPartII's predicate asked it of the ring map), and that `IsFiniteEtale.iff_isFinite_and_etale` is now an equivalence with Tau Ceti's `AdicSpace.IsFinite`. The signature of `Pair.Hom.IsFiniteEtale.isFinite` in `TauCetiRoadmap/AdicEtaleGeometry/Suggested.lean` is the same text as on main, and its conclusion now resolves to the Tau Ceti predicate, as the record says.

The two sentences would be right as: "What each statement asserts is unchanged, except that `Pair.Hom.IsFiniteEtale.isFinite` and `IsFiniteEtale.iff_isFinite_and_etale` now speak of Tau Ceti's finite morphisms, whose finite-type clause is on the map of pairs: a stronger conclusion for the first, a changed equivalence for the second." and "… move fingerprint; the record file classifies A1.2, A1.3 and A1.4 as strengthened for that reason and the other 24 as editorial."

## N01 — The reason given for "`pairExchange` is an isomorphism" is that the two sheaves have the same stalks, which by itself shows nothing about the map

Carried from the previous review; the text is unchanged. In Conventions (vii) (README line 182), in the module docstring of `Suggested.lean` (line 27) and in the docstring of `pairExchange` (line 101): the claim is true because the map restricts over V to the stated identification, so it is bijective on stalks at the points of V, and both stalks vanish elsewhere. Wording such as "it induces the identification on stalks at the geometric points of V, and both stalks vanish at the others" would say that.

## Previous findings

- none: the report on `0f6964b` has no finding (R01 of the first review was repaired before it). Its format note N01 is not repaired and is written again above; its deferred C01 is D01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 17.4, 18.2 through EtaleCohomologyFoundations §F.2.8 (changed sentence: the Stacks case) | normalisation of a nodal cubic, Z the node; X′ = Z = {0} ⊂ 𝔸¹; blow-up along an ideal not of finite type | H¹(Y; ℤ/n) = ℤ/n from (a, b) ↦ (a − b, a − b); stalks at 1 are ℤ/n and 0; Stacks 0EW5 assumes a finite-type quasi-coherent ideal, §F.2.8 does not | statement unchanged; the new sentence matches the source's hypothesis | none |
| 21.1, 21.2, 22.4 through SchemeAndStackFoundations §5.14 (added comparison sentence) | x = v, δ = t^N on 𝔸²; x = 0, δ = t on 𝔸¹ | k[t, v, u]/(t^N u − v) = k[t, u] = O[v/t^N], the affine blow-up algebra; k[t, u]/(tu) against O[(t)/t] = O, so the other dilatation is X | (a)–(e) unchanged; comparison true in the regular case, differs in the second | none |
| 22.4 through AdicEtaleGeometry §A1.17 (route and *Needs:* now name two Tau Ceti declarations) | ℤ[X]/(X² − 7), p = 14 and p = 2 | 14 = X·2X − 2(X² − 7) ∈ H + J; modulo 7, H + J = (X) ∌ 2 | statement unchanged; both declarations exist at the pin | none |
| description: "What each statement asserts is unchanged" | `Pair.Hom.IsFiniteEtale.isFinite` on main and at the head | same signature text; conclusion `Pair.Hom.IsFinite` is AdicSpacesPartII's on main, Tau Ceti's at the head; record: 3 strengthened, 24 editorial | sentence contradicted | C01 |

The rows for the untouched statements stand as in the previous review, of `0f6964b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.4 | EtaleCohomologyFoundations §F.2.8 | added here, at this head | yes | proper, universal homeomorphism off Z, D⁺ torsion; only the Stacks sentence changed |
| 18.2 | EtaleCohomologyFoundations §F.2.8 | added here, at this head | yes | isomorphism case |
| 21.1 | SchemeAndStackFoundations §5.14 | added here, at this head | yes | (a)–(c) unchanged |
| 21.2 | SchemeAndStackFoundations §5.14 | added here, at this head | yes | (a), (c), (d), (e) unchanged |
| 22.4 | SchemeAndStackFoundations §5.14 | added here, at this head | yes | local form (d) unchanged |
| 22.4 | AdicEtaleGeometry §A1.17 | added here, at this head | yes | (a), (b), uniform h unchanged |

The other rows of this table stand as in the previous review: the roadmap's *Needs:* lines are unchanged, RankGapsOnThickCrosses is unchanged at its present head, and TwistedBundlesAndHermitianPencilsPartII changed one line, outside the sections cited.

- Folder: `git diff 0f6964b b23250b` over the roadmap folder is empty (README, `Suggested.lean`, `metadata.toml`; `core = true`, math.AG).
- Changed text read outside the folder: the 3 changed lines of EtaleCohomologyFoundations §F.2.8, the 3 added lines and the reference entry of SchemeAndStackFoundations §5.14, the changed route and *Needs:* line of AdicEtaleGeometry §A1.17. This roadmap's own contract entries for the three sections (Exact supplier contracts) still describe them correctly.
- Source locators checked: StacksEtale Lemma 0EW5 (StacksEtale line 10979: closed subscheme cut out by a quasi-coherent ideal of finite type), 1 of 1 correct.
- Library declarations opened at the pin: Tau Ceti `MvPolynomial.elkikJacobianIdeal` and `MvPolynomial.map_elkikJacobianIdeal_le` (`TauCeti/RingTheory/Henselian/Approximation/Jacobian.lean`), both exist.
- Pull request text: title and every sentence of the description read against the head and against the diff from main. New roadmap, four stated theorems (18.2, 18.1, 19.2, 19.1), the docstring's three unstatable headlines, three supplier folders, "Nothing else changes in EtaleCohomologyFoundations" (one new section, 35 lines), the SchemeAndStackFoundations reference entry and the §5.14 collision, the AdicEtaleGeometry imports, restated declarations, instance arguments of the three theorems and the one changed README sentence: all hold. Two sentences fail (C01). The summary block opens "Why Tau Ceti wants it" with the end goal the README's Summary gives.
- Automatic checks: dependency check `depcheck: 133 roadmaps, 643 edges, 0 problem(s)`; section check `sections: 0 finding(s) against e30fd475c4c3`; no supplier gap. The fingerprint report finds no unit of this folder whose fingerprint changes.
- Elaboration: `Suggested.lean` elaborates with four `sorry` warnings (lines 186, 204, 225, 243) and nothing else; no `set_option`.
- Filed text: 0 sections compared (the folder has no changed passage; the comparison of the previous review, 10 sections of board issue 40712, stands); departures: none.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses (owners of sheets, pairs and curve-zero classes, flags and panels, all cited); PurityForFlatCohomology and EtaleDualityAndPerverseSheavesPartII as in the previous review; nothing else shared. SchemeAndStackFoundations §5.14 is added by this pull request and by the open revision that adds Segre classes: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only: the folder has none, so 0 new passages compared; the one changed supplier sentence that cites a source (StacksEtale 0EW5) shares only the standard phrase of the hypothesis. No layer was added, removed or reordered, so the arrangement was not compared again; the previous result stands (27 passages with 5 sources, none shared; largest share OAI26lib, 30 of 52 locators; independent).

Research link: 25.1 is the geometric deformation statement, one of the class inputs from which OpenAI's formal library derives the exclusion statement (OAI26lib, 2026, SurfaceDeformation/Bridge.lean and Main.lean), which lies behind the Tate conjecture for divisors over finite fields (OAI26TCD, 2026, sections 8–10). This rests on the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"). OAI26lib (openai/math at 25d68c0, read) carries every headline and notion: descend, lift, eventually_deep, travel, GeometricDeformation.move, Sprout, Echo, Dock. OAI26TCD §1.3 builds on arithmetic tensor geometry. Field: algebraic geometry. No cited author matches CBirkbeck. 18.2, 19.2 and 23.4 only generalise carried statements.

## Not verifiable

- The description's count "3 independent review rounds and 2 red-team rounds" describes the work before the pull request and was not checked against the head.
- The secondary OAI26lib locators listed in the previous review were not fetched this round either; nothing in the change bears on them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder reported AdicEtaleGeometry's README and `Suggested.lean` as going beyond a supplier addition; that folder is one of the pull request's own roadmap folders, with a review of its own, and the description states the change, so it is no change outside the folders under review here.

## Source issues

- none

## For the human reviewers

- Licence: `MarkedCover` and the four theorems of `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIII/Suggested.lean` track `Cover`, `Transport.descend` and `Transport.lift` of openai/math, SurfaceTate/Transport.lean, field by field under other names; that repository's licence was not read here.
