# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review: since `a2703e5` the folder changed only in the generated `STATUS.md` and `PROGRESS.md`, which arrive with the merge of `main` and are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and what the description says of this roadmap still holds. No finding. One small correction (the pinned Tau Ceti now proves the three statements `Suggested.lean` leaves as `sorry`, and §§0.1–0.3 do not name the declarations) and the two format notes carried from the previous review, none blocking; nothing is left for the human reviewers.

## C01 — The pinned Tau Ceti proves the three statements that `Suggested.lean` states with `sorry`, and §§0.1–0.3 do not name the declarations

The status text that this head brings in says that the library has both interpolation theorems of §0.3 "in the form the roadmap asks for", and at the pin (`f98bd9c`) that is so. An implementer who reads `Suggested.lean` as the list of what remains would start on three results that are done, and §§0.1–0.3 of the README, the record, name none of the declarations.

`TauCeti/Analysis/Complex/VerticalStrip/RapidDecay/Interpolation.lean` has `TauCeti.exists_differentiable_hasRapidVerticalDecay_eq_zero_iff_of_norm_le` (and the `IsFiniteOrder` form without the suffix) and `LinearIndependent.exists_hasRapidVerticalDecay_affine_lattice_interpolation`. On a copy of the file's definitions, `polynomial_zero_fiber_interpolation` (line 108) and `affine_lattice_interpolation` (line 118) each follow from these in under ten lines, and the copy elaborates with no error: the only work is `max C 0` for the constant (the library's decay predicate quantifies over all `M` and any `C`, the roadmap's over `M > 0` and `C ≥ 0`) and `Int.cast_smul_eq_zsmul` for the lattice. For `finite_rank_weierstrass_product` (line 95), `TauCeti/Analysis/Complex/CanonicalProduct/FiniteRank.lean` has the five conjuncts on the library's own `Set.HasRankBound` and `Set.canonicalProduct`: `Set.HasRankBound.tendstoLocallyUniformly_partialCanonicalProduct`, `differentiable_canonicalProduct`, `canonicalProduct_eq_zero_iff`, `deriv_canonicalProduct_ne_zero` and `norm_canonicalProduct_le_exp`; this one was read, not derived on the roadmap's definitions.

The smallest change: add a line `*In Tau Ceti:*` with these names after the statements of §0.1 (line 39), §0.2 (line 63) and §0.3 (line 115), which keep their statements; take the three restatements and the definitions they alone need out of `Suggested.lean`, whose docstring then says that the Layer 0 interpolation headlines are realised at the pin; and reword the sentence of the Tau Ceti contract (line 1607) that says the contracts are "not declarations claimed at those pins" so that it names these modules.

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

Unchanged. The Check (line 1561) is true as written: `1+T²` and `1−2T+T²` differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. One place therefore cannot show that the data lie in different classes. Two places `v`, `w` outside `T` with the same residue cardinality would: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both need `q^{−s} = −i` and `q^{−s} = 1` at once.

## N02 — Four passages still write "SpectralManifolds SM3"

Unchanged. The *Needs:* lines of §§2.5 and 2.18 say "SpectralManifolds Layer 3", which is that roadmap's heading; the route of §2.5 (line 607), the Layer 2 Dependencies (line 940), Scope and ownership (line 1587) and the supplier contract (line 1713, "Consume SM3") keep the old label, so one supplier layer has two names in this README. Writing "Layer 3" in those four places would make them agree.

## Deferred findings

- D01 — stands

## Previous findings

- N01 — not repaired: the Check still reads "values `i` and `−i`, or 1 and 1, at a place outside `T`"; written again as N01 (a format note, not blocking).
- N02 — not repaired: lines 607, 940, 1587 and 1713 still read "SM3"; written again as N02 (a format note, not blocking).
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Verified sound

**Adversarial table.** The diff changes no statement; the rows are for the two statements the changed status text cites as proved.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.3 `affine_lattice_interpolation` | `n=k=1`, `a=0`, `b=1`, `A={0}`; `n=k=0`, `A=∅` and `A={pt}`; library theorem applied to the file's definitions | `sin(πz)/(πz)·exp(z⁶)`: value 1 at 0, 0 at `m≠0`, `Re z⁶ ≈ −y⁶` on strips. `n=0`: `ν=0`, resp. `ν=1`, bound `C=1`. Derivation elaborates | true; proved at the pin | C01 |
| §0.3 `polynomial_zero_fiber_interpolation` | `q=0` with `ψ(0)=0`; `ψ=1`; library theorem with `ι = Fin n` | `q=0`: zero set all of `ℂⁿ`, `ν=0`. `ψ=1`: empty zero set, `ν=exp(Σzᵢ²)`, `|ν| = exp(Σ(xᵢ²−yᵢ²))` decays on strips. Derivation elaborates | true; proved at the pin | C01 |
| Decay predicate, file against library | `M ≤ 0`; `C < 0` | strip `‖Re z‖ ≤ M` lies in the strip for `M=1`; `C` replaced by `max C 0` | the two predicates are equivalent | none |

The rows for untouched statements stand as in the previous review, of `a2703e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §§2.1–2.4, 4.1 | AdelicAlgebraicGroups §§3.9, 4.15 | yes, both headings | yes, as in the previous review | supplier README and Lean file unchanged since `a2703e5` |
| (no section changed) §5.8 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes | yes, as in the previous review | unchanged since `a2703e5` |

- Source locators checked against the text: 0; no README passage changed, so no target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin: 10 (the two interpolation theorems and the `_of_norm_le` form, `TauCeti.HasRapidVerticalDecay`, `TauCeti.affineSpectralLattice`, `Set.HasRankBound`, `Set.canonicalProduct`, and the convergence, zero-set, derivative and growth theorems of the canonical product).
- Cross-roadmap citations resolved: the README and `Suggested.lean` of AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups, AutomorphicLFunctionsAndLocalFactors, AutomorphicSpectralTheory, SmoothRepresentationsOfLocalGroups, ReductiveGroups, LieGroups, PDE, VonNeumannAlgebras and SpectralManifolds are unchanged since `a2703e5`; the citation resolver lists none found nowhere. GanGrossPrasadUnitaryGroups changed and cites §§0.5, 0.11, 2.15a, 3.1, 3.3–3.4, 3.8–3.10, 4.3, 5.3 and 5.8 of this README: all are headings or labels at this head.
- Against `main`: the folder differs in `README.md` only, 138 lines (72 insertions, 66 deletions), 0 headings removed, 2 added, no layer removed or retitled, no Lean declaration changed; `STATUS.md` and `PROGRESS.md` equal `main`'s. Changes outside roadmap folders: none; every other folder changed is the pull request's own.
- Title and description against the head: the paragraph on this roadmap (nine contracts cited, seven declared, pins `f98bd9c` and `9a422c5`) holds: 7 gap tokens at the head, pins as in `lake-manifest.json`, unchanged since `a2703e5`; the description's "51 README files and eight Lean files" agrees with the diff from the merge base (51 and 8).
- Dependency check: `depcheck: 24 roadmaps, 115 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicLFunctionsAndLocalFactorsPartII; nothing shared. One other open pull request changes this roadmap and merges cleanly with this one. The ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared, since no passage of the README or the Lean file changed; largest share bplzz, 49 of 93 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- `finite_rank_weierstrass_product` was not derived from the library's theorems on the file's own definitions: that its `elementaryFactor` and countability clause match `Complex.weierstrassFactor` and `Set.HasRankBound` was read, not elaborated.
- The description's counts for the whole pull request (149 declarations, 106 units, 27 suppliers, 28 consumers) were not recounted.
- The description is longer than the quoted part; what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
