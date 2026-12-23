Triage (claude) of REPORT-SchemeAndStackFoundations~3 at ff58ad0
Verdict: rejected

## Evidence

**What the roadmap asserts.** The anchor is unchanged on main
(`TauCetiRoadmap/SchemeAndStackFoundations/README.md`, Layer 2, §2.7, lines 4991–4996; the diff from
the reporter's commit to main touches only `STATUS.md` and `PROGRESS.md`). §2.7 defines
`supportedSubsheaf Z F` as "the sheaf `H_Z(F)` on `Z`" for a closed subset `Z ⊆ X`, cites Stacks,
Section 20.21 (0A39), and lists `rHZ_adjunction`: `RH_Z` is right adjoint to `i_*` on derived
categories, `i : Z → X` being the inclusion of the closed subspace. So in the roadmap `H_Z` takes
values in sheaves on the topological space `Z`, and `i_*` is the pushforward from sheaves on `Z`.
`TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` pins nothing for this item (no match for
`rHZ`, `supportedSubsheaf` or `Support`).

**The claim.** The report says the statement is ill-formed: `Z` is only a closed subset, has no
structure sheaf, hence `i_*` has no derived category of modules as its source.

**What I checked myself.**

- The source the roadmap follows. Stacks, Section 20.34 (0G6Y), the continuation of Section 20.21
  for ringed spaces, equips the closed subset `Z` of a ringed space `(X, O_X)` with the sheaf of rings
  `O_X|_Z = i^{-1} O_X`, takes `H_Z : Mod(O_X) → Mod(O_X|_Z)` and
  `RH_Z : D(O_X) → D(O_X|_Z)` on unbounded derived categories, and Lemma 20.34.1 (1) states exactly
  the anchor: `RH_Z` is right adjoint to `i_* : D(O_X|_Z) → D(O_X)`. Section 20.21 itself has the
  same adjunction for abelian sheaves (`H_Z : Ab(X) → Ab(Z)` right adjoint to the exact `i_*`, used
  in the proof of Lemma 20.21.1). Both pages were read through a fetch helper and the quoted
  statements checked against the mathematics below. No structure of a scheme on `Z` is needed, and
  none is claimed by the roadmap.
- The mathematics, by hand. `(Z, i^{-1} O_X)` is a ringed space. `i_*` from `i^{-1} O_X`-modules
  to `O_X`-modules is exact (stalks are `G_z` at `z ∈ Z` and `0` elsewhere) and fully faithful
  (`i^{-1} i_* = id`). A morphism `i_* G → F` of `O_X`-modules has image in the sections of `F`
  supported in `Z`, since `i_* G` restricts to zero on `X ∖ Z`; so it factors uniquely through the
  subsheaf of supported sections, which is `i_*` of `H_Z(F) := i^{-1}` of that subsheaf. Hence
  `Hom(i_* G, F) = Hom(G, H_Z(F))`. The left adjoint being exact, `H_Z` preserves K-injective
  complexes, and the adjunction passes to `D(O_X|_Z)` and `D(O_X)`. The statement is true and
  well-formed as written.
- It is statable in the pinned libraries. Pinned Mathlib,
  `Mathlib/AlgebraicGeometry/Modules/Sheaf.lean:38`: `Scheme.Modules X` is
  `SheafOfModules X.ringCatSheaf`, and `SheafOfModules` (`Mathlib/Algebra/Category/ModuleCat/Sheaf.lean:33`)
  is defined over any sheaf of rings on any site, with `SheafOfModules.pushforward`
  (`Mathlib/Algebra/Category/ModuleCat/Sheaf/PushforwardContinuous.lean:44`). Modules over
  `i^{-1} O_X` on the subspace `Z` and the functor `i_*` are therefore expressible; the absence of
  a scheme structure on `Z` is no obstruction.
- What the merged commit `e4d6081f` of TauCeti#19048 proves, read as data (the patch, through a fetch
  helper; not built): in `TauCeti/AlgebraicGeometry/Cohomology/Support/Adjunction.lean`, an
  endofunctor `restrictToClosedFunctor Z` of `X.Modules` (`M ↦ M / j_!(M|_U)`), the adjunction
  `restrictToClosedAdjunction Z : restrictToClosedFunctor Z ⊣ supportedSubsheafFunctor Z`, its derived
  form `restrictToClosedDerivedAdjunction`, and `supportedDerivedHomEquiv`:
  `Hom(E, RH_Z N) ≃ Hom(E, N)` for `E` in `D(O_X)` with `E|_U = 0`. With `H_Z` kept as an
  endofunctor (that is, `i_* H_Z` in the roadmap's notation), this is Stacks, Lemma 20.34.2 (3):
  `i_* ∘ RH_Z` is right adjoint to the inclusion `D_Z(O_X) → D(O_X)`. It is a true statement and
  a consequence of the anchor, and it differs from the anchor by Lemma 20.34.2 (2), the equivalence
  `i_* : D(O_X|_Z) ≃ D_Z(O_X)`; the commit does not construct modules on `Z` or that equivalence.
- Pinned Tau Ceti has `Scheme.Modules.sectionsWithSupport` and `cohomologyWithSupport`
  (`TauCeti/AlgebraicGeometry/Cohomology/Support.lean`) and no `supportedSubsheaf` at the pin; the
  endofunctor `supportedSubsheafFunctor` is newer than the pin.

**Why rejected.** The reported defect does not exist: the source category of `i_*` is `D(O_X|_Z)`
(or `D(Z)` for abelian sheaves), exactly as in the section the roadmap cites and its continuation.
What the report offers in place of the anchor is a library design choice (`H_Z` as an endofunctor
of `O_X`-modules) and the corollary that goes with it. That corollary is welcome, but it does not
show the roadmap's statement wrong, and the roadmap's form is the more general one: it is the
statement for the ringed space `(Z, O_X|_Z)` that consumers such as the spectral sequence
`localToGlobal` (`H^p(Z, H^q_Z(K))`, cohomology on `Z`) in the same sentence need. The item
`rHZ_adjunction` is thus not yet discharged in full by TauCeti#19048; what remains is `H_Z` with
values in `O_X|_Z`-modules on `Z` and the equivalence of Lemma 20.34.2 (2), after which the anchor
follows from the merged adjunction.

**Taken from the reporter, not re-derived:** that TauCeti#18831 reported `H_Z` as formalised as an
endofunctor (no triage of it is on the board, and main's §2.7 still says "on `Z`"); that the merged
file elaborates.

**Not a defect of the kind reported, for whoever next edits §2.7:** the anchor does not name the
ring on `Z` and cites only Section 20.21, which treats abelian sheaves and `D^+`; a locator to
Stacks, Lemma 20.34.1 (0G6Y), with "`i_* : D(O_X|_Z) → D(O_X)`, `O_X|_Z = i^{-1} O_X`" spelled out,
would have prevented the misreading. This is a clarification of a correct statement, not a
correction.
