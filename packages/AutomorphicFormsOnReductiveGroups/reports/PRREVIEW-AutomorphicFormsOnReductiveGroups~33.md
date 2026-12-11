# Review of AutomorphicFormsOnReductiveGroups (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 64 lines changed since `18a262e` found no finding. The README's only changes are two library names brought up to the pins (`Submodule.IsLattice` to `Submodule.IsFullLattice` in §5.6 and its contracts, and the module of the isotypic projectors); both are correct at the pinned Mathlib and Tau Ceti. Two small corrections (two declaration names in §5.6 that the pinned Tau Ceti does not have; the two supplier gaps the roadmap has on main) and one carried format note, none blocking. One point is left to the human reviewers, as before.

## C01 — Two declaration names in §5.6 are not in the pinned Tau Ceti

§5.6 (line 864, and again in the scope paragraph at line 1381) asks the implementer to "Instantiate `ContinuousRep.exists_stable_lattice_iff` … and `nonempty_iso_genericFibre`". Neither name exists at the pin, so a reader who searches for them finds nothing. What the pin has is `TauCeti.ContinuousRep.exists_stable_lattice` and `Subgroup.isCompact_closure_iff_exists_stable_lattice` in `TauCeti/RepresentationTheory/Continuous/StableLattice.lean`, and the generic-fibre comparison as data, `TauCeti.GaloisLattice.IntegralModel.genericFiberIso`, in `TauCeti/RepresentationTheory/Continuous/IntegralModel/Basic.lean`; these are also the names EtaleCohomologyFoundations F.4.0 uses. Replacing the two names by these makes the sentence resolvable. The other two names in the sentence, `GaloisLattice.IntegralModel.nonempty` and `exists_pow_le`, are as at the pin.

## C02 — The two supplier gaps the roadmap has on main can now be closed by citation

The README still carries `gap:banach-gfinite-density` and `gap:reductive-enveloping-centers`, with the contract lines "What CompactGroups must provide" and "What LieHighestWeight must provide" (lines 1428 and 1430). Both are on main already, so this is one remark and does not block. For the first, the pinned Tau Ceti now has the predicate and submodule in `TauCeti/RepresentationTheory/GFinite.lean` and the density theorem `dense_gFiniteSubmodule` in `TauCeti/RepresentationTheory/Compact/GFiniteDensity.lean`: cite these (the README writes `gFiniteSubmodule_dense`) and drop the gap wording. For the second, LieHighestWeight §9.2 (*Reductive enveloping centers and the actual invariant maps*) exists and is already cited by §2.2's `*Needs:*` line: if it states all that line 1430 lists, cite it alone; otherwise state the missing part there as a new section at the end of its Layer 9, in this pull request, and cite it.

## N01 — The letter `E` changes meaning within §7.5a

In §7.5a's first paragraph (line 1325) `E` is "a field of characteristic zero with an involution `c`"; in §7.4 and in §7.5a's second paragraph `E` is a finite extension of `ℚ_ℓ`. Another letter for the field with involution would remove the clash.

## Previous findings

The previous report had no finding (R) and no small correction; its format note is accounted for here.

- N01 (previous) — not repaired: line 1325 still has `E` "a field of characteristic zero with an involution `c`"; written again as N01.

## Verified sound

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| §5.6, local stable lattice "satisfies Mathlib's `Submodule.IsFullLattice E`" (name changed) | pinned `Mathlib/Algebra/Module/Lattice/Full.lean` and `Lattice/Basic.lean`; pinned `TauCeti/RepresentationTheory/Continuous/IntegralModel/Basic.lean`; `n=0`; a non-spanning `O_E`-submodule | At the pin `IsLattice` no longer requires spanning; `IsFullLattice` extends it with `span A M = ⊤`. `IntegralModel` has the field `isFullLattice : lattice.IsFullLattice E`. `O_E·e₁⊂E²` is an `IsLattice`, not full, and `E⊗Λ≅E` not `E²`: the old name would admit it. `n=0`: `Λ=0`, span `=⊤` | new name is the right one; generic-fibre comparison needs fullness |
| "with its finite-generation, span, scalar-action and rank API" (contracts, line 1414) | same file | `IsFullLattice.finiteDimensional`, `span_eq_top`, `smul` (action of `Aˣ`), `rank_eq`, `finrank_eq` all present | true of the new name |
| Isotypic projectors' module (contracts, line 1416) | pinned `TauCeti/RepresentationTheory/Compact/Character/Isotypic/Basic.lean` | file exists; `isotypicKernel` (def), `isotypicProjector` (def), `range_isotypicProjector`, `isotypicProjector_idempotent` declared in it, namespace `ContRepresentation`; range/idempotence under `IsAlgClosed`, irreducible type, as the README says | module path correct; the old `…Character.IsotypicProjection` is not at the pin |
| `compactFinite_dense_locallyConvex` (the one Lean statement; unchanged, cited by the changed contract paragraph) | elaborated type; `K` trivial; `E=0` | binders `CompactSpace K`, `T2Space K`, `LocallyConvexSpace ℝ E`, `CompleteSpace E`, joint continuity all present. `K=1`: every span is `ℂv`, set is all of `E`, dense. `E=0`: dense | stands |

The rows for untouched statements stand as in the previous review, of `18a262e`.

No changed section's `*Needs:*` line gained or lost a cross-roadmap citation; the one changed `*Needs:*` line (§5.6) changed only its Mathlib name. Its citations, rechecked:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.6 | EtaleCohomologyFoundations F.4.0 | yes, at this head | yes: `GaloisLattice.IntegralModel` as a stable full lattice, existence, commensurability, generic-fibre isomorphism | two names misquoted, C01 |
| 5.6 | AdelicAlgebraicGroups §§1.1, 1.5, 3.4 | yes | unchanged since the previous review | — |
| 5.6 | ArithmeticLocallySymmetricSpaces ALS.F.7, ALS.1.1 | yes | unchanged since the previous review | — |

- What changed since `18a262e`: `README.md` 5 lines (three occurrences of the lattice class, one `*Needs:*` line, one module path), all brought by merging main; `PROGRESS.md` and `STATUS.md` are main's generated files. Against main the folder's own change is unchanged: `README.md` only, 49 insertions, 6 deletions (§6.8a, §7.5a and their references).
- Library declarations opened at the pin: 9 (`Submodule.IsFullLattice` and four of its lemmas; `GaloisLattice.IntegralModel` and `exists_pow_le`, `genericFiberIso`; the four isotypic declarations; `dense_gFiniteSubmodule`).
- Seeded sample: none of the 15 targets lies in a changed passage; they stand as previously reviewed. No locator is flagged unverified in the README. No source locator changed.
- Record check: 8 layers at the merge base, none removed or retitled; no heading removed; no Lean declaration changed.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/Suggested.lean` gives the single `sorry` warning (line 47).
- Automatic checks: all passed at this head. Dependency check rerun: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its sentence on this roadmap (§7.5a "for every group meeting its §7.4 hypotheses, with the proof in the section") agrees with the head; the change since `18a262e` alters nothing it describes.
- Overlap check: read AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors, GL2AutomorphicRepresentationsAndTransfer (main); nothing shared beyond what the earlier reviews recorded. No open pull request drops an id this roadmap cites, and this pull request drops none. Another open pull request (closing declared supplier gaps of the automorphic roadmaps) changes this README and its head conflicts with this one; whichever merges second is rebased on the other.
- Source independence: changed passages only; the 5 changed lines are library names, with no prose to compare against a source; 0 passages compared, none shared; shares and contents as in the previous reviews (no layer added, removed or reordered).
- Research link: §7.5a is the duality behind Thorne (2012), Lemma 6.4, the freeness of algebraic modular forms over a diamond group ring used in Taylor–Wiles patching on definite unitary groups; §6.8a is Harish-Chandra's (1955–56) holomorphic discrete series, feeding Layer 6's coherent cohomology (Harris; Boxer–Pilloni). Rests on the README and Thorne's text.

## Not verifiable

- Harish-Chandra, *Representations of semisimple Lie groups V* and *VI*, Amer. J. Math. 78 (1956), and Knapp, *Representation theory of semisimple groups* (1986), Ch. VI, §4, Theorem 6.6: no legal open copy; as in the previous review, confirmed only through restatements (Taïbi, arXiv:1406.4247v1; Chenevier–Lannes, arXiv:1409.7616v2). Not re-read: no locator changed.
- Whether LieHighestWeight §9.2 states every item of the contract at line 1430 was not checked item by item (C02 is conditional on it).

## Source issues

- none

## For the human reviewers

- Not tested: Harish-Chandra V and VI and Knapp 1986 (`TauCetiRoadmap/AutomorphicFormsOnReductiveGroups/README.md`, §6.8a and the references) have no legal open copy; their locators were confirmed through restatements in Taïbi and Chenevier–Lannes, not in the texts.
- No decision of the human reviewers recorded for this pull request bears on this folder; none was applied.
