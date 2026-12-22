# PORT-RankGapsOnThickCrossesPartII

- Branch: `roadmap/rank-gaps-on-thick-crosses-part-ii`, based on `f9cb1e2` (the worker's commit of
  the three SchemeAndStackFoundations additions 0.32, 0.33 and 2.26).
- Head commit: `cda49c5c2076becb235cbd146cca9120083cf3fb` ("RankGapsOnThickCrossesPartII: roadmap
  (README, Suggested.lean, metadata)"). It adds only `TauCetiRoadmap/RankGapsOnThickCrossesPartII/`
  (`README.md`, `Suggested.lean`, `metadata.toml`).
- Build: `lake build TauCetiRoadmap.RankGapsOnThickCrossesPartII.Suggested` ends with
  `Build completed successfully (3208 jobs).` Warnings: 1, `Suggested.lean:337:8: declaration uses
  'sorry'` (`detection_law`).
- Gate: `gate RankGapsOnThickCrossesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0
  sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

## Draft pull request body

The end goals of this roadmap are the Tate conjecture for divisors on smooth projective schemes of
dimension at most two over a finite field and, for abelian varieties over global function fields,
the finiteness of Tate–Shafarevich groups with the Birch and Swinnerton-Dyer formula, which the
proposed DivisorClassesOnSurfacesOverFiniteFields states given named inputs. TwistedBundlesAndHermitianPencils
reduces the first to its exclusion statement on Brauer classes, and the proposed fifth part of that
roadmap is to derive the exclusion statement from bounded exponent of every board over every
algebraically closed field of prime characteristic, which this roadmap proves. Continuing
RankGapsOnThickCrosses, it reads sections and first cohomology of twisted bundles on the
thickenings D_n of the ample curve of a board as Laurent jets at the 2d marked points (the principal
law), turns the slots of these bundles into a detection problem over a finite-dimensional algebra in
which one detector test scores every charged family at least ρ^(q+1) below a vacuum of density ρ
(the detection law), obtains from it a score gap for Frobenius-pushed rows that is uniform in n, and
joins that gap to the detector exclusion of RankTestsAndBlockApproximation through frames, letters,
digit bases and transfers, which gives bounded exponent. The companion Lean file states the
detection law against the pinned Mathlib; the geometric headlines need the cochain model of twisted
bundles, which neither pinned library has, and the file says so.

## Roadmaps this one depends on that are still pull requests

- RankGapsOnThickCrosses (the first part; earlier in the merge order).
- RankTestsAndBlockApproximation.
- PlanarPricesInPositiveCharacteristic.

Only an open revision defines (cited by title, not by number, so the citations survive any
renumbering): the RankGapsOnThickCrosses pull request adds to SchemeAndStackFoundations the Layer 0
section "Frobenius on line bundles, thickenings and fibres" (§0.34 at its head) and the Layer 2
sections "Étale direct images along integral morphisms: exactness, geometric lifts and stalks"
(§2.26 there) and "Divisor sequences and Euler characteristics along nilpotent ideals" (§2.28
there), and to AlgebraicModuliForArithmeticGeometry the Layer 1 section "Regularity for an ample line
bundle, with uniform constants" (§1.8 there). This README cites all four as "<Roadmap> Layer k (its
section on …)". They arrive with the RankGapsOnThickCrosses pull request, which is already a
dependency.

## What changed in the port

The README is the package README in the required order (it already had the order: overview,
Conventions, Layers 0 and 8–15, Downstream consumers, Scope and ownership, Exact supplier
contracts, References). Changes, each a small correction from the upstream read:

1. **Summary.** The package's opening named no end goal. This is a supplier roadmap: its target
   says it serves DivisorClassesOnSurfacesOverFiniteFields, and its supplier RankGapsOnThickCrosses
   names the end goals and the chain through this roadmap. The first two sentences now name the end
   goals (Tate for divisors on smooth projective schemes of dimension ≤ 2 over finite fields; finite
   Ш and the BSD formula for abelian varieties over global function fields, stated by the proposed
   DivisorClassesOnSurfacesOverFiniteFields given named inputs) and the chain: TwistedBundlesAndHermitianPencils
   reduces the first to its exclusion statement (its §4.5, at its head), and the proposed
   TwistedBundlesAndHermitianPencilsPartV is to derive that from bounded exponent with inputs from
   its other parts (its filed §12(c)). Sources opened: the RankGapsOnThickCrosses Summary at its
   head, the TwistedBundlesAndHermitianPencils Summary and Scope at its head, the filed text of
   TwistedBundlesAndHermitianPencilsPartV and the target of DivisorClassesOnSurfacesOverFiniteFields
   on the board. A sentence says the roadmap proves neither end goal nor the exclusion statement.
   The score-gap headline was reworded: the package wrote "pushed rows of n² Frobenius-pushed
   letters", but "letters" are the matrices of 15.2, not bundles; it now says that rows are tensor
   products of n² high Frobenius pushes of bundles of charges g^z, correctable at weight sum 0, and
   that rows with weight sums x and −x at a bad x, pushed along U, score δ below the vacuum push
   (14.2–14.3). The neighbours paragraph was shortened (the parenthetical inventory of the
   two-lattice sequence removed; the Part IV sentence left to Downstream consumers). The Summary is
   about 570 words, above the guide's "about 500", because of the end-goal paragraph the brief
   requires and four headlines with their hypotheses.
2. **0.13 → 0.1.** Layer 0 had the single section 0.13 and a sentence "the numbers 0.1–0.12 are not
   used in this roadmap", a vestige of an earlier Layer 0. The section is now 0.1 (8 occurrences:
   heading, Dependencies, 9.3 route, 9.3 Needs, Layer 9 Dependencies, Scope, the
   AlgebraicModuliForArithmeticGeometry contract). The roadmap is not on main, and no roadmap, open
   pull request or board package cites the id (searched).
3. **Section numbers convention.** It now says that Layers 8–15 continue the layer numbering of
   RankGapsOnThickCrosses and that Layer 0 holds a general input; a reader otherwise meets Layers 0
   and 8 with no explanation.
4. **RankGapsOnThickCrosses §6.1.** 14.3 (route, *Detect*) used pool(U, w_c + n³) citing §6.3, but
   pools and reservoirs are defined in RankGapsOnThickCrosses §6.1 (checked at its head). Added §6.1
   to the route, the 14.3 Needs line, the Layer 14 Dependencies and the supplier contract.
5. **Placeholder citation.** The Conventions example "RankGapsOnThickCrosses §k.n" (flagged by the
   resolver as a citation found nowhere) is now "RankGapsOnThickCrosses §1.3".

`Suggested.lean` and `metadata.toml` are the package's, unchanged (`topic = "math.AG"`,
`core = true`, as in SchemeAndStackFoundations on main; algebraic geometry is a core area).

### What moved from the Lean to the README

Nothing. The package's file already had the required form: one module docstring naming the
non-statable headlines (expansion law 8.3, principal law 8.5, geometric gap law 14.1, score gap
14.3, push law 15.1, bounded exponent 15.3) and what each lacks; the detection law 12.4 stated as
`detection_law`; and only the definitions it needs (the restated slots, tags, detector tests,
output and score of RankTestsAndBlockApproximation §8.1, the stage, pair and graph spans, Recovery,
vacuum structures, charge, `branchDim`, defects and domination). No padding, no sorry'd data, no
`set_option`. Imports: `Mathlib.Algebra.CharP.Defs`, `Mathlib.Basic.Real.Basic`,
`Mathlib.LinearAlgebra.FiniteDimensional.Defs`, `Mathlib.LinearAlgebra.PiTensorProduct.Basic`, all
present at the pin.

`#check @name` pass: I appended `#check @TauCetiRoadmap.RankGapsOnThickCrossesPartII.<name>` for all
30 names (the 27 declarations and the three fields `Slot.H`, `Slot.V`, `Slot.Hplus`) to the file,
built the module once (30 infos, no error) and restored the file (identical to the package's). Each
elaborated type matches its README statement: `Stage.Recovery` keeps `[Fintype σ]`,
`Stage.VacuumStructure.density` and `Stage.branchDim` keep `[Fintype ι]`, `Stage.Dominates` keeps
both Fintype binders, and `detection_law` keeps `[FiniteDimensional k C]`, the two `Nonempty`
binders, `0 < density`, charge and domination, with `∃ T` before all slot data. Nothing changed.

### Supplier replacements and duplication removals

- No restatement was replaced and nothing was deleted. Library near-matches (scratch list): no hit
  for any declaration.
- Duplication sweep by object, after the edits, over main and all open roadmap pull requests
  (`roadmaps grep`): "detection law", "vacuum structure", "graph defect", "compressed of degree",
  "Laurent jet", "push law" have no match anywhere; "bounded exponent", "principal law", "score
  gap", "basis along", "two-lattice" match only unrelated objects (bounded exponents of profinite
  groups, the principal law of Hecke characters, Hilbert bases along isometries, the two-lattice
  sequence that this roadmap adds to SchemeAndStackFoundations). Ownership against the open pull
  requests listed with files: RankGapsOnThickCrosses, RankTestsAndBlockApproximation,
  TwistedBundlesAndHermitianPencils and PlanarPricesInPositiveCharacteristic were read; each owns
  what this README cites it for and none states the jets, stages, detection, symbols, the score gap,
  the push law in coordinates, frames and letters, or bounded exponent. 0.1 (factoring through free
  modules) is not in RankGapsOnThickCrosses or in AlgebraicModuliForArithmeticGeometry §1.8 at the
  RankGapsOnThickCrosses head (generation and tensor rules only); it stays here with its sentence on
  where it belongs, since the section it rests on is not on main.

### Citation checks

Dependency check (after the edits):

```
depcheck: 70 roadmaps, 258 edges, 0 problem(s)
```

Section check (after the edits):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 23bf05930741 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Resolver after the edits: no cross-roadmap citation and no Lean name found nowhere.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 14.3 (route, *Detect*) | RankGapsOnThickCrosses §6.1 | yes, at its head | yes | pool(U, w) = U_*(H^w); reservoirs with data (b, T, ρ) |
| 14.3 | RankGapsOnThickCrosses §§2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.2, 6.3, 6.4, 7.2 | yes | yes | §2.8(i)–(ii) calm classes of a weight, transport; §3.1(vi) readiness; §3.3(ii)–(v); §6.2(iii) supply; §7.2(iv)–(vi) shift and comparisons: item numbers checked at the head |
| 14.3 | SchemeAndStackFoundations §2.11 and Layer 2 (étale direct images along integral morphisms) | §2.11 on main; the Layer 2 section at the RankGapsOnThickCrosses head | yes | the (EB) facts of RankGapsOnThickCrosses Convention (iii) |
| 14.3 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity, uniform constants) | §1.8 at the RankGapsOnThickCrosses head | yes | generation rule (b), tensor rule (c), constants depending only on (X, L) |
| 0.1, 9.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | finiteness and vanishing above the dimension; Serre vanishing |
| 15.3 | RankTestsAndBlockApproximation §§4.1, 6.2, 8.7 | yes, at its head | yes | Euc(k); 6.2(a) recipe exclusion for k infinite with Euc; 8.7(b) n ≥ n₀ with no working detector, given the recipe exclusion over k̄ |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes, at its head | yes | (c): over every field some price system on ℝ² has Euclidean wires |
| 9.1, 10.1, 11.2, 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots, tags, detector tests, output, score with 0 for ι empty; matches the restated Lean |
| 9.5, 15.6–15.8 | RankTestsAndBlockApproximation §8.2 | yes | yes | vaults, goodness, correction, gap, words, affine reading, working detectors |
| 15.2, 15.8, 15.9 | RankTestsAndBlockApproximation §§1.1, 1.3, 1.7 | yes | yes | repertoires and size; approximability; light at (K₀, n) with error n^(−30) |
| 8.2, 8.5, 15.1 | SchemeAndStackFoundations §§0.32, 2.26, 0.33 | yes, on this branch | yes | the three additions: clauses (ii)–(iii) of 0.32; twoLattice_exact; pushforward_frame and projectionFormula_frame |
| Summary | TwistedBundlesAndHermitianPencils (exclusion statement) | §4.5 at its head | yes | named in prose only, not on a Needs line |
| Summary | DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartV | board targets, no README | n/a | named as proposed, no section cited |

## The adversarial pass (port)

The package passed five package reviews and two red-team rounds, whose tables carry the pass for
every section. I recomputed the statements my edits touch, and a sample of the rest.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Summary, score gap vs 14.2–14.3 | q = 2, x = 1 | row sums at positions 0, 1, 2: 1, −1, −1 = sign(i)·x; zero clause at Σ f = 0 | agrees | wording |
| Summary, bounded exponent vs 15.3(ii) | k algebraically closed, char p | 15.3(ii) unconditional via PlanarPrices §6.4(c) ⇒ Euc(k) ⇒ RT §6.2(a) (k infinite) | headline unconditional; 2^n clause is 15.3(i) | wording |
| Summary, end goals vs suppliers | Part I Summary; TB Summary | dim ≤ 2 over finite k, ℓ ≠ p, Frobenius-fixed H²(1); finite Ш and BSD | same clauses | new paragraph |
| 14.3 *Detect*, pool | RankGapsOnThickCrosses §6.1 at its head | pool(U, w) = U_*(H^w), rank R² for scale R; vacuum push of index a point has rank R² | shadow of the pool; §6.1 needed | citation added |
| 0.1 Check (elliptic curve) | L = O(P), F = O, t = 1, 2 | h⁰(O(P)) = 1 with base point P; O(2P) generated, kernel O(−2P); H¹(O((n−2)P)) at n = 2 is H¹(O) ≠ 0, at n = 3 is 0 | regular at 3 not 2 | none |
| 0.1(ii) on ℙ¹ | M = O, a = 1 | f = Ax² + Bxy + Cy² = x(Ax + By) + y(Cy), through O² | factors | none |
| 8.2(iii) band bijection | R = 2, n = w = 1, #S = 2 | 4·1·1·2 = 8 = 2·2·2; target monomial x^A t^B: A = 2a + p₁, A + B = 2h + e, p₂ fixed by (p₁, e) | bijective | none |
| 8.2(ii) x-order | R = 2, m = 1, p₁ = 1 | x^a ↦ x^(2a+1): 2a + 1 ≥ 2 iff a ≥ 1 | iff holds | none |
| 9.3 Check, width | E = L_H on D_1, b = 0, w = 1 | K ≥ 1, C ≥ 0 so 2(b + 1 + K + C) ≥ 4 > 1; tip of α_W is 1 at Y, 0 at W | not W-detected, as stated | none |
| 9.5(b) growth | h = 1, d = 4, g = w | allowance h·g·2d = 8w = dim ℬ_(1,w)(Mark_4) | vacuous at g = w, as the Check says | none |
| 11.2 toy identity | C = k, char 2, q = 2, one twist, no symbols, ι a point | checks 6 + 2 + 1, raw 10; padding 2 and 1; answers 1; rank 11 and 10 | 11 + 1 = 10 + 2, 10 + 1 = 10 + 1 | none |
| 12.4 toy | same, ρ = 1 | 10 + 1³ = 11 | equality | none |
| 12.3 price Check | C = k[ε]/(ε²), H = k·1 | letters of price ≥ 1: 2 = 1 + 1; of price ≥ 2: 1 = dim H | agrees | none |
| 14.3 scale | q = 2, n = 6 | 6⁴⁰ ≈ 2^103.4, 6⁴¹ ≈ 2^106.0: q^(s+m) = 2^104 or 2^105 lies in [n^40, n^41] | exists | none |
| 15.10 | n = 6, m = d = 3, w = 6, c = 0 | 6n² + n³ = 432 ≤ 1296 = n⁴; R·m·432·6·6^20 ≤ R·6^26 ≤ R²; Rm + 6 ≤ n^42 + 6 ≤ n^43 | all clauses | none |
| 15.10 general | n ≥ 6 | n⁴ − n³ − 6n² = n²(n − 3)(n + 2) ≥ 0 | 6n² + n³ ≤ n⁴ | none |
| 15.3 Check, N = 1 | level (1, 1, 1) | g = 1, g^x = 1 has a generic line for every x | bad nowhere; any κ ≥ 1 | none |
| renumbering 0.13 → 0.1 | all roadmaps, open heads, board packages | 0 citations of "RankGapsOnThickCrossesPartII §0.13" | safe | renumbered |

## Unresolved

- **Addition ids.** The three SchemeAndStackFoundations additions on this branch take §§0.32, 0.33
  and 2.26. The RankGapsOnThickCrosses pull request adds its own §§0.32–0.34 and 2.26–2.29 to the
  same roadmap (other open revisions also use 0.32, 0.33 and 2.26). RankGapsOnThickCrosses is
  earlier in the merge order, so when it merges first this branch's additions and their citations
  must be renumbered. In the README: SchemeAndStackFoundations §0.32 in the Layer 0 opening, the 8.2
  route, the Layer 8 Dependencies, Scope and the contract; §0.33 in the 15.1 route, the Layer 15
  Dependencies, Scope and the contract; §2.26 in the Layer 0 opening, the 8.5 route, the Layer 8
  Dependencies, Scope (twice, once under *Not in this roadmap*) and the contract. The Needs lines of
  8.2, 8.5 and 15.1 cite these three sections by title and need no change, and neither do the
  citations of the first part's additions, which are by title too.
- The Summary is about 570 words (see above).
- From the accepted review, for the human reviewers: `Suggested.lean` adapts definitions of the
  OpenAI/math formal library (Apache-2.0); attribution and licence obligations are for the project
  to settle.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope paragraph | Summary and its layer guide; filed Layers 1–4 are Layers 8–9, 10–12, 13–14 and 15, with Layer 0 for a general input | reworded |
| Statuses paragraph (T1/T2, "given the planar input") | Conventions, *Reading the library*; each section's "Route detail: in full / outlined"; 15.3(i) for "given the planar input" | reworded |
| Owned elsewhere | Scope and ownership; Exact supplier contracts. RT §§1(a), 1(c), 1(d), 4(a), 10(a), 10(b), 10(d), 11(b) followed to RankTestsAndBlockApproximation §§1.1, 1.3, 1.7, 4.1, 8.1, 8.2, 8.7(b) (with §6.2), the ids those passages have now | cited: as listed |
| Conventions | Conventions; "k algebraically closed where expansions occur" generalised to separably closed, the algebraically closed case kept as "In particular" in 8.3, 8.5, 9.3, 13.2, 14.1 | reworded |
| §8(a), (b), (d), (e) | 8.1, 8.2, 8.4, 8.5 | reworded |
| §8(c) | 8.3, separably closed with Inf_T; the filed form (c_T = 1) is its "In particular" clause | corrected: FT1 |
| §8 Needs | SSF §2.6: cited: SchemeAndStackFoundations §2.6. The two-lattice addition (filed at SSF §3.3): moved: SchemeAndStackFoundations §2.26, a supplier addition at the end of its Layer 2 (cohomology with supports), for noetherian X and quasi-coherent E. The monomial-basis addition (filed at SSF §0.29), with the clause on completed local rings of smooth k-schemes: moved: SchemeAndStackFoundations §0.32, clauses (i)–(iv). AlgebraicCurves §4.2: Scope and ownership, *Repartitions*, not used, as filed. Mathlib HahnSeries: `LaurentSeries`, `PowerSeries` | moved / cited |
| §9 | 9.1–9.3, separably closed with "In particular"; the factoring step of the route of (c)(i) as 0.1 | reworded |
| §10(a)–(e) | 10.1–10.5 | reworded |
| §10(f) | 12.4 and `detection_law` | same |
| §11 | 11.1 (system), 11.2 (test) | reworded |
| §12(i)–(iii) | 12.1–12.3 | reworded |
| §12(iv) | 12.4 | same |
| §13 | 13.1, 13.2, separably closed with "In particular" in (ii) | reworded |
| §14(a) | 14.1, with "In particular … algebraically closed"; "nonempty finite ι₀" is derived in the route (a vacuum base with ρ > 0 has nonempty index), an equivalent form | reworded |
| §14(b) | 14.2 (vacuum push of the trivial bundle of index a point twisted by H^(w_c+n³)) | reworded |
| §14(c) | 14.3 | same |
| §15(a) | 15.1 ("Y noetherian" dropped, as the filed text says the Lean does not use it; Y nonempty) | corrected: FT4 |
| §15(b) | 15.2, Frobenius rank ρ_e for [k : k^p] finite, calm G; the caution kept | corrected: FT2 |
| §15(c), definition | 15.3, for [k : k^p] finite; hypothesis (iii) dropped as implied by the level, as the filed text says | corrected: FT2 |
| §15(c), statement | 15.3(i) ("given the planar input" = the recipe exclusion over k, RankTestsAndBlockApproximation §6.2; κ = 2^n from §8.7(b)); 15.3(ii) the unconditional form | reworded |
| §15(d) steps 1–3 | 9.4, 9.5 | moved |
| §15(d) steps 4–10 | 15.4–15.10 | reworded |
| §15 Needs | SSF §0.4 with the first part's addition: the projection formula and finite locally free direct images cited through SchemeAndStackFoundations §0.33 and Tau Ceti; the further frame clause "added here": moved: SchemeAndStackFoundations §0.33. SSF §2.11 with the first part's stalk addition: cited: SchemeAndStackFoundations Layer 2, its section on étale direct images along integral morphisms (added by the RankGapsOnThickCrosses pull request), the filed citation followed to where that addition now is. RT §§1, 4(a), 10, 11(b): as in "Owned elsewhere". Mathlib rank–nullity, Scheme.Hom.finrank: `LinearMap.finrank_range_add_finrank_ker`; SchemeAndStackFoundations §0.29 with its Tau Ceti relative-Frobenius rank | cited / moved |
| §16(a), (b) | Scope and ownership, *Comparison with the manuscript* and the list of differences | reworded |
| §16(c) | Scope and ownership, *Relation to the library's assembly*; DivisorClassesOnSurfacesOverFiniteFields named as a proposed roadmap (it has no text, so no section of it is cited) | reworded |

The filed "Why it matters" does not open with an end goal; the Summary's end goals come from the
supplier RankGapsOnThickCrosses (its Summary) and the downstream TwistedBundlesAndHermitianPencils
texts, as the brief allows.

## Beyond the filed text

- The Summary's end-goal paragraph and chain (sources above).
- Separably closed forms of the geometric laws, the constant of a tilt, the Frobenius rank for
  [k : k^p] finite, the unconditional 15.3(ii) through PlanarPricesInPositiveCharacteristic §6.4(c),
  the three SchemeAndStackFoundations additions in their general form, and the negative-control
  Checks: all from the package, unchanged here.
- This port: the citation of RankGapsOnThickCrosses §6.1 in 14.3, the layer-numbering sentence, and
  the renumbering of 0.13 to 0.1.

## Doubts about the filed text

None new. The corrections FT1, FT2 and FT4 of earlier rounds stand and are carried as corrected.


Pull request: #7710 (roadmap/rank-gaps-on-thick-crosses-part-ii at cda49c5)
