# Review of PadicDifferentialEquationsAndRigidCohomology (pull request #7285 at de2081b)
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `c60d14a`: accepted. The two small corrections of the previous review are repaired (the proof sketch of §RD.5.44 now derives its countable family of bounded sets from §RD.5.40 (a) and (c), and the undeclared name in §RD.0.2 is replaced by the supplier citation), and the repairs are mathematically right; no statement, layer or Lean declaration changes. One format note remains, not blocking, and nothing is left for a human to decide.

## N01 — One "L0" survives in §RD.0.2, beside the two that were replaced

In the second API bullet of §RD.0.2 (line 213) the same sentence now says "the L0 projective limit" and "the §0.0 inductive limit"; "L0" abbreviates a layer the text no longer names, so "the §0.0 projective limit" would read without a key. In step 3 of the same section's proof sketch (line 224, untouched) "§0.0 (i)" and "part (ii)" are labels the supplier's §0.0 does not carry; the unit meant is *Locally convex limits* (its inductive and projective limits).

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: step 1 of §RD.5.44 now reads "take the polars of a countable neighbourhood basis in the predual, using §RD.5.40 (a) and (c)"; the pointer to LocallyAnalyticDistributions §0.3 is gone.
- C02 — repaired: line 216 now cites "the continuity criterion for inductive limits in LocallyAnalyticDistributions §0.0 (*Locally convex limits*)"; the undeclared name no longer occurs in the README.
- N01 — partly repaired: lines 202 and 216 and half of line 213 say "§0.0"; "the L0 projective limit" remains at line 213 and "§0.0 (i)" at line 224. Written again as N01 above.

## Verified sound

Supplier citations of the changed passages, resolved in the supplier folder at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §RD.0.2 (construction, line 202) | LocallyAnalyticDistributions §0.0 *Locally convex limits* | yes, README line 63 | yes | projective limit = compatible submodule of the product with the initial topology; inductive limit = finest locally convex topology with continuous stage maps |
| §RD.0.2 (construction, line 202; needs line 228) | RestrictedPowerSeries §§1.1–1.2 *Norms, completeness and approximation*, *Changing the radii*, and §7.1 *Series on an open disc* | yes, on main: README lines 305, 359 and 1214 | yes | §1.1: Gauss-normed restricted algebra, complete over complete coefficients; §1.2: contractive injective radius restriction with dense polynomial image; §7.1: open-disc algebra as compatible families over radii below `R₀`, complete, continuous evaluation. Citation text unchanged by the diff |
| §RD.0.2 (API, line 213) | LocallyAnalyticDistributions §0.0 *Locally convex spaces and separation*, *Locally convex limits* | yes, lines 48 and 63 | yes | NACvx and its Hausdorff subcategory; both limits |
| §RD.0.2 (API, line 216) | LocallyAnalyticDistributions §0.0 *Locally convex limits* | yes, line 63, API bullet 2 | yes | "continuous exactly when every stage restriction is continuous": the criterion the bullet applies |
| §RD.5.44 (sketch step 1; needs line unchanged) | §RD.5.40 (a), (c) (own section); LocallyAnalyticDistributions §0.0 *Locally convex spaces and separation* | yes, README line 9125; supplier line 48 | yes | (a) Fréchet spaces barrelled and Banach–Steinhaus; (c) boundedness in the strong dual; §RD.5.40 is on the needs line of §RD.5.44 |

The supplier's §0.0 is not among the lines its folder changed since `c60d14a`.

Adversarial table (the diff changes no statement; rows are the statements the changed text cites or belongs to):

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §RD.5.44 step 1: polars of a countable neighbourhood basis are a fundamental family of bounded sets in the strong dual | predual W = K; W = K^ℕ; general Fréchet W | W = K: polars p^{-n}O_K exhaust bounded sets. K^ℕ: polar of U_n is O_K-span of first n coordinates scaled, every bounded set of K^(ℕ) lies in one. General: strongly bounded ⇒ pointwise bounded ⇒ equicontinuous by (a) ⇒ inside some U_n°; U_n° bounded by (c) | derivation holds | none |
| §RD.5.44 lemma | V = K; V = K^(ℕ) | K: Fréchet and dual of K, dim 1. K^(ℕ): countable bounded family but not metrisable, so hypothesis fails | consistent | none |
| §RD.0.2 continuity criterion | linear map out of the union, stagewise continuous; constant system K | supplier API bullet 2 gives continuity; constant system returns K with norm topology (supplier Check) | agrees with supplier | none |
| §RD.0.2 `A_K(I)` as projective limit | compact I (one window); tower K^n | one window returns the Banach norm p_I; K^n under deletion gives K^ℕ with product topology, not c₀ | agrees | N01 (label only) |

The rows for untouched statements stand as in the previous review, of `c60d14a`.

- Source locators checked against the text: none new; the diff changes no locator and the sample's labels fall on no passage the diff changes.
- Library declarations opened: none needed; `naInductiveLimit_continuous_iff` searched again in the README at this head: absent.
- Cross-roadmap citations resolved: 4 rows above, in LocallyAnalyticDistributions at this head.
- Record: 0 headings removed or added, 8 layers unchanged, 0 Lean declarations changed.
- Fingerprints: 10 units of this folder, all recorded and read as editorial; the edits since the merge base are citation labels and one proof-sketch pointer, with no hypothesis or conclusion changed.
- Dependency check: `depcheck: 55 roadmaps, 207 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against d02102314ffe`.
- Elaboration of `TauCetiRoadmap/PadicDifferentialEquationsAndRigidCohomology/Suggested.lean`: `sorry` warnings only; no `set_option`. The automatic checks all passed.
- The pull request's other changes are the sibling roadmap folders it names as its own and its fingerprint-change record; nothing else changes. Title and description still describe this folder's change (narrowed LocallyAnalyticDistributions citations, §RD.5.31).

Overlap check: read PadicDifferentialEquationsAndRigidCohomologyPartII, CrystallineCohomology, PadicHodgeTheory; nothing shared by the change (it adds no object). The other open pull request listed as touching this roadmap conflicts only in files outside this folder.

Source independence: changed passages only; 4 changed lines compared with 1 source (`Kedlaya-Finiteness`, §8.3), none shared: the edits are citation labels and one derivation pointer; arrangement not compared (no layer added, removed or reordered).

Research link: the local monodromy theorem (André 2002, Mebkhout 2002, Kedlaya 2004) and finiteness of rigid cohomology with coefficients (Crew 1998, Kedlaya 2006), with the weight theory they support; README overview and references, and `Kedlaya-Finiteness` §1.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them: Kedlaya, Ann. of Math. 160 (2004); Kedlaya, Duke Math. J. 134 (2006), arXiv text read; Crew, Ann. Sci. ÉNS 31 (1998). None is the pull request author's.

## Not verifiable

- The description's counts of prerequisite units (1,340 to 485; 1,436 to 996) and its statement that §RD.5.31 no longer reaches the Stein-curve comparison: no tool at hand computes the transitive closure.
- Crew (1998) and Schneider (2002), cited in §§RD.5.40–5.44, are not among the texts held; the diff changes no statement resting on them, and the new step 1 of §RD.5.44 was checked by direct argument from §RD.5.40 (a), (c).

## Source issues

- none

## For the human reviewers

- none
