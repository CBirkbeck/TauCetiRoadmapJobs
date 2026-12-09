# Review of AutomorphicFormsOnReductiveGroups (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 10 lines changed since `ec19fa8`, all of which come from merging `main` after the change of the pinned libraries. The four citations of Mathlib's lattice predicate in §5.6, the Layer 5 dependencies and the supplier contract now name `Submodule.IsFullLattice`, which is the spanning notion §5.6 uses at the new pin, and the module cited for the isotypic projectors exists there with the four declarations named. There is no finding and no small correction; one format note is carried over. The two points for the human reviewers stand.

## N01 — §2.18 does not say what "real" means for `Λ` when the centre is not compact

In `regular_integral_unitary_discreteSeries` (line 596) `Λ` is "real, integral", for every group of the supplied class. For `GL₂(ℝ)` the reading matters: `D_k(0)⊗|det|^{it}` has a parameter that is real on the roots and does not lie in the real form `i𝔱₀^*⊕𝔞₀^*` of §2.10. Would add "real, that is, in the real form of §2.10".

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 — not repaired: "a representative `Λ` that is real, integral" (line 596); written again above as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.6: the integral model's submodule "satisfies Mathlib's `Submodule.IsFullLattice E`" (line 1038) | pinned Mathlib; pinned Tau Ceti `GaloisLattice.IntegralModel` | `IsFullLattice` = `IsLattice` + `span A M = ⊤`; the structure's field is `isFullLattice : lattice.IsFullLattice E` | true at the pin |
| §5.6 Check: rank zero, the zero submodule is the unique full lattice; rank one, it is excluded | `V=0`; `V=E`, `M=0` | `V=0`: `span=0=⊤`, only `∅` independent, holds. `V=E`: `span_E(0)=0≠⊤` fails full; pin's weaker `IsLattice` holds for `0` (fg, `∅`) | Check true only for the full notion; the rename is required |
| Supplier contract: `IsFullLattice` "with its finite-generation, span, scalar-action and rank API" (line 1564) | pinned Mathlib `Algebra/Module/Lattice/Full.lean` | `IsLattice.fg` by extension; `span_eq_top`; instance `smul` for `a : Aˣ`; `rank_eq`, `finrank_eq` | all four present |
| Supplier contract: isotypic projectors in `TauCeti.RepresentationTheory.Compact.Character.Isotypic.Basic` | pinned Tau Ceti | `isotypicKernel`, `isotypicProjector` (defs), `range_isotypicProjector`, `isotypicProjector_idempotent` (theorems) in that file | module and names exist |

Rows for untouched statements stand as in the previous review, of `ec19fa8`.

- Changed passages: 5 word-level changes in 5 lines (four `Submodule.IsLattice` → `Submodule.IsFullLattice`, one module path); no statement, hypothesis, locator, layer or heading changed; `Suggested.lean` unchanged.
- Library declarations opened at the pin: `Submodule.IsLattice` (`Mathlib/Algebra/Module/Lattice/Basic.lean`), `Submodule.IsFullLattice` with `rank_eq`, `finrank_eq`, `smul` (`Mathlib/Algebra/Module/Lattice/Full.lean`), `TauCeti.GaloisLattice.IntegralModel` with `nonempty`, `exists_pow_le` (`TauCeti/RepresentationTheory/Continuous/IntegralModel/Basic.lean`), the four isotypic declarations.
- Cross-roadmap citations resolved: EtaleCohomologyFoundations F.4.0 on `main` describes the integral model as a full lattice by the same Mathlib name, and its table maps `ContinuousRep.exists_stable_lattice_iff` and `nonempty_iso_genericFibre` (F.4.0's target names, which the README uses) to `Subgroup.isCompact_closure_iff_exists_stable_lattice` and `GaloisLattice.IntegralModel.genericFiberIso`.
- Seeded sample: none of the 15 targets lies in a changed passage. No source locator changed. The README flags no locator as unverified.
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` at the new pins gives the one `sorry` warning (line 47). The automatic checks all passed.
- Title and description against the head: the pull request's own change of this folder against `main` is as before (the five changed lines are `main`'s, so the difference from `main` contains none of them); 37 README files changed and no Lean file; the description names neither the lattice predicate nor the module path. No sentence contradicts the head; no change lies outside the folders named for this pull request.
- Record check: 8 layers at the merge base and at the head, none removed or retitled.

Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, SmoothBanachRepresentations and AutomorphicSpectralTheoryPartII (on `main`), and this roadmap at #3027's head; #3027's §6.8a and this head's §6.9 both identify holomorphic discrete series with lowest-weight modules, this roadmap owns both and the description gives the order; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources (the change is two library names, no prose from a source); largest share Bernstein–Krötz by citation count, as before; no layer added, removed or reordered, so contents not compared.

Research link: §§2.12–2.13 are the centralizer and tensor-semisimplicity lemmas of Beuzart-Plessis–Liu–Zhang–Zhu (2021) toward Gan–Gross–Prasad; §§2.18 and 2.21 are the real-place inputs of Gan–Savin (2023), resting on Salamanca-Riba (1999) and Kostant (1978); §2.26 is BLGGT (2014), Lemma 2.2.3; §2.11 is Jiang–Sun–Zhu, Proposition 3.1. Rests on the sources read.

## Not verifiable

- Kostant, *On Whittaker vectors and representation theory*, Theorems 3.9 and 6.7.2, and Vogan, *Gelfand–Kirillov dimension for Harish-Chandra modules*, Theorem 6.2: settled as cited by locator only (previous reviews).
- Salamanca-Riba, Duke Math. J. 96 (1999): not read; checked as stated in Huang, Theorem 9.8 (previous reviews).
- Gan–Savin: read only as arXiv v2 (previous reviews).

## Source issues

- none

## For the human reviewers

- Roadmap-level loop: this roadmap cites SmoothRepresentationsOfLocalGroupsPartII §§0.6 and 1.7, whose sections reach back to this roadmap's §2.1 through NoncompactQuantumSymmetry; acyclic by section, and stated in the description.
- Licence and reading: §2.18 cites Salamanca-Riba (1999), and §2.21 cites Kostant (1978) and Vogan (1978), through statements in other papers; none of the three primary texts was read. Gan–Savin was read only as arXiv v2.
