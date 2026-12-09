# Review of ReductiveGroupsPartIII (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 33 lines changed since `0bcebc6`. The previous review had no finding; its two small corrections on §3.9 are both repaired: the *Needs* line and the Tau Ceti supplier contracts now name the pinned theorems that supply the smoothness and Lie-algebra steps of the route, each checked at the pin against what the README says of it, and §3.9 now carries the locator KMPS22 §2.1.5 with an accurate statement of what the source does not contain. No finding results and the folder is accepted; two format notes carried from the previous review remain, neither blocking. Nothing is left for a human to decide.

## N01 — The Downstream consumers section does not say what uses §3.9

One clause in that section (lines 1571–1579), such as "ShimuraVarietiesPartII §4.9 uses §§3.5 and 3.9 for the stable centralizers of Frobenius powers", would tell a reader why a general centralizer theorem stands in the layer on Serre tori and Weil points.

## N02 — Untouched text: about 60 source locators in Conventions and Layers 0–5 give line numbers of a text extraction

Locators such as "KZ25 lines 2091–2096" name places in a file a reader does not hold; the section and printed page beside each already suffice, so the line ranges can be dropped. This text is on `main` and is not part of this change.

## Previous findings

The previous review, of `0bcebc6`, had no finding (no R-numbered remark). Its small corrections and format notes at this head:

- C01 — repaired: the *Needs* line of §3.9 now names `TauCeti.smoothCommHopfAlgProperty_of_charZero`, the three `BialgHom` centralizer theorems and `BialgHom.leviDefiningHopfIdeal_eq_centralizerHopfIdeal`; the Tau Ceti contracts list them with files.
- C02 — repaired: "(KMPS22 §2.1.5, pp.22–23, for a sufficiently divisible power of Frobenius; the exact exponent `e`, the groups `S_n` and the compatibility with field extension are not in the source.)"
- N01 — not repaired: the Downstream consumers section is unchanged; written again above.
- N02 — not repaired (untouched text on `main`); written again above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §3.9 route, Lie algebra of `Z_G(λ)` via the composite `D(ℤ)→D(X^*(T))→G` (new citation of the `mapDomainBialgHom_comp` theorem) | `GL₃`, `S°={diag(t,t,t²)}`, `λ=(1,1,2)`, `q(a,b,c)=a+b+2c` | `q(e₁−e₂)=0`, `q(e₁−e₃)=q(e₂−e₃)=−1`; kernel weights: 0 (dim 3) and `±(e₁−e₂)`; total 5 = `dim(GL₂×G_m)` | matches the route's `𝔱⊕⨁𝔤_α` | none |
| Same theorem, degenerate `q` | `q=0` (trivial subgroup); `q=id` | `ker q=X`: sum of all weight spaces, the whole Lie algebra, centralizer `G`; `ker q=1`: trivial weight space, agreeing with the first Tangent theorem | consistent | none |
| Contract sentence on the Tangent theorems: hypothesis "cotangent space finite projective" | pinned `variable` lines of the file; a field `F`, `H` of finite type | both instances `Module.Finite` and `Module.Projective` on `Bialgebra.CotangentSpace R H` are in scope at the two theorems; over a field with `H` of finite type both hold | README states the hypothesis as pinned; satisfied in §3.9 | none |
| Contract sentence on smoothness of the centralizer | pinned signature | `[Algebra.Smooth R H]`, `H` in `FiniteTypeCommHopfAlgCat`, any `π : H →ₐc[R] MonoidAlgebra R X`; conclusion `smoothCommHopfAlgProperty` of the quotient by the centralizer ideal | as the README says ("smooth affine group of finite type") | none |
| Contract sentence on Cartier's theorem | pinned signature | `[Field k] [CharZero k]`, `[Algebra.FiniteType k H]` ⊢ `smoothCommHopfAlgProperty k H` | as the README says; §3.9 assumes characteristic zero | none |
| Contract sentence on the dynamic Levi | pinned signature | `leviDefiningHopfIdeal l = centralizerHopfIdeal (toMultiplicative ∘ l)` for any `l : H →ₐc[R] LaurentPolynomial R`, no hypotheses | as the README says | none |
| §3.9 locator | KMPS22 §2.1.5 (KMPS22 lines 1023–1032), printed pages 22–23 read from the running head | source: for sufficiently divisible `m` the closure is a torus and the `ℓ`-adic centralizer a Levi, connected reductive; no exponent `e`, no `S_n`, no base-change statement | the parenthesis is accurate | none |

The rows for the untouched statements stand as in the previous review, of `0bcebc6`.

- Change since `0bcebc6`: README.md 28 insertions and 3 deletions (the *Needs* line of §3.9, its locator, one Tau Ceti contract bullet, one file path); Suggested.lean one import line. The path and import change (`Hopf/Conjugation` to `Hopf/Conjugation/Basic`) is that of `main`, merged into the branch; against `origin/main` the folder differs by 75 inserted README lines only, no heading removed, no Lean change.
- Library declarations opened at the pin: 8. `TauCeti.smoothCommHopfAlgProperty_of_charZero` (`TauCeti/Algebra/AlgebraicGroup/Smooth/CharZero.lean`), `BialgHom.smoothCommHopfAlgProperty_quotient_centralizerHopfIdeal` (`…/DiagonalizableGroup/Centralizer/Smooth.lean`), `BialgHom.lieSubalgebra_centralizerHopfIdeal_toSubmodule` and `BialgHom.lieSubalgebra_centralizerHopfIdeal_mapDomainBialgHom_comp_toSubmodule` (`…/Centralizer/Tangent.lean`), `BialgHom.leviDefiningHopfIdeal_eq_centralizerHopfIdeal` (`…/Dynamic/Levi/Centralizer.lean`), and the three conjugation declarations in `…/Hopf/Conjugation/Basic.lean`; namespaces as written in the README.
- Source locators checked against the text: 1 (KMPS22 §2.1.5, pp. 22–23). Of the seeded sample only §3.9 lies in the changed text.
- Cross-roadmap citations resolved: ShimuraVarietiesPartII §4.9 still cites ReductiveGroupsPartIII §§3.5 and 3.9 at this head; §3.9 adds no roadmap supplier.
- Pull request text, read live: the row "ReductiveGroupsPartIII | §3.9" and "No existing statement of a supplier is moved or renumbered" agree with this head; its sentence on one Lean file concerns another folder.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartIII/Suggested.lean` with the new import: six `sorry` warnings (lines 96, 113, 130, 143, 225, 237), nothing else.
- Automatic checks: all passed; one note on `import Mathlib`, not raised.

Overlap check: read ShimuraVarietiesPartII, BunGAndNewtonStrata, PadicHodgeTheoryPartII; the centralizers `Z_G(γⁿ)` for `e∣n` are owned here (§3.9) and consumed by ShimuraVarietiesPartII §4.9; BunGAndNewtonStrata §1.16 owns the twisted norm centralizer, a different object; PadicHodgeTheoryPartII shares nothing. The change adds citations of pinned Tau Ceti theorems only, and no new object.

Source independence: changed passages only; 1 passage (the locator parenthesis of §3.9) compared with 1 source, KMPS22 §2.1.5, none shared beyond the two-word standard phrase "sufficiently divisible"; the change adds one KMPS22 locator, so the shares are otherwise those of `main`; contents not compared, since no layer is added, removed or reordered.

Research link: §3.9 gives the connected stable centralizers of Frobenius powers that Kisin–Madapusi Pera–Shin (2022, §2.1.5) use to define isogeny groups; through ShimuraVarietiesPartII §4.9 it serves Kisin–Zhou's (2021) independence of ℓ, the goal the README's summary names. Rests on the README and KMPS22 §2.1.5.

## Not verifiable

- None in the changed passages. Noot09 and Kottwitz82 are waived and the changed text does not cite them.

## Source issues

- **Misprint** in KMPS22 at §2.1.8, p. 24: the definition of a neat element `γ` takes the closure of the group generated by an `x` that is not introduced; it should be the group generated by `γ`; affects nothing.

## For the human reviewers

- none
