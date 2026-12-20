# Review of LieHighestWeight (pull request #6892 at 578f68e)
Folder: `TauCetiRoadmap/RepresentationTheory/LieHighestWeight/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `c8907c2`. The change adds §6.3 (the `k`-linear symmetric monoidal structure on the native Lie-module categories and the rigid structure on the finite-dimensional ones), makes the representation ring of §6.1 cite it, and names HopfBraidingAndDoubles §4.1 as a consumer; each statement and Check of §6.3 was computed, its library claims were opened at the pins, and no other roadmap or library file owns the structure. No finding; five format notes (two of them on untouched text), none blocking. Nothing is left for a human to decide.

## N01 — §6.3 gives no source locator for the three constructions it rests on.

The zero action on `k`, the dual action `−φ(x·m)` and the diagonal action on the tensor product, for a Lie algebra over any field, are in the README's own source Etingof, *Lie Groups and Lie Algebras*, §11.1 (Definition 11.1, Example 11.3 and the formulas after Exercise 11.4, p. 59); that locator could stand at the first sentence of the construction.

## N02 — "a Lie algebra `L` over `k` in one universe" in §6.3 does not say which universe the modules live in.

The native category is `TauCeti.LieModuleCat.{w} R L` with `R : Type u` and `L : Type v`; the unit object `k` exists only when the carriers are in the universe of `k` (`w = u`), and the universe of `L` plays no part. "With module carriers in the universe of `k`" would say exactly what the construction needs.

## N03 — The native inputs of §6.3 are not listed in the supplier contracts.

`TauCeti.LieModuleCat` and `TauCeti.FGLieModuleCat` (file `TauCeti/Algebra/Category/LieModuleCat/Basic.lean`) do not appear under `### From Tau Ceti`, and Mathlib's `TensorProduct.LieModule` instances and `Module.Dual.instLieModule` are named only in prose as "Mathlib's Lie tensor product, dual Lie module". Naming the four in the contracts would let a reader find them.

## N04 — Untouched text: `README.md` §9.4 still gives no source locator.

The README's own Etingof, *Representations of Lie Groups*, Theorem 14.1 (pp. 70–71) with Remark 14.2 (p. 71), already cited in §§7.1 and 9.2, could stand at its two claims. For a separate pull request.

## N05 — Untouched text: the Tau Ceti declarations of the *Needs:* line of `README.md` §9.4 are absent from `### From Tau Ceti`.

`TauCeti.reductiveCentralCharacter` and `TauCeti.ReductiveVermaModule` occur only inside §9.4. For a separate pull request.

## Previous findings

The previous review of this folder read another revision of it (pull request #5317 at `3c6d6ec`) and left no finding. Its two format notes concern §9.4, which this change does not touch or affect:

- N01 (no source locator in §9.4) — not repaired, untouched text: written again as N04.
- N02 (§9.4's declarations absent from `### From Tau Ceti`) — not repaired, untouched text: written again as N05.

## Verified sound

### Adversarial table

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §6.3: diagonal action makes `M ⊗[k] N` a Lie module, unit `k` with zero action | `L=kx`, `M=N=k`, `x` acting by 1 and 2; `L=0` | `x·(1⊗1)=1⊗1+1⊗2=3(1⊗1)`; unit: `x·(1⊗m)=0⊗m+1⊗xm`, so `lid` is equivariant; `L=0`: plain `ModuleCat k` | holds | none |
| §6.3: braiding is the flip, a Lie-module map, self-inverse, not trivial | `k²⊗k²`, zero action; any `M,N` | `x·(n⊗m)=xn⊗m+n⊗xm` = flip of `x·(m⊗n)`; `e₁⊗e₂ ↦ e₂⊗e₁ ≠ e₁⊗e₂` in every characteristic; flip² = id | holds | none |
| §6.3: duals on `Module.Dual k M`, action `−φ(x·m)`, evaluation and coevaluation are Lie-module maps | `M` finite-dimensional with basis `eᵢ`; `M=k` with `x` acting by `a` | ev: `x·(φ⊗m) ↦ −φ(xm)+φ(xm)=0`; coev: `Σ xeᵢ⊗eⁱ − Σ eᵢ⊗eⁱ∘x = 0` (the two sums are the matrix of `x` and its transpose pairing); dual of `a` is `−a`, `a+(−a)=0` | holds; needs `k` a field and finite dimension, both stated | none |
| §6.3: "the all-object category is not declared rigid" | `M=k^(ℕ)`, `L=0` | infinite-dimensional vector space has no dual object in `ModuleCat k` | consistent | none |
| §6.3 Check 1 | `N` on `V`; scalars 1, 2 | tensor `N⊗id+id⊗N`: 1+2=3; unit 0; dual `−Nᵀ`; module is `k≠0` also when `3=0` in `k` | true | none |
| §6.3: `LieModuleCat` "preadditive with binary biproducts but no `k`-linear structure" at the pin | Tau Ceti `Algebra/Category/LieModuleCat/Basic.lean` | `instance : Preadditive`, `instance : HasBinaryBiproducts` present; no `Linear`, `MonoidalCategory`, `BraidedCategory` instance in the four files of that directory | true | none |
| §6.1 (changed sentence and *Needs:*): `SplitK0` ring structure applied with the structure of §6.3 | `TauCeti.SplitK0.instCommRing` | requires `Preadditive`, `MonoidalCategory`, `MonoidalPreadditive`, `BraidedCategory`, `HasBinaryBiproducts`, `EssentiallySmall`; §6.3 supplies the monoidal, monoidal-preadditive and symmetric structure on `FGLieModuleCat`; the rest is native | §6.3 provides what §6.1 uses; `[k]=1`, `[M][N]=[M⊗N]` agree in both | none |
| §6.1 Checks against §6.3 | `sl₂`: `[V(1)]²`; `L=0` | `4=3+1`; `L=0`: ring ℤ, `FGModuleCat k`, as §6.3 Check 2 says | agree | none |
| Downstream consumers: HopfBraidingAndDoubles §4.1 "adds no second tensor structure" | that §4.1 at this head | its text: the structure "is owned by LieHighestWeight §6.3 … does not construct a second one"; its own tensor is on `HopfModuleCat`, a different carrier | true | none |

### Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.3 (prose) and Downstream consumers | HopfBraidingAndDoubles §4.1 | yes, at this head (the same pull request adds it) | yes: it consumes §6.3 on *Needs:* and compares it with the coproduct tensor | a consumer note, not a supplier: LieHighestWeight takes nothing from it, so the edge runs one way |
| 6.1 | §6.3 (this roadmap) | yes | yes | a later section of the same layer; §6.3 needs only the libraries, so no cycle |

### Counts

- Seeded sample: §6.1 and §6.3 fall in the change and were checked in full; the other twelve sampled targets lie in untouched, unaffected text. No locator is flagged as unverified by the README.
- Source locators checked: 1 (Etingof, *Lie Groups and Lie Algebras*, §11.1, p. 59, for N01; EtingofLieGroupsLieAlgebras lines 2332–2367).
- Library declarations opened at the pins: `TauCeti.LieModuleCat`, `TauCeti.FGLieModuleCat`, its `Preadditive` and `HasBinaryBiproducts` instances, `TauCeti.SplitK0.instCommRing`, `TauCeti.HopfModuleCat`; Mathlib `TensorProduct.LieModule.lie_tmul_right`, `Module.Dual.instLieRingModule`, `Module.Dual.lie_apply`, `Module.Dual.instLieModule`, the `FGModuleCat` monoidal and right-rigid instances.
- Record: against the merge base no heading, layer or Lean declaration is removed or retitled; one heading (§6.3) is added. `Suggested.lean` is unchanged, so no headline, padding or signature question arises from the change.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check: `sections: 0 finding(s) against c8907c2789f9`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings, no error, nothing else.
- Outside the folder: the HopfBraidingAndDoubles folder (the pull request's own, reviewed separately) and one fingerprint-classification record, which classifies `LieHighestWeight.6.1` as `editorial`; that is right, since §6.1 already used the tensor structure and now cites its owner. The family index files and `metadata.toml` (`core = true`) are unchanged.
- Title and description against this head: the sentences on this folder (new §6.3 for every Lie algebra over every field; §6.1 cites it; Downstream consumers names HopfBraidingAndDoubles §4.1; no Lean change here; one-way edge) agree with the head.

Downstream use: not repeated (a review of a change); the one statement the change serves, the ring structure on the representation ring of §6.1, has its clauses provided by `TauCeti.SplitK0.instCommRing` (ring), §6.3 (monoidal, monoidal-preadditive, symmetric), native biproducts and the small-model comparison of §6.1.

Overlap check: read LieHighestWeightPartII, SpinRepresentations, ClassicalGroups (and BGGCategoryO, HopfBraidingAndDoubles for `LieModuleCat`); nothing shared: the tensor structure on the native Lie-module categories has the single owner §6.3. Of the two other open pull requests that change this roadmap's folder set, the pin bump merges cleanly and the section-division pull request conflicts only in other roadmaps' files.

Source independence: changed passages only; 3 passages (the two paragraphs of §6.3 and the changed sentence of §6.1) compared with 1 source (EtingofLieGroupsLieAlgebras §11.1), none shared beyond the three formulas the mathematics forces; largest share Etingof's two sets of notes, about 23 of about 66 locator lines by a pattern count; contents not compared, since no layer is added, removed or reordered.

Research link: §6.3 is the symmetric tensor structure on representations of a Lie algebra (Etingof 2022, §11.1), whose Grothendieck ring §6.1 maps to Weyl-invariant characters; HopfBraidingAndDoubles §4.1 compares it with modules over the enveloping Hopf algebra. Rests on the README's summary and consumer paragraph and on the Etingof text.

Scope: mainstream mathematics — the change adds the tensor, unit and dual of Lie-algebra representations, stated in Etingof, *Lie Groups and Lie Algebras* (arXiv:2201.09397, read) §11.1 and in the roadmap's textbooks Humphreys (Springer, 1972) and Bourbaki (Springer, 2005), whose venues are taken from the source records, not opened.

## Not verifiable

- HumphreysIntroLieAlgebras, BourbakiLie78 and GoodmanWallachSymmetry are settled as uncertified and are cited only in untouched text; nothing in the changed passages depends on them.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the record file that classifies the fingerprint changes, which the repository's rule on changing a section requires in the same pull request; the report of elaborated signatures says two declarations look to have lost a section binder (`[IsTriangularizable K H L]`), but both elaborated types carry it as `LieModule.IsTriangularizable K (↥H) L`, and the file is unchanged.

## Source issues

- none

## For the human reviewers

- none
