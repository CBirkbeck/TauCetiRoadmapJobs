# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at b54c9ef)

**Verdict:** accepted

**Summary.** An incremental re-review of the 60 lines changed since `4b40180`: the previous review had no finding, and its one format note is repaired in the README and in the module title. The change is wording only (30 sentences lose "actual", "retain" or "native"); each was read against its neighbours and none changes a formula, a hypothesis, a locator or a supplier, and the gauge identities of 2.2 and the character relations of 4.3 around the edited sentences were recomputed. Accepted with no finding and two format notes; the questions left to the human reviewers are those of the previous review.

## N01 — One docstring still says "actual"

The docstring of `IsQuasiBialgebra` in `Suggested.lean` (line 35) reads "including the actual pentagon"; "including the pentagon" says the same.

## N02 — "every listed pair" in 4.4 refers to no list

In 4.4 (line 565), "Prove both validity of every listed pair and coverage of every allowed pair": no list is named before it. "every pair of the finite family" (the group structures on `Fin n` with normalized `μ_n`-valued cocycles that pass the rank filter) would say what is meant.

## Previous findings

The previous report (of `4b40180`) had no finding; its one remark, for the record:

- N01 — repaired in the README and the module title, one docstring left: "actual", "retain" and "native" no longer occur in `README.md`; the title reads "Quasi-bialgebras: explicit tensor carriers"; line 35 keeps "the actual pentagon" (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.2 monoidality of `η` (sentence after it reworded: "has component `π(t)`") | `f(h)=t⁻¹ht`, `J₂=Δ(t)J₁(t⁻¹⊗t⁻¹)` | `(f⊗f)(J₂⁻¹)=J₁⁻¹Δ(t)⁻¹(t⊗t)`; `Δᴶ₁(t)=J₁⁻¹Δ(t)J₁`; product `J₁⁻¹(t⊗t)`; `t=1`: both sides `J₁⁻¹` | holds; component `π(t)` is the identity only when `t` acts trivially |
| 2.2 R-matrix and ribbon transport (reworded: "a given ordinary R-matrix", "an ordinary ribbon element") | `Rᴶ₂=(t⊗t)Rᴶ₁(t⁻¹⊗t⁻¹)`, central `v₁` | `(f⊗f)(Rᴶ₂)=(t⁻¹t⊗t⁻¹t)Rᴶ₁(t⁻¹t⊗t⁻¹t)=Rᴶ₁`; `f⁻¹(v₁)=tv₁t⁻¹=v₁` | holds |
| 2.2 composition of gauge units (context of the changed lines) | second unit `u` | `Δ(u)Δ(t)J₁(t⁻¹⊗t⁻¹)(u⁻¹⊗u⁻¹)=Δ(ut)J₁((ut)⁻¹⊗(ut)⁻¹)` since `t⁻¹u⁻¹=(ut)⁻¹` | holds |
| 4.3 "Row orthogonality holds" (was "is retained") and the column formula beside it | `C₃` ordinary; `C₂×C₂` with the nontrivial class | `C₃`: `(1/3)(1+1+1)=1`, `(1/3)(1+ζ+ζ²)=0`. `C₂×C₂`: one projective simple, `χ(1)=2`, `χ=0` elsewhere; row `(1/4)·4=1`; column at `1`: `4=|C_H(1)|`; nonregular columns `0` | both true; the new sentence asserts nothing the old did not |
| 4.4 bounded family (reworded "listed pair", "explicit … witnesses") | `R=0`; `R=1` | `R=0`: `r_α≥1`, no pair; `R=1`: `Q=⌊(1+1)/2⌋=1`, `n≤1^(2⁰)=1`, only the trivial group, `r_α=k(G)=1` | consistent with the text |

The rows for the untouched statements stand as in the previous review, of `4b40180`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | FiniteTensorAndExactModuleCategories §0.1 | on main, "0.1 Finite algebra models: supplier comparisons" | yes: finite algebra models | citation unchanged; only "actual" dropped in the needs line |
| 2.2 | HopfBraidingAndDoubles §§1.1, 2.2 | on main, "1.1 R-matrices and their API", "2.2 The ribbon dictionary" | yes | citation unchanged |
| 4.3 | InductionRestriction §§7.2–7.4 | on main, 7.2 projective representations and cocycles, 7.3 twisted group algebra, 7.4 central extension of a factor set | yes | citation unchanged |
| 4.3 | PivotalSpherical §§8.1–8.3 | on main, 8.1 the category, 8.2 pivotal structures, 8.3 spherical structures | yes | citation unchanged |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main, "2.3 The modular centre", "3.1 Gauss sums" | yes | citation unchanged |
| 4.3 | HopfBraidingAndDoubles §§1.1, 2.2 | on main, "1.1 R-matrices and their API", "2.2 The ribbon dictionary" | yes: the ordinary R-matrix convention and the central-unit ribbon dictionary that 4.3 matches at `α=1` | citation unchanged in the needs line |
| 4.4 | CohomologyOfGroups §6.1 | on main, "6.1 Normalized cochains and the extension filtration" | yes | citation unchanged |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main, 3.1 and 3.2 | yes: the ordinary double, compared at `α=1` | citation unchanged |

- Source locators checked against the text: none new (the change adds or alters no locator; the seeded sample falls in no changed locator).
- Library declarations opened at the pin: none new (the change names no declaration it did not name before).
- Cross-roadmap citations resolved: the 8 rows above, every heading found on main.
- Record: no layer, heading or item removed against the merge base (0 headings removed, 4 added; 0 Lean declarations removed, added or restated); nothing changed outside the folder.
- Elaborated signatures: the 6 declarations compared with the README; unchanged, none lost a binder. `Suggested.lean` differs from the previous head in the module title only.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 77 and 86).
- Pull request text: title and description read against this head and the change against `main`; no sentence contradicted (the description states that this revision changes wording and the module title only), no change left unstated.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; 30 reworded sentences in 1.2, 2.2, 4.2, 4.3, 4.4, the supplier contracts and the [DLN] reference entry, each a deletion or exchange of one or two words in the roadmap's own earlier text, so no new wording to compare with a source; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.
- The description's statement that the hosted build is pending: not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
