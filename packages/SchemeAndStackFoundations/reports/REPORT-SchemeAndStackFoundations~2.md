Triage (claude) of REPORT-SchemeAndStackFoundations~2 at 3a94d36
Verdict: rejected

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.7 (Cohomology
with supports and local cohomology), defines for a closed subset `Z ⊆ X` of a scheme:
`sectionsWithSupport`, `supportedSubsheaf Z F` "(the sheaf `H_Z(F)` on `Z`)",
`cohomologyWithSupport Z F q := R^q Γ_Z(X, −)`, and `localCohomologySheaf Z F q := R^q H_Z(F)`,
citing Stacks, Section 20.21 (0A39); then `rHZ_adjunction` ("`RH_Z` is right adjoint to `i_*` on
derived categories") and `localToGlobal` (`H^p(Z, H^q_Z(K)) ⇒ H^{p+q}_Z(X, K)`). The section has no
pinned statement in `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` (no occurrence of
`supportedSubsheaf`, `localCohomology` or `rHZ` there). The text at main is the same as the text the
reporter read.

**What I checked myself.**

1. The source at its locators (Stacks, read online at tags 0A39 and 0G6Y).
   - Section 20.21 (0A39): `H_Z(F)` is the subsheaf of sections supported in `Z`, regarded as an
     abelian sheaf on `Z`; `H_Z : Ab(X) → Ab(Z)`, `RH_Z : D⁺(X) → D⁺(Z)`; `Γ_Z(X, F) = Γ(Z, H_Z(F))`
     and the spectral sequence `H^p(Z, H^q_Z(K)) ⇒ H^{p+q}_Z(X, K)` are stated there with the sheaf
     on `Z`.
   - Section 20.34 (0G6Y): for a ringed space, `H_Z : Mod(O_X) → Mod(O_X|_Z)` with
     `O_X|_Z = i⁻¹O_X`, and `RH_Z : D(O_X) → D(O_X|_Z)`. Lemma 20.34.1 (0A3B): `RH_Z` is right
     adjoint to `i_* : D(O_X|_Z) → D(O_X)`. Lemma 20.34.2 (0AEF): `i_*` is an equivalence
     `D(O_X|_Z) ≃ D_Z(O_X)`, and `i_* ∘ RH_Z` is right adjoint to the inclusion `D_Z(O_X) → D(O_X)`.
     Lemma 20.34.4 (0G70): `RΓ_Z(X, −) = RΓ(Z, −) ∘ RH_Z`.

   So the anchor, `rHZ_adjunction` and `localToGlobal` are the source's own convention, item by item:
   the sheaf on `Z`, the adjunction with `i_*` (Lemma 20.34.1), and cohomology of `Z` with
   coefficients in `H^q_Z(K)`.

2. The mathematics of the objection. The reporter's argument is that `H_Z(F)` on `Z` is only an
   `i⁻¹O_X`-module, hence "not an object of the category of `O_X`-modules on which the derived
   functor `R^q H_Z` is taken". This confuses source and target. A right derived functor is computed
   by resolving in the *source* category: `H_Z : Mod(O_X) → Mod(i⁻¹O_X)` is a left exact additive
   functor (it is right adjoint to the exact functor `i_*`: a map `i_*G → F` has image supported in
   `Z`, so factors uniquely through the supported subsheaf), `Mod(O_X)` has enough injectives, and
   `R^q H_Z(F) = H^q(H_Z(I^•))` for an injective resolution `F → I^•` in `Mod(O_X)` is an object of
   `Mod(i⁻¹O_X)` on the ringed space `(Z, i⁻¹O_X)`. Nothing requires the target to be `Mod(O_X)`,
   and nothing requires `Z` to carry a scheme structure. The definition is well-posed as written.

3. The roadmap text does not say what the report attributes to it. The report says §2.7 "asks for
   `localCohomologySheaf Z F q := R^q H_Z(F)` as a sheaf of modules" (meaning `O_X`-modules). The
   section says only `localCohomologySheaf Z F q := R^q H_Z(F)`; it does not name the target
   category as `X.Modules`. Convention 2 of the README fixes `Scheme.Modules.Cohomology` for
   cohomology of `O_X`-modules, which concerns `cohomologyWithSupport`, not the target of `H_Z`.

4. The two forms are equivalent. With `i_*` exact and fully faithful with essential image the
   sheaves supported in `Z`, the `X`-valued functor of the reporter is `i_* ∘ H_Z`, and
   `R^q(i_* ∘ H_Z) = i_* ∘ R^q H_Z` because `i_*` is exact. By Lemma 20.34.2 the reporter's
   adjunction (right adjoint to `D_Z(O_X) → D(O_X)`) is the roadmap's adjunction transported along
   the equivalence `i_*`. Neither statement is stronger; the difference is a convention.

5. The pinned libraries. Pinned Tau Ceti has `Scheme.Modules.sectionsWithSupport` and
   `cohomologyWithSupport` (`TauCeti/AlgebraicGeometry/Cohomology/Support.lean`) and no
   `supportedSubsheaf*`; the named `supportedSubsheafFunctor` is newer than the pin. From the merged
   commit `a58f301` I read only the commit message and file list (it adds
   `TauCeti/AlgebraicGeometry/Cohomology/Support/Sheaf.lean` and describes `H_Z(M)` and
   `R^q H_Z(M)` for an `O_X`-module on a scheme); I did not read the declaration's statement, and
   the verdict does not depend on it.

**What I take from the reporter.** That the Tau Ceti implementation is the endofunctor
`X.Modules ⥤ X.Modules` (the `i_*` form). That is a legitimate implementation choice, equivalent to
§2.7 by point 4, and convenient in Lean because it avoids the ringed space `(Z, i⁻¹O_X)`; it does
not show the roadmap's definition is wrong.

**Why rejected and not confirmed.** The anchor is right as written, it is the cited source's
definition, and the alleged defect rests on a misreading of where the derived functor is taken. The
choice between the `Z`-valued sheaf and its pushforward is a convention the roadmap may make.

**Note for whoever closes the issue (not a correction).** One downstream roadmap cites these names:
`TauCetiRoadmap/CrystallineCohomology/README.md`, in a *Needs:* line citing SchemeAndStackFoundations
§2.7 (`supportedSubsheaf`, `localCohomologySheaf`, `rHZ_adjunction`,
`supports_localization_triangle`). Since Tau Ceti now carries the `X`-valued form, a maintainer may
wish to add a sentence to §2.7 recording that the library realises `H_Z` as `i_* H_Z` on `X` and
that `rHZ_adjunction` is then the form of Stacks, Lemma 20.34.2(3) (0AEF). That is optional
bookkeeping, not an error in the roadmap.
