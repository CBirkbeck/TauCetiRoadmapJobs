# Review of InductionRestriction (pull request #6769 at 2428a6a)
Folder: `TauCetiRoadmap/RepresentationTheory/InductionRestriction/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 143 changed lines since `8cfa2e6`. I checked the new §5.4, its three Lean targets and two examples, the changed overview, conventions, Layer 5 dependencies and references, against the pinned Mathlib and Tau Ceti, the two cited papers and the roadmaps on `main`. The mathematics of §5.4 is correct on every instance computed, but the pinned Tau Ceti already proves it: two of the three new `sorry` targets are single applications of library theorems and the third follows in four lines, so the section plans work that is done (one finding, P2). There are four small corrections (one about untouched text) and three format notes (two about untouched text); one fact is left for the human reviewers.

## R01 (P2) — The pinned Tau Ceti already proves the ascent and the normal-core restriction of §5.4, and has the averaging operator; the section presents them as targets

An implementer who takes §5.4 as written rebuilds an averaging operator and two theorems the library has, and the overview's new headline claims as this roadmap's work what was never its work: §5.4 is not on `main`, so it is not a completed item of this roadmap's record, and a new statement that Tau Ceti already has is cited, not planned.

At the pin (Tau Ceti `f98bd9c`):

- `Representation.isSemisimpleRepresentation_of_comp_subtype` (`TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean`): for `H` with `[NeZero (H.index : k)]`, semisimplicity of `ρ.comp H.subtype` gives semisimplicity of `ρ`; no finiteness of `G` or of the dimension. This is `semisimple_of_finite_index_restriction`.
- `Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le` (`TauCeti/RepresentationTheory/Semisimple/Restriction.lean`): for `N ≤ H`, `N` normal in `G`, `[NeZero ((N.subgroupOf H).index : k)]`, `V` finite-dimensional and `ρ` semisimple, `ρ.comp H.subtype` is semisimple. With `N = H.normalCore` this is `semisimple_restriction_of_normalCore_index`.
- `Representation.isSemisimpleRepresentation_comp_subtype` and `…_comp_subtype_iff` (same file): restriction of a finite-dimensional semisimple representation to a normal subgroup, and the equivalence for a normal subgroup of invertible index. §5.2 of this README already names the first, so the step "apply the theorem to the simple summands of V and preserve semisimplicity under their finite direct sum" is also a library theorem.
- `Representation.relNorm`, `relNorm_linHom_apply_comm`, `relNorm_apply_of_forall_apply_eq`, `relNormInvariants`, `isProj_inv_index_smul_relNorm_linHom` (`TauCeti/RepresentationTheory/RelativeNorm.lean`): the sum over `G ⧸ H` of `σ(q) ∘ f ∘ ρ(q)⁻¹`, its `G`-equivariance for `H`-equivariant `f`, its value `[G:H] • f` on `G`-equivariant `f`, and the averaged projection.

I elaborated the three targets against these on a copy of the file: the first two close by one `exact` after turning `IsUnit` into `NeZero` (`⟨hindex.ne_zero⟩`, `⟨hcore.ne_zero⟩`; `relIndex` unfolds to `(H.normalCore.subgroupOf H).index`), and the characteristic-zero equivalence closes in four lines:

```lean
  have h1 : NeZero (H.index : k) := ⟨Nat.cast_ne_zero.mpr Subgroup.FiniteIndex.index_ne_zero⟩
  have h2 : NeZero ((H.normalCore.subgroupOf H).index : k) :=
    ⟨Nat.cast_ne_zero.mpr (Subgroup.FiniteIndex.index_ne_zero (H := H.normalCore.subgroupOf H))⟩
  exact ⟨fun _ ↦ Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le ρ H.normalCore_le,
    fun _ ↦ Representation.isSemisimpleRepresentation_of_comp_subtype ρ H⟩
```

The smallest change: in §5.4 say that the ascent, the restriction through a normal subgroup `N ≤ H` and the relative norm are Tau Ceti's, by the names above, list them under *Layer 5* of the Tau Ceti supplier contracts and in the *Needs* line, and remove `semisimple_of_finite_index_restriction` and `semisimple_restriction_of_normalCore_index` from `Suggested.lean`. What the pin does not state is the equivalence for a subgroup that is not normal, and the normalised operator `[G:H]⁻¹ · relNorm` as a linear map between spaces of intertwining maps with its composition laws; §5.4 could keep those two as its targets, with the route above for the first. The overview bullet and the module docstring would then say that the ascent is the library's relative Maschke theorem and name only what remains; since the equivalence is a four-line corollary it reads better as a statement of §5.4 than as a headline. The Checks (the `C_p` and `GL₂(𝔽₂)` instances, the braid-group instance) are true and can stay as they are.

## C01 — Simpson's Lemma 8.2 uses the finite-index criterion and does not prove it

The reference line gives "§8, Lemma 8.2: characteristic-zero semisimplicity and finite-index subgroups". Lemma 8.2 is a statement about local systems on a simplicial smooth projective variety; the algebraic fact appears as the first sentence of its proof, asserted without argument and for complex local systems. A reader sent there for a proof of §5.4 finds none, and §5.4 itself carries no locator at its claims. Cite it as "the proof of Lemma 8.2, where the criterion is used", and for the proofs point to the library's theorems of R01 (their file cites Gaschütz 1952 and Higman 1954 for the averaging, which I did not open) and to the source §5.2 already uses for the normal restriction.

## C02 — #3027 and #6696 change the same sentence of this README, and no order is stated

Merging this head with the head of either pull request conflicts in one passage of `README.md`, the guide to the layers ("Layer 5 is Clifford theory over every field …; Layer 6 the virtual-character ring …"), which each of them extends for §6.2 and this one for §5.4. The description names neither. One sentence would do: whichever merges second merges `main` in and keeps both clauses.

## C03 — The two examples of the new Lean section restate library declarations

`example … : H.normalCore.FiniteIndex := inferInstance` and the example that applies `Representation.isSemisimpleRepresentation_comp_subtype_of_isIrreducible` hold by naming one library declaration each, so they test nothing about this roadmap. If the intent is to pin the inputs, `#check Subgroup.finiteIndex_normalCore` and a `#check` of the Tau Ceti theorem say so directly (after R01 the declarations to pin are the ones named there).

## C04 — Untouched text (README.md, Layer 2 line 254, §6.1 line 1030, Layer 6 supplier contract line 1629): three names do not resolve at the pin

`TauCeti.Rep.finrank_ind`, `TauCeti.Rep.indSubtypeEquivPi` and `TauCeti.ClassFunction.linearIndependent_character_fdRep` are unknown identifiers at the pinned Tau Ceti (`#check` fails for the first two; the third occurs nowhere in the pinned sources). For a separate pull request.

## N01 — "State the criterion for a monodromy representation" names no statement

In the last paragraph of §5.4 (line 897) a monodromy representation is a representation of a group, so the sentence asks for the theorem already stated, and "local-system descent" and "comparing pure braid and full braid actions" are consumers, not targets. Would read more plainly as one sentence saying who uses the equivalence, or under the downstream consumers.

## N02 — Untouched text (README.md §5.2, §5.3 and the Layer 5 supplier contract): names carry a `TauCeti.` prefix their declarations do not have

`TauCeti.Representation.isSemisimpleRepresentation_comp_subtype` (lines 779, 835, 1616) and `TauCeti.Representation.conjSubrep` with its companions (line 756 on) resolve only as `Representation.…`. For a separate pull request; §5.4's own citations should use the names that resolve.

## N03 — Untouched text (Suggested.lean, `cliffordObstruction_eq_native`, lines 359–362): two linter warnings besides `sorry`

`letI` in the signature and in the proof of a proposition, and the binder `c` that is not referenced, each produce a warning when the file is elaborated. For a separate pull request.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Averaging `Av(p) = d⁻¹ ∑ ρ_W(r) p ρ_V(r⁻¹)` (§5.4) | `r ↦ rh`; `p` `G`-equivariant; `p∘i = id`; `H = G` | summand `ρ_W(r)ρ_W(h) p ρ_V(h⁻¹)ρ_V(r⁻¹) = ρ_W(r) p ρ_V(r⁻¹)`; `d⁻¹·d·p = p`; `Av(p)∘i = Av(id) = id`; `d = 1` gives `p` | true; in the pin as `Representation.relNorm` of `linHom` | R01 |
| Ascent `semisimple_of_finite_index_restriction` | `C_p` over char `p`, `H = 1`; `H = G`; `H = 1`, `G` finite | index `p = 0` in `k`, hypothesis fails, unipotent `(1 1; 0 1)` not semisimple; index 1; Maschke | true; closes by `exact Representation.isSemisimpleRepresentation_of_comp_subtype ρ H` | R01 |
| Normal-core restriction `semisimple_restriction_of_normalCore_index` | `GL₂(𝔽₂) ≅ S₃` on `𝔽₂²`, `H` of order 2; `H` normal | `[G:H] = 3` unit, core `= 1`, `[H:core] = 2 = 0` in `𝔽₂`, transvection not semisimple; `H` normal gives relative index 1 | true; closes by `exact …_comp_subtype_of_normal_le ρ H.normalCore_le` | R01 |
| Equivalence `semisimple_iff_finite_index_restriction` | char 0, `Pₙ ≤ Bₙ` index `n!`; both directions | `n! ≠ 0`; `[H:core]` divides `[G:core]`, finite, nonzero in char 0 | true; four lines from the pin | R01 |
| Check: `GL₂(𝔽₂)` natural representation simple | orbit of nonzero vectors | 3 nonzero vectors, one orbit, no invariant line | true | none |
| Check: order-two element unipotent | `g² = 1` in char 2 | `(g − 1)² = g² − 1 = 0`, `g ≠ 1` | true | none |
| Simpson, Lemma 8.2 | read at its place | statement on simplicial varieties; criterion in first sentence of the proof, unproved | supports the fact, not a proof | C01 |
| Godfard, §3.4 and Theorem 1.1 | read at their places | §3.4 invokes Simpson's Lemma 8.2; Theorem 1.1 gives semisimplicity for pure braid groups | consumer as described | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.4 | no other roadmap (this README's §5.2 only) | yes | yes: §5.2 names the normal-restriction theorem for a semisimple finite-dimensional representation over every field, no finiteness of `G` | the Tau Ceti declarations of R01 are not cited |

- Source locators checked against the text: 3 (Simpson2010 lines 1756–1772; Godfard2025 lines 113–117 and 928–970).
- Library declarations opened at the pin: 11 (`Representation.IsSemisimpleRepresentation` in `Mathlib/RepresentationTheory/Semisimple.lean`; `Subgroup.finiteIndex_normalCore`, `Subgroup.normalCore_le`, `Subgroup.normalCore_normal`; the Tau Ceti declarations of R01; `Representation.IntertwiningMap`).
- Cross-roadmap citations resolved: none in the changed text.
- Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 16 `sorry` warnings and the two linter warnings of N03; no error. The three new signatures keep `[Field k] [Group G] [AddCommGroup V] [Module k V]` and agree with §5.4.
- One-tactic probe: all three new targets proved on a copy of the file (R01); both examples are single library terms (C03).
- Record: the 12 layer ids of the README at the merge base are all at the head with their titles; §5.4 is a new id; nothing removed. No file changed outside the folder.
- Previous review (of this folder in pull request #6696, another revision): R01/D01, C01 and C02 concern that revision's §6.2 and description and do not apply here; C03 and N01 are untouched text, carried as C04 and N02.
- Downstream use: the characteristic-zero equivalence, 5 clauses: field of characteristic 0 → Mathlib `CharZero`; finite index → `Subgroup.FiniteIndex`; finite dimension → `FiniteDimensional`; semisimple → `Representation.IsSemisimpleRepresentation`; restriction → `ρ.comp H.subtype`.

Overlap check: read ModularInduction, ModularCharactersAndBlocksPartII, FiniteGroupInvariants; nothing shared (none states the relative Maschke theorem or the finite-index criterion; ModularCharactersAndBlocksPartII cites the same Tau Ceti normal-restriction theorem). The owner of the statements of §5.4 is the pinned Tau Ceti.

Source independence: changed passages only; 6 passages compared with 2 sources, none shared; largest share of the new locators Simpson2010 and Godfard2025, 1 each of 2; contents not compared (the change adds no layer).

Research link: the finite-index criterion is the step Simpson (2010, proof of Lemma 8.2) uses for local systems on proper Deligne–Mumford stacks, which Godfard (2025, §3.4, Theorem 1.1) uses for semisimplicity of pure braid and mapping class group representations from fusion categories; rests on the two texts read.

## Not verifiable

- Gaschütz (1952) and Higman (1954), named in C01 from the library file's references: not opened.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Scope: of the two sources the change adds, Godfard2025 is an arXiv preprint (v2) cited only as a consumer; Simpson2010 is listed in Godfard's bibliography as published in Pure and Applied Mathematics Quarterly. Neither proves §5.4's statements (C01).
