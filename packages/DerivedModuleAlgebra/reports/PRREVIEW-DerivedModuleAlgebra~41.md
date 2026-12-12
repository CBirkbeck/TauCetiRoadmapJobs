# Review of DerivedModuleAlgebra (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 106 changed lines since `d39b787`. The change is the new §1.10 (completion of unbounded complexes with bounded torsion) and one sentence in Downstream consumers; its five laws, their routes and its five Checks were recomputed and hold, the library declarations it names exist at the pin, and QWittVectors §9.5 uses exactly what §1.10 states. There are no findings; one small correction (a sentence of the description that `main`'s new §§1.11–1.14 have overtaken) and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The description says each new unit stands at the end of its layer; §1.10 no longer does

The description says of the six new units: "each at the end of its layer or numbered group, with an identifier the README did not use." For this folder the second half holds and the first does not at this head: since the branch merged `main`, Layer 3 continues after §1.10 with §§1.11–1.14 (line 2518 onward), which `main` gained in the meantime. A reader comparing the description with the README would look for §1.10 at the end of Layer 3 and find it between §1.9 and §1.11. Nothing in the README needs to change: the unit is in numerical order, `main` left the identifier 1.10 free, and QWittVectors cites it. The sentence would be right as: "each at the end of its layer or numbered group as it was when added (in DerivedModuleAlgebra, §1.10 now stands in numerical order before §§1.11–1.14, which `main` has gained since), with an identifier the README did not use."

## N01 — The guide to the layers still does not place §1.10

"How to read the build" describes Layer 3 as "Sections 1.1–1.9 prove the exactness …" (line 64) and then, in `main`'s sentence, §§1.11–1.14 (line 69); §1.10 is the one unit of the layer neither sentence covers. Writing "Sections 1.1–1.10" and adding "and the completion of unbounded complexes with bounded torsion" would place it.

## Previous findings

The previous report (of `7550235`) had no finding and no small correction; its one remark:

- N01 — not repaired: line 64 still reads "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, …"; written again above as N01.

The 243 lines by which the folder differs from `7550235` are all `main`'s text arriving through the merge (§§1.11–1.14, their sentence in the guide and their consumer sentence); the pull request's own lines, §1.10 and the QWittVectors sentence, are unchanged.

## Verified sound

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.10 Koszul unit | `K(f)` homotopy; cokernel tower; `f = 1`; `f = 0` | `h = id: K⁰ → K⁻¹` gives `dh + hd = f`; cokernel of `A[0] → K(f^n)` is `A[1]`, transition `f`; `f=1`: `K(1)` acyclic, `Λ = 0`; `f=0`: transitions `0` in degree −1, `Rlim = M` | True | none |
| §1.10 degreewise completion | column kernel; `ℤ`, `f=p`, `N=ℤ/p^m`; `N=ℤ[1/p]/ℤ` | kernel `[M^i → f^nM^i] ≃ M^i[f^n][1]`; `f^(c_i)` kills torsion so `1−t` bijective per degree; `ℤ/p^m`: both sides `ℤ/p^m`; unbounded `N`: `N^∧ = 0`, `Λ_p = ℤ_p[1]` | True; hypothesis needed | none |
| §1.10 cohomology law | Milnor sequence at `i`; `N=ℤ[1/p]/ℤ`, `i = −1, 0` | `lim H^i(M⊗K_n) = H^i(M)^∧` needs `lim H^(i+1)[f^n] = 0`; `lim¹ H^(i−1)(M⊗K_n) = 0` needs `lim¹ H^i[f^n] = 0`; `i=−1`: `ℤ_p ≠ 0^∧`; `i=0`: `0 = N^∧` | True; uses exactly `H^i`, `H^(i+1)` | none |
| §1.10 torsion conditions | general `N`; `ℤ[q]/(q²−1)`, `f=q−1`, `g=2` | `T ∩ f^nN = 0` for `n ≥ c`, so `0→T→N^∧→(N/T)^∧→0`; example: `f^nN = 0 × 2^nℤ`, `N^∧ = {(a,β) ∈ ℤ×ℤ₂, a≡β}`, torsion `{(a,0), a even}` both sides, `|N^∧/2| = 4 = |𝔽₂[f]/(f²)|` | True | none |
| §1.10 two parameters | `Λ_(g,f)` vs `Λ_gΛ_f`; `g`-torsion bound | `Λ_g X = Rlim cone(g^n)` keeps `f`-completeness; `H^j(Λ_f M) = H^j(M)^∧_f` is `g`-torsion-free, bound `c = 0`, so the cohomology law for `g` applies in every degree | True | none |
| §1.10 Check 3 (no uniform bound) | `ℤ`, `M^i = ℤ/p^i`, `i ≥ 1`, zero differential | bounds `c_i = i`, unbounded; `(ℤ/p^i)^∧ = ℤ/p^i`; cohomology killed by `p^i`, complete; `M^∧ = M = Λ_p M` | True | none |
| §1.10 Check 4 (`f = 1`, `f = 0`) | definition of bounded torsion at `f = 0` | `0^n x = 0` for `n ≥ 1`, all `x`; `0^1 x = 0`: `c = 1` works, `c = 0` fails for `N ≠ 0`; `lim N/0 = N` | True | none |
| Consumer sentence (Downstream consumers) | QWittVectors §9.5 and its contract at this head | route and *Needs* cite §1.10; contract reads `f = q−1`, `g = p`, three conditions on `M^i` and `H^i(M)`; conclusions are laws 2–5; no gap token remains (5 on `main`, 0 here) | True | none |
| Description: "each at the end of its layer" | Layer 3 headings at this head | §1.10 at line 2414, followed by §§1.11–1.14 | Overtaken | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes | yes: `derivedLimitIsoLimComplex` and exactness (§1.1), closure under limits and cones and the cohomology criterion (§1.2), universal unit (§1.3), Koszul tower with transitions `e ↦ f e` (§1.4) | internal; the unit cites no other roadmap |
| Downstream consumers | QWittVectors §9.5 | yes | yes | a consumer, not a supplier |

Downstream use: the QWittVectors import (cohomology of derived `(p, q−1)`-completion of an unbounded complex equals the completed cohomology, degreewise completion represents it, reduction mod `p` commutes), 4 clauses: degreewise representation → law 2; `H^i(Λ_h M)` → law 3; preservation of the three conditions and reduction mod `p` → law 4; `H^i(Λ_(p,h) M)` → law 5.

- Source locators: §1.10 cites no source. Read for comparison: StacksMA Lemma 15.93.18 (Tag 0920; StacksMA line 12293), which §1.4 cites and §1.10 uses, and Lemma 15.95.2 (Tag 0923; StacksMA line 12520), the ring-level statement of which the degreewise law is the module-level analogue. Of the seeded targets only 1.10 lies in the change. The README flags no locator as unverified.
- Library declarations opened at the pin: `TauCeti.derivedComplete_singleFunctor_of_pow_le_annihilator` and `TauCeti.derivedComplete_iff_isDerivedComplete_homology` (`TauCeti/RingTheory/AdicCompletion/DerivedComplete.lean`), `TauCeti.ModuleTower.derivedLimit` and `derivedLimitIsoLimComplex` (`TauCeti/Algebra/Category/ModuleCat/Tower/DerivedLimit.lean`), `subsingleton_limOne_of_isMittagLeffler` (`…/Tower/MittagLeffler/Basic.lean`), the six-term sequence (`…/Tower/SixTerm.lean`), `ComplexTower` (`…/Tower/Milnor/Basic.lean`).
- Cross-roadmap citations resolved: QWittVectors on §1.10 (4 places at this head, none on `main`, where the gap token stands 5 times).
- Record: no layer, heading or line of the README at the merge base is removed or retitled (106 insertions, 0 deletions); `Suggested.lean` is untouched.
- Ids and other pull requests: `main` has no unit 1.10 and mentions the number nowhere in this README; a trial merge of this head with `main` is clean; the one other open pull request changing the folder (the marking of core roadmaps) merges cleanly with this one.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Nothing changes outside the pull request's ten named folders.
- Elaboration: `lake env lean` on `TauCetiRoadmap/DerivedModuleAlgebra/Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else.
- Automatic checks: all of the worker's pass at this head.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared (DerivedDeRhamCohomology states the bounded-torsion completion only for a divided power ring and cites this roadmap's §§1.2–1.5; EnhancedDerivedSheaves compares its sheaf completion with the module completion supplied here).

Source independence: changed passages only; 1 passage (the degreewise law of §1.10) compared with 1 source (StacksMA Lemma 15.95.2), none shared, and §1.10 cites no source; largest share StacksMA, 45 of 208 bracketed citations; contents not compared, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner, Lemma 4.25, per that README), within the derived completion of Bhatt–Scholze 2019 and Stacks §15.93–15.95. Rests on the READMEs and StacksMA.

## Not verifiable

- IllusieCC is settled as uncertified; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
