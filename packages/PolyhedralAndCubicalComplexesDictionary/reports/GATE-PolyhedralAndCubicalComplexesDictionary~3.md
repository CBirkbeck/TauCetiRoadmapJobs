# GATE-PolyhedralAndCubicalComplexesDictionary~3: answers to human review

One comment needed an answer: roy7, comment-7777507207, an AI-assisted review at head `f79c257`.
It finds no false statement, no README ↔ Lean mismatch and no overlap with main. It lists what it
did not check, and it notes that the board review's format note N01 (the 2.2 locator for strings)
is still open. I split it into five points, in the order they appear. One change is committed:
H02, at README 2.2, lines 276–279. The other four points are confirmations, and I re-checked each
at this head.

## H01 (roy7) — already satisfied: `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean` builds at the head with four `sorry` warnings; the HW08, LR24, Lea13 and Hat02 locators and the Tau Ceti names in `README.md` match the sources and the pin (2.2 repaired under H02)

The comment leaves the build, the paper locators and the Tau Ceti signatures unchecked. Each was
checked here:

- **Build.** `lake build TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary.Suggested` succeeds
  at `f79c257` and after this round's commit. The only output is four `declaration uses 'sorry'`
  warnings, at lines 226, 231, 237 and 254.
- **HW08 locators.** In the authors' corrected preprint, the page markers match the printed page
  numbers ("SPECIAL CUBE COMPLEXES 4" at marker 4, and so on). The items are on the cited pages:
  - Theorem 1.1, p. 2 (HW08 line 48); Definition 2.1, p. 4 (line 153);
  - Definitions 2.2–2.3, p. 5 (lines 187, 199); Definition 2.9, pp. 6–7 (line 249), with the
    full-subcomplex sentence on p. 7 (line 255);
  - Remark 2.10, p. 7 (line 263); Definition 2.12, pp. 7–8 (line 291); ART(Γ) in §2.3, p. 8
    (line 318);
  - Definition 3.1, pp. 9–10 (lines 352, 385); Definition 3.2, p. 10 (line 408); Example 3.3,
    pp. 10–11 (line 423);
  - Remark 3.4 and Lemma 3.5, p. 11 (lines 454, 459); Corollary 3.8, p. 13 (line 543);
    Theorem 4.2, p. 16 (line 667).

  The README's readings of Definition 2.1 (simple, nonpositively curved, CAT(0), combinatorial
  maps), Definition 2.9 with Remark 2.10, Corollary 3.8 and Theorem 4.2 agree with these passages.
- **LR24 locators** (arXiv v4, whose printed pages match the markers):
  - §2.1, p. 12 (LR24 lines 552–558); §2.1.1, p. 12 (line 559);
  - §2.1.2, p. 13 (line 569): strict complexes, the remark on Bridson–Haefliger Definition I.7.37,
    "cubical complex", combinatorial maps and B(X), lines 569–597;
  - §2.1.3, pp. 13–14 (lines 607–628); §2.1.4 and Lemma 2.2, p. 14 (lines 629, 654);
  - p. 2: special and virtually compact special cubical complexes, lines 88–91.
- **Lea13 locators** (arXiv v3, "Page N of 34" printed on each page):
  - Appendix A, p. 23 (line 1025); Theorem A.6, p. 24 (line 1088);
  - Definition B.2, p. 25 (line 1149); Theorem B.8, p. 28 (line 1260);
  - Appendix C and Theorem B.11, p. 29 (lines 1314, 1326);
  - Theorem C.4 and Proposition C.6, p. 31 (lines 1377, 1404);
  - Theorem C.9 and Corollary C.11, p. 33 (lines 1469, 1490).
- **Hat02 locators** (printed page numbers from the running heads):
  - Proposition 1.26, p. 50 (line 2266); Corollary 1.28, p. 52 (line 2353);
  - the Δ-complex definition, §2.1, pp. 103–104; the cyclic-orientation example and the CW
    structure, p. 104 (lines 4486, 4500); Exercise 23 of §2.1, p. 133 (line 5779);
  - Appendix, Proposition A.4, p. 522 (line 22629); Theorem A.6, p. 524 (line 22693).
- **Bridson–Haefliger.** It is recorded as uncertified and was not read. Each citation of it
  repeats what a readable source says of it: Definition I.7.37 (LR24 line 573), Example I.7.40
  (Lea13 line 1027), Theorem I.7.50 (LR24 line 641), Theorem II.5.20 (LR24 line 651).
- **Tau Ceti and Mathlib names.** The README has 141 distinct backticked names, and each was
  checked:
  - 111 library names were searched for a declaration at the pins, and every one was found;
  - 22 are this roadmap's own `Suggested.lean` declarations;
  - `Rescaled`, `hyperboloid` and `hyperbolicDist` belong to the supplier roadmaps;
  - `TauCeti.FinitePolyhedralComplex` has the field `inter_face` (TauCeti
    `Geometry/Convex/PolyhedralComplex/Basic.lean` line 74), and `rev` is the reversal of a Serre
    graph;
  - `round` (Mathlib `Algebra/Order/Round.lean` line 48), `Quotient.out` (Mathlib
    `Data/Quot.lean` line 373) and `Set.univ` exist.

  The names the comment lists were read at the pin:
  - `TauCeti.ripsComplex`: faces are nonempty with pairwise distances at most `2 * r`, so for
    r < 0 not even singletons are faces, as the 3.4 Check says.
  - `IsCoveringMap.existsUnique_continuousMap_lifts_of_convex` (root namespace): `∃! F, F x = e ∧
    p ∘ F = f` for convex `s`.
  - `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`: `[T2Space X]`, no local
    finiteness.
  - `TauCeti.simplyConnectedSpace_prod_iff`: an iff.
  - `TauCeti.TwoCellAttachment` (a quotient of `X ⊕ Σ _, I × I`) and
    `TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty`.
- **Overlap with open roadmaps.** The comment checked overlap with main only, so the open roadmaps
  were checked here. No open pull request changes this roadmap or drops an id it cites. Among the
  open roadmaps, CoarseGeometryOfGroupsDictionary (README lines 40–42 and 1311–1313 at its head)
  leaves cube complexes to this roadmap, and this roadmap leaves Gromov hyperbolicity to it (Scope
  and ownership, "Not treated here"). The two agree, so each object has one owner.

## H02 (roy7) — applied

README 2.2 attributed the definition of strings to a passage that does not define them. The old
lines 276–277 read "(LR24, §2.1.4, p. 14, where K is given this intrinsic pseudometric)", but that
paragraph only says that the cell metrics glue to a complete geodesic metric when there are
finitely many shapes (LR24 lines 638–641). The new lines 276–279 read "(Lea13, Appendix A, p. 23,
where strings and this infimum are defined on connected strict cube complexes and connected strict
complexes of all-right spherical simplices; LR24, §2.1.4, p. 14, where K is given this intrinsic
pseudometric)".

Lea13, Appendix A, p. 23 (Lea13 lines 1029–1038) defines the pseudometric as the infimum of the
sums Σ d(x_(i−1), x_i) in which consecutive points lie in one cell, and calls such a sequence a
string. Its complexes are those of Bridson–Haefliger I.7.40 (2) and (3), with unit cubes and
all-right simplices. These are the complexes the README already gives as Leary's at lines
297–299. The README's definition, which lifts each pair to a model cell, is the general form; for
a strict complex it is Leary's, because each cell embeds. The same defect was searched for in the
rest of the README: no other locator is given for a definition that its passage lacks. The second
LR24 §2.1.4 citation (line 296, Bridson's theorem "as quoted in LR24") is correct.

## H03 (roy7) — already satisfied: README Conventions and the Checks of 1.1, 4.2, 8.2, 9.2 and 9.3 hold when recomputed (table below)

The Checks the comment recomputed were recomputed here independently. The values are in the
adversarial table below; every one agrees with the README. In particular:

- **Commutator.** Mathlib's ⁅s, t⁆ is s t s⁻¹ t⁻¹. By `FundamentalGroup.mul_def` the loop s, t,
  s⁻¹, t⁻¹ has class t⁻¹ s⁻¹ t s. Conjugating ⁅s, t⁆⁻¹ = t s t⁻¹ s⁻¹ by (t s)⁻¹ gives
  s⁻¹ t⁻¹ · t s t⁻¹ s⁻¹ · t s = t⁻¹ s⁻¹ t s.
- **Two-sheeted Klein cover.** The link at v₀ is a₀–b₀–ā₁–b̄₀–a₀, and its oriented walls are
  {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁} and {b̄₀, b̄₁}, as 9.3 states.

## H04 (roy7) — already satisfied: `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/Suggested.lean`, all 26 declarations, agree in elaborated type with README 2.1, 4.1, 5.2, 6.3 and 7.1–7.4

`Suggested.lean` is unchanged in this round. Each of the 26 elaborated types, generated at this
head, was compared with its README statement, and none differs:

- the three theorems of 7.3 carry exactly the README hypotheses (`IsVertex x`, `IsVertex y`; none;
  `1 ≤ n` and `X.dimension ≤ ↑n`);
- `HasPropertyFW` quantifies over `CubeComplex.{u}` for `G : Type u` with `X.dimension = n`, as 7.4
  and the Conventions say.

Three Lean claims of the comment were re-derived:

- **`ell1Dist_eq_edist_oneSkeleton`.** The function z ↦ min over the vertices v of z's cube of
  D(x, v) + ℓ¹(z, v) is independent of the cube. Projecting a vertex v onto a face containing z
  gives v′ with ℓ¹(z, v) = ℓ¹(z, v′) + ℓ¹(v′, v) and D(x, v′) ≤ D(x, v) + ℓ¹(v′, v), so the minimum
  is attained on that face.
- **`ell1Dist_le_sqrt_mul_ell2Dist` at n = 0.** It fails there: two 0-cubes give ⊤ ≤ 0·⊤ = 0.
  The hypothesis `1 ≤ n` excludes this case.
- **`HasPropertyFW.of_succ`.** It uses X × `[0,1]`, which has dimension n + 1 because a CAT(0) X
  is nonempty.

## H05 (roy7) — already satisfied: README 6.3 (cube structure on covering spaces), 7.2 (products and universal covers), 7.4 and 9.4 (universe reductions)

Each of the four additions was re-derived:

- **6.3, covering spaces.** Condition (a) holds: ℓ(z) = ℓ(z′) with z, z′ in one open face gives
  p z = p z′, hence z = z′. Condition (b) holds: ℓ′ ∘ h and ℓ both lift p on the connected face F
  and agree at z, so they are equal.
- **7.2, products.** A compact path or homotopy in the product meets finitely many open cells of
  each factor, through `TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact` applied to its
  projections. So it lies in a product of finite subcomplexes, where the bijection is a
  homeomorphism (4.1).
- **7.4 and 9.4, universe reductions.** The vertex links of Y are full in those of X, because every
  cube at a present vertex whose edges there are present is added. "Cubes" of Y counts cells: in a
  simple complex a cell at v is determined by its set of germs, so at most max(|G|, ℵ₀) cells
  occur. Reindexing Y by its cells keeps its space and its weak topology (each cube is a finite
  union of faces) and keeps its combinatorial maps (6.3 depends only on cells). So the reduction
  holds even when X indexes one cube many times over.

## Adversarial pass (changed passage and recomputed Checks)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 strings, d_K (locator changed) | strict cube complex; one-square torus (not strict); no string | strict: Leary's sum Σ d(x_(i−1), x_i) over one cell equals the README's Σ d(a_i, b_i), since lifts to an embedded cell are unique; torus: lift (0,0) → (1/2, 1/2) gives √2/2, as the 2.2 Check says, while Leary's form needs embedded cells; no string: README gives ∞, and Lea13 treats only connected complexes | the locator covers the strict case, which the new text says | Lea13 locator added |
| Conventions, model-space witness | M_1¹ against M_4¹; M_(−1)¹ against M_(−4)¹ | d(e₁, e₂) = π/2 and (π/2)·4^(−1/2) = π/4; arcosh(cosh t) = \|t\| and \|t\|/2 | agrees | none |
| 1.1 diameter | M_4ⁿ for n ≥ 1; M_0⁰; M_1⁰ | π/√4 = π/2; one point, diameter 0; two points at π | agrees | none |
| 4.2 counts | I(2, 1) | (3 + 1)² = 16; C(2,1)·3·4 = 24; 3² = 9; 16 − 24 + 9 = 1 | agrees | none |
| 4.2 no ties | a·3^(−(k+i)) = (b + ½)·3^(−(k+j)) | 2a = (2b + 1)·3^(i−j): even = odd, impossible | agrees | none |
| 4.2 n(2,0) = n(1,0) ∘ n(2,1) | 4/9, 5/9 | 4/9 → 1/3 → 0, and 4/9 → 0 directly (4/9 < 1/2); 5/9 → 2/3 → 1, and 5/9 → 1 | agrees | none |
| 8.2 Klein-bottle square, a b a b⁻¹ | corners at (0,0), (1,0), (1,1), (0,1) | link edges ab, āb, ab̄, āb̄: the 4-cycle a, b, ā, b̄; bottom a and top ā both rightward, so a ∥ ā (one-sided, direct at (v; a, ā)); b ∥ b (two-sided, indirect at (v; b, b̄)) | agrees | none |
| 8.2 Möbius band, (0, y) ∼ (1, 1 − y) | u = (0,0) ∼ (1,1), w = (1,0) ∼ (0,1) | link at u: b–s–t̄; at w: b̄–s̄–t; s ∥ s̄ (right edge upward is s̄); one germ of s at each vertex, so no self-osculation of the core; walls {b, t} and {b̄, t̄}; osculations (u; b, t̄) and (w; b̄, t) are indirect; s adjacent to b and t̄, so no osculation between the two hyperplanes | agrees | none |
| 9.3 two-sheeted Klein cover | squares a₀ b₁ a₁ b₀⁻¹ and a₁ b₀ a₀ b₁⁻¹ | corners at v₀: {a₀, b₀}, {ā₁, b̄₀}, {ā₁, b₀}, {a₀, b̄₀}, the 4-cycle a₀–b₀–ā₁–b̄₀; a₀ ∥ ā₁ and a₁ ∥ ā₀; direct self-osculation at (v₀; a₀, ā₁); the link map to a, b, ā, b̄ is bijective on the 4 vertices and the 4 edges | agrees | none |
| Conventions and 9.2, commutator | s t s⁻¹ t⁻¹ loop | class t⁻¹ s⁻¹ t s = ⁅t⁻¹, s⁻¹⁆ = (ts)⁻¹·⁅s, t⁆⁻¹·(ts) | agrees | none |
| 9.2, AlgebraicTopology §1.7 Check | wedge of a, b, one cell along a | π₁(Y) = ℤ generated by b; b a b⁻¹ is a reduced word, not a power of a, so it lies outside ⟨a⟩ | agrees | none |
| 7.3 `ell1Dist_le_sqrt_mul_ell2Dist` | n = 0, two 0-cubes; `[0,1]²` corners | ⊤ ≤ 0·⊤ = 0 fails, excluded by 1 ≤ n; 2 ≤ √2·√2 = 2 | agrees | none |
| 7.3 `ell1Dist_eq_edist_oneSkeleton` | two 0-cubes; one-edge loop | ⊤ = ⊤ (no string, no walk); d₁(v, v) = 0 = edist v v | agrees | none |
| 3.4 Check on `TauCeti.ripsComplex` | r = −1 | singleton: dist 0 ≤ −2 is false, so no faces | agrees | none |

## Citations of the changed section

Section 2.2 is the only section changed. Its *Needs:* line cites no other roadmap; its Checks cite
LengthSpacesAndPointedLimitsDictionary 4.2, a roadmap at the head of its open pull request, which
is in the merge order before this one.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 (Check: edges of length 1/n) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes, `### 4.2 The length pseudometric` at its head | yes: its Check of two vertices joined by two-edge paths of length 1/n, at distance 0 | simplicial version, as 2.2 says |
| 2.2 (Check: ray of edges 2^(−n)) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes | yes: its Check of the ray of edges of lengths 2^(−n), Cauchy with no limit | same ray |

## Other checks

- **Signatures.** I compared the elaborated types in the job's signature listing, taken at this
  head, with the README. `Suggested.lean` is not changed in this round, so no new `#check` file
  was needed and nothing changed.
- **Ownership.** The repair adds no construction; ownership is as checked in H01 (the open
  roadmaps were searched from their checkouts).
- **Sources.** No new source was fetched and no text was requested; the locator added was
  already in the README.
- **Not checked.** The locators of Mun25, Cha07, MN17, Zho20, LW24, Lin25, JZL25 and OS24, which
  the comment did not raise, were not re-opened in this round.

## Build and gate

- Build: `lake build TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary.Suggested`, Build
  completed successfully (5366 jobs); warnings only `declaration uses 'sorry'` at
  `Suggested.lean` lines 226, 231, 237, 254.
- Commit: `85c139b16 PolyhedralAndCubicalComplexesDictionary: review repairs (2.2 cites Lea13
  Appendix A, p. 23 for strings and their infimum)`; not pushed.
- Gate: `gate PolyhedralAndCubicalComplexesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0
  sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0
  statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0
  long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0
  outside-folder=0 source-material=0 OK`
- Dependency check: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`, with no UPWARD, CYCLE or
  moved line.
