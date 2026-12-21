# Review of LatticePointEnumeration (pull request #6060 at b831d87)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason only, and it is a one-line repair: `latticeCount_zero`, which this head proves instead of leaving with `sorry`, now makes `Suggested.lean` elaborate with a warning that is not `sorry` (an unused section variable `[Fintype ι]`). The mathematics of the previous review is all repaired: the Check of §5.2, the six small corrections and two of the three format notes are answered correctly, and the repairs introduce no false statement. There is one format note, not blocking. The two points left for a human are unchanged: the Barvinok chapters, which could not be read, and the relation of the Lean file to the public Axiom formalization.

## R01 (P2) — `Suggested.lean` no longer elaborates with `sorry` as its only warning: the proved `latticeCount_zero` carries an unused `[Fintype ι]`

The file is the roadmap's acceptance test and is required to build at the pins with no warning other than `declaration uses sorry`; the project's build of the module reports the extra warning on every run.

Elaborating `TauCetiRoadmap/LatticePointEnumeration/Suggested.lean` at this head gives 31 `sorry` warnings and one more, at line 482: "automatically included section variable(s) unused in theorem `TauCetiRoadmap.LatticePointEnumeration.latticeCount_zero`: `[Fintype ι]`". At the previous head the theorem had `sorry` for its proof, and a `sorry`'d theorem does not trigger this linter; the new proof (lines 484–487) uses only `Set.zero_smul_set` and extensionality, so the section's `[Fintype ι]` is indeed not used.

The smallest change is the line `omit [Fintype ι] in` before the docstring of `latticeCount_zero` (line 480). On a copy of the file with that one line added, the file elaborates with the 31 `sorry` warnings and nothing else. The proof itself is correct and the statement is the right sanity check (`P = ∅` gives `latticeCount ∅ 0 = 0`, so `hne` is needed).

## N01 — The copied `MvPowerSeries.IsRational.frac` picks a presentation by choice

As at the previous head (lines 138–141): the copy agrees word for word with the definition in `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/Suggested.lean`, whose `frac_eq` states that the value does not depend on the presentation. Nothing is asked here beyond keeping the copy identical to the supplier's.

## Previous findings

- R01 — repaired: "which is not `{(γ, t) | γ ∈ t∅} = ∅`, and it has the completely fundamental element `((0, 1), 0)`" (§5.2, first Check).
- C01 — repaired: §1.3 says "EC1 Lemma 4.5.2, which has no lettered parts; the letters are those of this section"; §§5.3, 5.4 say "lettered here"; §4.1, §4.2 and the docstrings cite "§1.3 (c)", "§5.3 (b)".
- C02 — repaired: "A polytope is the convex hull of a finite set"; no `IsPolytope` and no pull-request number remain in the folder.
- C03 — repaired: `exists_quasipolynomial_latticeCount` takes `hV`, every point of `s` an extreme point of the hull, as `exists_ehrhartSeries_mul_prod` does.
- C04 — repaired, with the new problem R01: the docstring reads "a sanity check of `latticeCount` at `m = 0`", `hP` is dropped, and the theorem is proved.
- C05 — repaired: "*Needs:* §§2.1, 3.2, 4.2, 5.1"; no cycle arises (the section check reports none).
- C06 — repaired: "for coprime `N, D ∈ ℚ[λ]` with `D(0) ≠ 0` and `G · D = N`" with "For `E_Φ = 0` the series is `1` and `D` is constant"; `hne` removed from `rootMultiplicity_one_levelSeries`.
- N01 — repaired: no `UNVERIFIED` comment remains; Barvinok Ch. 16 and the Handbook page range are dropped, and the References say the three chapters are cited whole and "no statement here is taken from the text of these chapters".
- N02 — repaired: "pp. 557–559".
- N03 — unchanged: written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §5.2 first Check | empty polytope `x₁ ≤ −1, −x₁ ≤ 0` | description monoid `{((0,c),0)}`; `t∅ = ∅` for all `t`, so the set is `∅`; `((0,1),0)` completely fundamental | the two sets differ, as stated | none |
| `latticeCount_zero` (proved) | `P = ∅`; `P = {p}`; any nonempty `P` | `0 • ∅ = ∅`, count `0`; `0 • P = {0}`, count `1` | holds; `hne` needed; proof elaborates | R01 (warning) |
| §4.2 pole order without `E_Φ ≠ 0`; `rootMultiplicity_one_levelSeries` | `E_Φ = 0` (`Φ = (1,1)`; `ι = ∅`); `(1,1,−2)`, `a = (0,0,1)` | series `1`, `D = N` coprime so `D` constant, multiplicity `0 = dim C_Φ`, no complex root; `(1+λ)/(1−λ)²`, multiplicity `2 = dim` | holds without the hypothesis | none |
| `exists_quasipolynomial_latticeCount` with `hV` | `s = {0, 1/2, 1}`; `{0, 1/2}`; `{1/2}` | excluded (`1/2` not extreme); `⌊m/2⌋+1`, `N = 2 ∣ lcm(1,2)`, degree `1`; `1,0,1,0`, `N = 2`, degrees `0 = dim` | agrees with §5.3 (b) | none |
| §4.1 route, "§1.3 (c)–(d)" | quadrant; square cone with diagonal | `μ(C,1̂) = −1`, rays and `0` give `0`; `μ(diag,1̂) = 1 = (−1)^(3−2+1)` | the letters name the clauses used | none |
| §5.2 Needs with §4.2 | needs of §4.2: §§2.2, 3.1–3.2, 4.1 | none of them needs §5.2; section check: 0 findings | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ConeComplexesAndSubdivisions §§1.4, 2.1, 8.1 | yes (main) | yes | supplier unchanged since the previous head |
| 1.3 | GradedPosetsAndGeometricLattices §1.1 | yes (this pull request) | yes | §1.1 changed since only in its Source line |
| 1.3 | MobiusFunctionsOfLattices §§1.1–1.2 | yes | yes | §§1.1–1.2 untouched since |
| 3.2 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | §2.3 untouched since |
| 4.1, 4.2 | SymbolicMethodAndCombinatorialClasses §2.4 | yes (this pull request) | yes | §2.4 untouched since; copies `invVars`, `frac` agree |
| 5.3 | SymbolicMethodAndCombinatorialClasses §§2.8–2.9 | yes (this pull request) | yes | §2.9 reworded since in one sentence, same statement |
| 5.4 | SymbolicMethodAndCombinatorialClasses §2.3 | yes | yes | untouched since |

- Source locators: none re-read; the change removes locators (Barvinok Ch. 16, the Handbook page range) and widens one page range to pp. 557–559, which the previous review read at the text.
- Library declarations at the pin: `Set.zero_smul_set` (used by the new proof) elaborates; no other library name is added.
- Cross-roadmap citations resolved: the 7 supplier citations above, by their headings at this head and the supplier diffs since `4610b53`; consumers TensorProductCombinatorics §1.5 (cites §3.1) and ExponentialStructuresAndPartitionLattice (cites §6.1) still resolve.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Citation-sign check: `signs: 0 problem(s)`.
- Elaboration: 31 warnings `declaration uses sorry` and the one of R01; no `set_option`, no sorry'd data; with `omit [Fintype ι] in` added on a scratch copy, only the 31 remain.
- Changes outside the pull request's own folders: none (the three-dot diff against main, the other roadmap folders and the classification file excluded, is empty). `metadata.toml`: `topic = "math.CO"`, `core = true`.
- The pull request's title and description: read against this head for this folder; no sentence is contradicted (fourteen new roadmaps and seventeen changed ones are 31 folders; the corrections of Cor. 4.6.11 and of Lemmas 4.6.6–4.6.7 are in §§5.2, 5.4; "left out or the References say so" now holds of Barvinok).
- Filed text: none found.

Overlap check: no layer, section or target is added, so the lists were not read again; as in the previous review: simplicial subdivision without new rays is ConeComplexesAndSubdivisions §8.1, cited; lattice-normalized measure on an affine span: GroebnerGeometry §2.7, the difference stated in Scope; minimal Hilbert basis: IntegerHullsAndChvatalGomoryCuts §1.4; nothing else shared.

Source independence: changed passages only; 6 changed prose passages read (Conventions, the lettering remarks of §§1.3, 5.3, 5.4, the pole-order item, the Barvinok reference), none of them taken from a source; largest share EC1, as before; the layers are not changed, so the contents were not compared again; Barvinok not read.

Research link: The headline targets are Stanley's theorems on linear Diophantine systems (Stanley 1973, 1974) and the Ehrhart–Macdonald theory (Ehrhart 1962, Macdonald 1971), as EC1 §§4.5–4.6 and Beck–Robins Chs. 3–6 state them; GroebnerGeometry §2.7 and TensorProductCombinatorics §1.5 use lattice-point counts of this kind. Rests on the README's sources and the texts read.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012; author's version read); Beck–Robins, Computing the Continuous Discretely, 2nd ed. (Springer, title page read); Stanley, Adv. Math. 14 (1974), title page read. Combinatorics; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Barvinok, *Integer Points in Polyhedra*, Chs. 4, 13, 18: only the publisher's contents page is readable; the chapter page ranges agree with it, and the README now says no statement is taken from these chapters.
- Stanley 1973 (Duke Math. J. 40), Ehrhart 1962, Macdonald 1971: cited without locators; texts not read.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section and the description say the Axiom formalization (github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0) was read. In five files of its `Polyhedral/` folder the names differ (`solMonoid`, `cfSet`, `paraSet`, `setGF`); `simplicialInterior` and `invVars` coincide.
- Not tested: Barvinok's book is cited in five Source lines, by whole chapters, and could not be read; wording and contents were not compared with it.
