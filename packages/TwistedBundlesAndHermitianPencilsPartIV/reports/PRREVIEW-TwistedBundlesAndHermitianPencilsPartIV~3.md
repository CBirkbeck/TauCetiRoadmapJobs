# Review of TwistedBundlesAndHermitianPencilsPartIV (pull request #8224 at c434c44)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new finding arises. Every citation of RankTestsAndBlockApproximationPartII on the *Needs:* lines and in the Dependencies paragraphs now carries its section sign, and each cited section exists at the head of the pull request that now adds that roadmap; the restated 9.2 has exactly the hypotheses of the formal library's statement, and the reworded Checks of 0.4 and 7.2 and the corrected attribution in Scope and ownership are true. There are two small corrections and one format note, none blocking. Left for a human: the order of merging against RankTestsAndBlockApproximationPartII.

## C01 — The README and the description call Part V "planned", and it is now an open roadmap

The Summary (line 9), Conventions (vi) (line 152), Downstream consumers (line 1787) and Scope and ownership (line 1831) speak of "TwistedBundlesAndHermitianPencils, Part V, a planned continuation of this series", and the description of "the planned fifth part". TwistedBundlesAndHermitianPencilsPartV is now an open roadmap pull request; its Summary says that it proves the three endpoint statements from which this roadmap derives compression, and its Conventions cite 1.1, 1.2 and 2.1–2.4 here, as line 1792 expects. A reader who searches for "Part V" does not find it under that name. The sentences would be right with the roadmap's name in place of "a planned continuation" (for instance "TwistedBundlesAndHermitianPencilsPartV proves the first three"); it stays a consumer, so no *Needs:* line changes.

## C02 — SchemeAndStackFoundations §3.9 is also added by the pull request that adds TwistedBundlesAndHermitianPencilsPartV

That pull request's head adds a §3.9 "Negative twists and kernel bundles on curves" to SchemeAndStackFoundations, while this one adds §3.9 "Riemann–Roch along a divisor and interpolation of germs on curves", cited in 5.2. The second to merge renumbers its addition and its citations. Part V consumes this roadmap and so merges after it: the renumbering falls there, and nothing changes in this folder.

## N01 — Thirteen citations still name a layer of SchemeAndStackFoundations and a description

"SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)" and "Layer 2 (its section on Godement cochains on the small étale site)" (for instance in the *Needs:* lines of 0.1, 2.3, 7.1 and 10.3) are sections that the pull request adding RankGapsOnThickCrosses adds, with ids of their own at its head. Once that pull request has merged, citing the ids would let the tools schedule against the section, not the whole layer.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — repaired: all 31 citations read "RankTestsAndBlockApproximationPartII §…" (line 788: "§§3.1, 3.2 and 3.3"; line 956: "§§2.1, 3.2 and 4.1"); no bare id of another roadmap is left on a *Needs:* line or in a Dependencies paragraph.
- C01 — repaired: the description says "RankTestsAndBlockApproximationPartII … is not on main either: the open pull request that adds it must merge first too".
- C02 — not repaired: deferred (D01)
- C03 — repaired: "by a convolution argument on cyclic families of tensor powers (HeightsRationalPointsAndObstructions §2.6b proves the same through K-theory)".
- C04 — repaired: "the quaternion algebra, split by ℂ, giving a twisted sheaf of rank 2 on 𝒢_g and so a twisted bundle of index [2] and charge g (0.5(ii))".
- C05 — repaired: the summary block says "compressed through modules of degree A, and of degree A in RankGapsOnThickCrossesPartII's sense on smooth panels"; the description says "`Suggested.lean` declares nothing".
- C06 — repaired: the Check of 0.4 is titled "Outside the scope of 0.4 and 0.7".
- C07 — repaired: 9.2 opens "Let k have characteristic p > 0; let L be a dilated family of degree d over k, q a setup with m = q.m, E an evaluation of L at a path R of a panel V, j ≥ 1, and G a calm twisted bundle".
- N01 — partly repaired: the two SchemeAndStackFoundations forms stand (N01 above); the third instance is deferred (D02).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 9.2 covering of slices (restated) | the library's `covered` in JetCompression/Synthesis.lean; n = 1; p ∣ n > 1 | Library: field of prime characteristic, setup, evaluation, 0 < j, charge g, g^n = 1, calm, 0 < r, sampling of the fibre pullback ⇒ multiplicity r·(p^e)³. n = 1: g = 1, every e. p ∣ n: no e has p^e ≡ 1, vacuous | holds; hypotheses equal the library's | none |
| 9.1 (cited by 9.4 beside 9.2) | the library's `stable` | algebraically closed, push laws, extraction, calm, 0 < r, V supports (q, 3): the hypotheses 9.2 no longer inherits stay in 9.1, where they are used | holds | none |
| 7.2, second Check (reworded) | Spec ℝ, quaternion class | class of order 2, so the sign of the class is immaterial; gerbe of local splittings of ℍ has a tautological module of weight one and rank 2; index 2 divides every rank, sums give each even r | holds | none |
| 0.4, Check (retitled) | line with infinitely many origins | not quasi-compact, so not noetherian: outside 0.4 and 0.7; the title now claims no more | holds | none |
| Scope and ownership, the library's common-rank route (reworded) | GabberTheorem/Power.lean, Convolution.lean | module docstrings: cyclic families from tensor powers of a bundle with free n-th power; flows on convolution; no K-theory | text now true | none |
| Summary and docstring, compression (reworded) | 12.1, 10.4, 10.5 | through modules on every panel; in the sense of RankGapsOnThickCrossesPartII §15.2 when U.X is smooth: the same two clauses in the Summary, 12.1 and the docstring | agree | none |
| *Needs:* lines citing RankTestsAndBlockApproximationPartII | the 12 cited ids at that roadmap's open head | 2.1, 3.1–3.5, 4.1, 4.3, 4.4, 6.4, 6.5 each a heading there; setups (c, h, L, N, b), P = b², m = hP, B = LP, s = (h + 6)P as Conventions (v) says; 6.4 needs #k ≥ 2d | supplier now read by the checks | none |
| Conventions (v), Extract(k) (cited by the changed lines) | d = 2, c = 0, h = 1, L = 14, N = 1 | least b = 2·29 = 58, P = 3364, ds = 47096 = B; (i)–(iv) are §§4.1–4.4 over every field, (v) is §6.4 for #k ≥ 2d | holds | none |

The rows for the untouched statements stand as in the previous review, of `0205b7e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | RankGapsOnThickCrosses §2.2 | yes (open head) | yes | defines Gerb(X) and "g has a generic line" (g restricted to Spec O_{X,η} is a curvature) for X irreducible; 0.4's X is integral: read |
| 4.1 | RankTestsAndBlockApproximationPartII §§3.1, 3.2 and 3.3 | yes (open head) | yes | setups; codes, layering, goodness; morphisms, extensions, Iter, products: read |
| 4.2 | RankTestsAndBlockApproximationPartII §§2.1, 3.2 and 3.3 | yes (open head) | yes | corners and laws (m, B), read |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | yes (main) | yes | by heading; statement as in the previous review |
| 5.1 | RankTestsAndBlockApproximationPartII §3.1 | yes (open head) | yes | d(s − j) > 12P ≥ c is its third bullet |
| 5.2 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | by heading; as in the previous review |
| 5.2 | RankTestsAndBlockApproximationPartII §3.1 | yes (open head) | yes | read |
| 5.2 | SchemeAndStackFoundations §§2.6, 3.3 and 3.9 | yes (main and this pull request's addition) | yes | §3.9 unchanged since the previous review |
| 5.3 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | by heading |
| 5.3 | RankTestsAndBlockApproximationPartII §§2.1, 3.2 and 4.1 | yes (open head) | yes | 4.1: size (q, r) and layered ⇒ good of rank r, read |
| 5.3 | WeightedBlowUps §6.2 | yes (main) | yes | by heading; as in the previous review |
| 5.3 | SchemeAndStackFoundations §§2.6 and 2.26 | yes (main and this pull request's addition) | yes | §2.26 unchanged since the previous review |
| 6.1 | RankTestsAndBlockApproximationPartII §3.2 | yes (open head) | yes | goodness of rank r, read |
| 6.2 | RankTestsAndBlockApproximationPartII §4.4 | yes (open head) | yes | Iter(A, n, D) and A good of rank r ⇒ D good of rank n·r, read |
| 6.3 | RankTestsAndBlockApproximationPartII §§3.3, 3.5, 4.3, 4.4 and 6.5 | yes (open head) | yes | extractor laws and 6.5(a)–(c), read |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | yes (open head) | yes | by heading |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3 and 20.4 | yes (open head) | yes | 20.3 read; 20.2, 20.4 by heading |
| 8.2 | RankTestsAndBlockApproximationPartII §3.1 | yes (open head) | yes | read |
| 8.3 | RankTestsAndBlockApproximationPartII §§3.4, 3.5 and 4.3 | yes (open head) | yes | framing and agreement at rank r; (agree); direct sums: read |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | yes (open head) | yes | by heading |
| 8.3 | SchemeAndStackFoundations §§2.6 and 2.26 | yes (main and this pull request's addition) | yes | as above |
| 9.1 | RankTestsAndBlockApproximationPartII §4.4 | yes (open head) | yes | read |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | yes (open head) | yes | evaluation of L at a path R: place c, ι, the ι_j equal to ι on the closed fibre, read whole |
| 9.2 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | by heading; the pullback clause as in the previous review |
| 9.4 | RankTestsAndBlockApproximationPartII §§3.5 and 6.5 | yes (open head) | yes | 6.5(a): site-injective between codes good of rank r gives (1/N)-near, read |
| 10.1 | RankTestsAndBlockApproximationPartII §§2.1 and 3.2 | yes (open head) | yes | read |
| 10.1 | RankGapsOnThickCrosses §1.2 | yes (open head) | yes | by heading |
| 10.3 | RankTestsAndBlockApproximationPartII §3.4 | yes (open head) | yes | framing, read |
| 10.3 | RankTestsAndBlockApproximation §1.1 | yes (open head) | yes | by heading |
| 10.3 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | by heading |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | by heading; read whole in the previous review |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | yes (RankGapsOnThickCrosses's head) | yes | cited by layer and description (N01) |
| 10.4 | RankTestsAndBlockApproximationPartII §3.5 | yes (open head) | yes | read |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | yes (open head) | yes | by heading |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | by heading |
| 10.4 | RankGapsOnThickCrosses §2.3 | yes (open head) | yes | by heading |
| 11.1 | RankTestsAndBlockApproximationPartII §3.1 | yes (open head) | yes | b ≥ (2ch + 2)(1 + dhL)N, read |
| 12.2 | RankGapsOnThickCrossesPartII §15.2 | yes (open head) | yes | by heading |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | yes (open head) | yes | by heading |
| 12.2 | RankTestsAndBlockApproximationPartII §6.4 | yes (open head) | yes | an extractor exists when #k ≥ 2d, so over algebraically closed k, read |

- Source locators checked against the text: OAI26lib at commit 25d68c0, JetCompression/Synthesis.lean (`covered`, `Stable`, `stable`), GabberTheorem/Power.lean and GabberTheorem/Convolution.lean (module docstrings), for the three changed passages that rest on them. Of the seeded sample, 5.1, 5.2, 5.3, 6.1, 6.2, 9.4 and 12.1 fall in changed lines; the change there is the section sign or the wording "through modules", checked above.
- Library declarations: none is added or changed by the diff; `Suggested.lean` still declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Cross-roadmap citations resolved: 39 rows above, 17 of them the re-signed citations of RankTestsAndBlockApproximationPartII, each against the heading and text at that roadmap's open head; the Dependencies paragraphs of Layers 2, 3 and 4 agree with the *Needs:* lines (6.1 now lists §3.2 in both).
- Outside the folder since `0205b7e`: only `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md` (the added §2.30 gains the convention for the gerbe of local splittings, the equivalence with it, a fourth Check, and one sentence in each of two lists). 0.5(ii), 7.5 and the Check of 7.2 use weight-one modules, constant rank and the tautological module of rank the degree, all of which §2.30 still states. No path outside the roadmap's folder and the four supplier folders is changed.
- Automatic checks, run again at this head: every check of the full run passes; the dependency check gave "depcheck: 95 roadmaps, 413 edges, 0 problem(s)", with no UPWARD or CYCLE line; the section check gave "sections: 0 finding(s)", reading RankTestsAndBlockApproximationPartII at the head of the pull request that adds it.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` gives no output. `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Filed text: one section compared (§9(b) of board issue 40792, the only filed statement the diff restates); departures: none. 9.2 is restated after C07 of the previous review with the hypotheses of the formal development the filed text names for it; the filed form, in the situation of 9.1, is the special case, and 9.4 uses it there.

Overlap check: read RankTestsAndBlockApproximationPartII, TwistedBundlesAndHermitianPencilsPartV, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII and RankGapsOnThickCrossesPartII (no roadmap on main was listed). Setups, codes, goodness, extractors and the extraction statement: RankTestsAndBlockApproximationPartII, cited here. The routes of the three endpoint statements and the exclusion statement: TwistedBundlesAndHermitianPencilsPartV, which cites this roadmap for the statements (C01). Carried classes, pair classes, codes of sheaves and compression: this roadmap. Nothing has two owners.

Source independence: changed passages only; 4 passages compared with 1 source (OAI26lib: 9.2 and its route against `covered` and its proof, the Scope sentence against the two GabberTheorem docstrings, the Summary's compression clause against the previous report's reading of Spec.lean), none shared beyond the forced list of hypotheses; largest share OAI26lib, about 42 of 57 locators, as in the previous report; the diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: 12.1 is the compression input of the exclusion term in OpenAI's 2026 formal proof of the Tate conjecture for divisors on surfaces over finite fields (OAI26lib, JetCompression/Proof.lean and Spec.lean, which I read); DivisorClassesOnSurfacesOverFiniteFields carries that conjecture to Tate–Shafarevich finiteness over function fields, by the README's Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets published mathematics, personal mathematics and importance and fit: carried and pair classes, codes of good modules, common rank (7.2) and compression are OAI26lib declarations I opened; field: algebraic geometry; no source author matches CBirkbeck; 7.5 widens 7.2 through PurityForFlatCohomology §7.10 on main.

## Not verifiable

- The fingerprint changes: the report on them could not be made (the check failed or ran out of time, which is no finding against the pull request). The roadmap is new, and the pull request has no record file under `goals/fingerprint-changes/`; the kinds of the supplier folders' changes were not judged here.
- The three formal-library files read this round were read from the public repository at commit 25d68c0; the sources service does not classify that host, so they are not in the sources cache.
- As in the previous review: OAI26lib SurfaceFlags/Basis.lean, the formal-library files cited outside the sample, OAI26TCD, and the venues of [dJ02] and [CS24] were not opened.

## Source issues

- none

## For the human reviewers

- When to merge: RankTestsAndBlockApproximationPartII is now an open pull request (#8265) and the description's prose says it must merge first, but the generated "Depends on" list and merge-order chain of the description do not name it.
