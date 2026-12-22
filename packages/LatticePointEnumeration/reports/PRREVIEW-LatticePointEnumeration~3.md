# Review of LatticePointEnumeration (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired by the one line it asked for, and nothing else in the folder changed. `Suggested.lean` now elaborates with `declaration uses sorry` as its only warning. There are no small corrections and one format note, not blocking. The two points left for a human are unchanged: the Barvinok chapters, which could not be read, and the relation of the Lean file to the public Axiom formalization.

## N01 — The copied `MvPowerSeries.IsRational.frac` picks a presentation by choice

As at the previous two heads (`TauCetiRoadmap/LatticePointEnumeration/Suggested.lean`, lines 138–141): the copy agrees with the definition in `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/Suggested.lean`, whose `frac_eq` states that the value does not depend on the presentation. Nothing is asked here beyond keeping the copy identical to the supplier's.

## Previous findings

- R01 — repaired: "`omit [Fintype ι] in`" now stands before the docstring of `latticeCount_zero` (line 480); the file elaborates with 31 `sorry` warnings and no other message.
- N01 — unchanged: written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `latticeCount_zero` (proved, now without `[Fintype ι]`) | `P = ∅`; `P = {p}`; `ι = ∅`, `P = {0}`; `ι` infinite, `P` nonempty | `0 • ∅ = ∅`, count `0 ≠ 1`, excluded by `hne`; `0 • {p} = {0}`, count `1`; one function `∅ → ℤ`, count `1`; `0 • P = {0}`, only `z = 0`, count `1` | holds for every index type; `hne` needed; `Fintype` not needed | none |
| §5.2, `L_P(0) = 1` as §5.3 (b) uses it ("including `m = 0`") | `P = [0, 1/2]`, quasipolynomial `⌊m/2⌋ + 1` | at `m = 0`: `1` on both sides | agrees with `latticeCount_zero` | none |

The rows for the untouched statements stand as in the previous review, of `b831d87`.

The diff changes no section of the README and no `*Needs:*` line, so there is no changed section that cites another roadmap; the seven supplier citations of the previous review's table are unchanged, and the five supplier folders they point to (ConeComplexesAndSubdivisions on main; SymbolicMethodAndCombinatorialClasses, HadamardProductsAndDFiniteSeries, MobiusFunctionsOfLattices, GradedPosetsAndGeometricLattices in this pull request) are unchanged since `b831d87`.

- Source locators: none re-read; the change touches no locator.
- Library declarations at the pin: none added; `omit … in` is a command modifier that removes a section variable from one declaration, and the elaborated type of `latticeCount_zero` is `∀ {ι : Type u_1} {P : Set (ι → ℝ)}, P.Nonempty → latticeCount P 0 = 1`.
- Dependency check: `depcheck: 79 roadmaps, 283 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No supplier gap is reported.
- Elaboration: 31 warnings `declaration uses sorry` and nothing else; no `set_option`, no sorry'd data.
- Changes outside the pull request's own folders: none (the three-dot diff against main, the other roadmap folders and the classification file excluded, is empty). `metadata.toml`: `topic = "math.CO"`, `core = true`.
- The pull request's title and description: read against this head for this folder; no sentence is contradicted (fourteen new roadmaps and seventeen changed ones are the 31 folders; "Every new or edited `Suggested.lean` elaborates at the pins" holds here; the row for this roadmap and the corrections of Cor. 4.6.11 and Lemmas 4.6.6–4.6.7 are as in §§5.2, 5.4).
- Filed text: none found.

Overlap check: no layer, section or target is added, so the lists were not read again; as in the previous reviews: simplicial subdivision without new rays is ConeComplexesAndSubdivisions §8.1, cited; lattice-normalized measure on an affine span: GroebnerGeometry §2.7, the difference stated in Scope; minimal Hilbert basis: IntegerHullsAndChvatalGomoryCuts §1.4; nothing else shared.

Source independence: changed passages only; the one changed line is a Lean command with no prose, so 0 passages compared; largest share EC1, as before; the layers are not changed, so the contents were not compared again; Barvinok not read.

Research link: The headline targets are Stanley's theorems on linear Diophantine systems (Stanley 1973, 1974) and the Ehrhart–Macdonald theory (Ehrhart 1962, Macdonald 1971), as EC1 §§4.5–4.6 and Beck–Robins Chs. 3–6 state them; GroebnerGeometry §2.7 and TensorProductCombinatorics §1.5 use lattice-point counts of this kind. Rests on the README's sources and the texts read.

Scope: mainstream mathematics — Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012; author's version read); Beck–Robins, Computing the Continuous Discretely, 2nd ed. (Springer, title page read); Stanley, Adv. Math. 14 (1974), title page read. Combinatorics; no source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Barvinok, *Integer Points in Polyhedra*, Chs. 4, 13, 18: only the publisher's contents page is readable; the README says no statement is taken from these chapters.
- Stanley 1973 (Duke Math. J. 40), Ehrhart 1962, Macdonald 1971: cited without locators; texts not read.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section and the description say the Axiom formalization (github.com/AxiomMath/EnumerativeCombinatorics, commit 21382f1, Apache-2.0) was read. In five files of its `Polyhedral/` folder the names differ (`solMonoid`, `cfSet`, `paraSet`, `setGF`); `simplicialInterior` and `invVars` coincide.
- Not tested: Barvinok's book is cited in five Source lines, by whole chapters, and could not be read; wording and contents were not compared with it.
