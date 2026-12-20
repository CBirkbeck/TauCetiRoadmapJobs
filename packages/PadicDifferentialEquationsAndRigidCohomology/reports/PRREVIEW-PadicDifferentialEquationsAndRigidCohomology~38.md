# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #7285 at c60d14a)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `d021023`. The seven edited lines replace whole-layer citations of LocallyAnalyticDistributions Layer 0 by its §0.0 units (in §RD.0.2, §RD.5.31, §RD.5.40, §RD.5.41) and drop the redundant layer citation from the needs lines of §RD.5.42 and §RD.5.44; each narrowed citation was resolved in the supplier at this head and states what the section uses, and no statement, layer or Lean declaration changes. Accepted; two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The proof sketch of §RD.5.44 still sends the reader to LocallyAnalyticDistributions §0.3 for a fact that section does not state, and the needs line no longer covers it

Step 1 of the sketch (line 9226) takes "a countable fundamental family of bounded convex sets" in the strong dual of a Fréchet space from LocallyAnalyticDistributions §0.3. That section is *Polydiscs, charts and compact manifolds*; its units (analytic functions on polydiscs, countable type, compact restriction, atlas independence, tensor comparisons, strong duality for analytic compact-type spaces) contain no such statement. Before this change the needs line of §RD.5.44 cited all of Layer 0, which at least reached §0.3; now it cites only §0.0 *Locally convex spaces and separation*, so an implementer following the sketch is pointed at a section that is neither needed nor helpful.

The narrowed needs line is right as it stands, because the fact follows from what it already lists: the polars of a countable neighbourhood basis of the Fréchet predual are bounded in the strong dual, and every strongly bounded set is equicontinuous, hence lies in one of them, by §RD.5.40 (a) and (c). The smallest repair is to replace "(LocallyAnalyticDistributions §0.3)" in step 1 by "(§RD.5.40 (a), (c): the polars of a countable neighbourhood basis)".

## C02 — Untouched text: README §RD.0.2, line 216, names a continuity criterion `naInductiveLimit_continuous_iff` that is declared nowhere

The change rightly removed the parenthetical name of the locally convex predicate from the neighbouring bullet (line 213), but the bullet three lines below still attributes the continuity criterion to "(naInductiveLimit_continuous_iff)". No README or `Suggested.lean` in the repository and no file of the pinned Mathlib or Tau Ceti contains that name; the criterion itself is the second API bullet of LocallyAnalyticDistributions §0.0 (*Locally convex limits*). A reader searching for the name finds nothing. For a separate pull request: replace the name by that citation.

## N01 — "L0" in §RD.0.2 abbreviates a layer the text no longer names

Lines 202, 213 and 216 say "the L0 projective limit", "the L0 inductive limit" and "the L0 continuity criterion", where L0 stood for the LocallyAnalyticDistributions Layer 0 that the edited sentences now cite as §0.0; "the §0.0 projective limit" (and so on) would read without a key. In the same section, line 224 (untouched) cites "§0.0 (i)", a label §0.0 does not carry; the unit meant is *Locally convex limits*.

## Verified sound

Supplier citations of the changed sections, resolved in the supplier folders at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §RD.0.2 (construction, API, needs) | LocallyAnalyticDistributions §0.0 *Locally convex limits* | yes, README line 63 | yes | finest locally convex topology with continuous stage maps; open lattices = open preimage at every stage; continuity tested stagewise; projective limit with initial topology |
| §RD.0.2 (API, needs) | LocallyAnalyticDistributions §0.0 *Locally convex spaces and separation* | yes, line 48 | yes | NACvx: zero-basis of open O_K-submodules, equivalently ultrametric seminorms; Hausdorff subcategory |
| §RD.0.2 | RestrictedPowerSeries §§1.1–1.2, §7.1 | yes (unchanged items) | yes | section check resolves them |
| §RD.5.31 | LocallyAnalyticDistributions §0.0 *Locally convex limits* | yes | yes | direct limit over strict neighbourhoods, step 3 |
| §RD.5.31 | AdicSpacesPartIII §§R3.2, R3.4, R3.7 | yes, lines 8886, 9345, 10542 | yes | Kiehl, quasi-Stein density, proper GAGA; unchanged items |
| §RD.5.31 | EnhancedDerivedSheaves §0.3 and Layer E2:towers | yes, lines 380, 1287 | yes | derived limits of towers; unchanged items |
| §RD.5.40 (statement) | LocallyAnalyticDistributions §0.0 | yes | yes | "locally convex" in the sense of the first unit; needs line (unchanged) names the two units and §0.2 Hahn–Banach |
| §RD.5.41 (hypotheses) | LocallyAnalyticDistributions §0.0 | yes | yes | definition's "basis of O_K-convex neighbourhoods" is the §0.0 notion |
| §RD.5.42 (needs) | LocallyAnalyticDistributions §0.2 *The nonarchimedean Hahn–Banach theorem*; §0.0 *Locally convex limits* | yes, §0.2 unit at line 299 | yes | Hahn–Banach is stated for ultrametric normed spaces; the locally convex case is the usual reduction to the normed quotient by one continuous seminorm |
| §RD.5.44 (needs) | LocallyAnalyticDistributions §0.0 *Locally convex spaces and separation* | yes | yes | sketch's stray §0.3 pointer is C01 |

Adversarial table (the diff changes no statement; rows are the statements the changed text cites or belongs to):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §RD.0.2 inductive-limit topology on `R_K` | constant system K; wrong model: Gauss-norm topology | constant system gives K with norm topology; under the Gauss norm `K⟨t⟩† → K⟨t⟩` would be an embedding, but the README's Check in §RD.5.42 has it non-strict | agrees with supplier | none |
| §RD.0.2 `A_K(I)` as projective limit | compact I (one window); tower K^n | one-window system returns the Banach norm p_I; K^n under deletion gives K^ℕ with product topology, not c₀ | agrees | none |
| §RD.0.2 continuity criterion | linear map out of the union, stagewise continuous | supplier API bullet 2 gives continuity; lattice form at line 224 is the same condition | agrees | C02 (name only) |
| §RD.5.31 Mayer–Vietoris | X = A¹, g = 0, d = 1 | ρ: kernel K, cokernel 0, index 1 = 1 − g; dρ: kernel 0, cokernel K·dt/t, index −1 = g − 1 | agrees with §RD.5.32 | none |
| §RD.5.40 (f), (h) | c₀(ℕ) over ℚ_p; finite-dimensional V | dual ℓ^∞, ℓ^∞/c₀ ≠ 0 so bidual ≠ c₀; finite-dimensional V ≅ V″ | consistent | none |
| §RD.5.41 "locally convex" | V = K | balls \|x\| < r are open O_K-lattices: both definitions give the norm topology | same notion as §0.0 | none |
| §RD.5.42 lifting criterion | f: K → K², x ↦ (x,0) | O_K·(0,1) not in f(V), does not lift; O_K·(1,0) lifts to O_K; transpose K² → K strict | consistent | none |
| §RD.5.44 | V = K; V = strong dual of K^ℕ | K: Fréchet, dual of K, dim 1; K^(ℕ) has countable bounded family (first n coordinates) but is not metrisable, so not Fréchet | consistent; step 1 derivable from §RD.5.40 (a), (c) | C01 |

- Source locators checked against the text: 3 (Kedlaya-Finiteness Remark 6.2.4, Definition 8.3.4, Proposition 8.3.5: `Kedlaya-Finiteness` lines 1408, 2126), all in sections whose lines the diff edits; the sample's labels fall on no statement the diff changes.
- Library declarations opened: none needed by the change; `naInductiveLimit_continuous_iff` and `IsNALocallyConvex` searched in the pinned Mathlib and Tau Ceti and in every roadmap folder: absent.
- Cross-roadmap citations resolved: 10 rows above, in LocallyAnalyticDistributions, AdicSpacesPartIII, EnhancedDerivedSheaves at this head.
- Record: 0 headings removed or added, 8 layers unchanged, 0 Lean declarations changed.
- Dependency check: `depcheck: 52 roadmaps, 196 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe`.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: `sorry` warnings only; no `set_option`. The automatic checks all passed.
- The pull request's other changes are the seven sibling roadmap folders it names as its own; nothing else changes. `metadata.toml` has `core = true`.
- Downstream use: not repeated (a review of the change; no statement, target or supplier interface changes).

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology, PadicHodgeTheory; nothing shared by the change (it adds no object). The other open pull request touching this folder's neighbours conflicts only in files outside this folder.

Source independence: changed passages only; 7 changed lines compared with 1 source (`Kedlaya-Finiteness`, §8.3), none shared: the edits are citation labels; arrangement not compared (no layer added, removed or reordered).

Research link: the local monodromy theorem (André 2002, Mebkhout 2002, Kedlaya 2004) and finiteness of rigid cohomology with coefficients (Crew 1998, Kedlaya 2006), with the weight theory they support; README overview and references, and `Kedlaya-Finiteness` §1.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them: Kedlaya, Ann. of Math. 160 (2004); Kedlaya, Duke Math. J. 134 (2006), arXiv text read; Crew, Ann. Sci. ÉNS 31 (1998). None is the pull request author's.

## Not verifiable

- The description's counts of prerequisite units (1,295 to 463; 1,391 to 952) and its statement that §RD.5.31 no longer reaches the Stein-curve comparison through its other suppliers: no tool at hand computes the transitive closure. What was checked: no unit of LocallyAnalyticDistributions §§0.0–0.2 cites §0.CR.6.6, and this README no longer cites Layer 0.
- Crew (1998) and Schneider (2002), cited in §§RD.5.40–5.44, are not among the texts held; the diff changes no statement resting on them.

## Source issues

- none

## For the human reviewers

- none
