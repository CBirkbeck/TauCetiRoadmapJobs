# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at f95e1f4)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 58 changed lines since `8c4420f`. The change adds one supplier section, §A4.15, the vector extension `G_B` of a biextension. Its four clauses, its three Checks and its route were recomputed, together with the vector-group convention it shares with §A4.2, and all hold. §A4.15 rests on §A2.12, which only the open revision #9810 adds, so this folder merges after #9810, as the description's merge order already says. No finding remains; there are two small corrections (the *Needs:* line omits two inputs; §A4.15 is also added, on another subject, by #9835) and two format notes, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §A4.15 omits inputs that its statement and route use

The line (line 2435) reads "A4.2, A2.12; SchemeAndStackFoundations §1.15". A reader or a scheduler going by it would not see these three inputs:

- **Contracted products.** Clause (c) forms the contracted product of `pr_1^*P` and `pr_2^*P`. That is SchemeAndStackFoundations §1.16 (`contractedProduct`, and `pushforwardTorsor` along the addition `V × V → V`); §1.15 states only torsors and their representability.
- **The Lie algebra of a group scheme over a base.** §A4.15 uses `Lie(Y)`, `Lie(B_x)` and their tangent sequences for commutative group schemes that need not be abelian schemes (in (d), not even smooth). A1.3 states `Lie(A/S) = ω_A^∨` only for abelian schemes, and SchemeAndStackFoundations §3.8 gives `e^*Ω` but not the Lie functor. JetSchemesAndArcSpaces §5.2, the case `m = 0`, states for every group scheme `G` over `S` that `ker(J_1 G → G)` is commutative, isomorphic to `𝕍(ω_G)`.
- **The Tau Ceti declarations of the route.** The route names `CategoryTheory.ShortComplex.baerSum` and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum` (both in `TauCeti/Algebra/Homology/Ext/BaerSum.lean` at the pin).

No stated result changes. The fix would be: "*Needs:* A4.2, A2.12; SchemeAndStackFoundations §§1.15 and 1.16; JetSchemesAndArcSpaces §5.2; Tau Ceti `CategoryTheory.ShortComplex.baerSum`, `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`." It would also add JetSchemesAndArcSpaces to Layer A4's Dependencies, which already cover A2 and SchemeAndStackFoundations Layer 1.

This was tested on a merge of this head with #9810. With that line, the dependency check reports 166 roadmaps, 1120 edges, 0 problems, and the section check reports 0 findings.

## C02 — §A4.15 is also added, on another subject, by the open revision that adds NeronModelsAndHeightsPartII (#9835)

At #9835's head, §A4.15 is "First étale cohomology over a separably closed field". The second to merge renumbers its addition and its citations. The description already says this, and its merge order for this folder puts this pull request before #9835, so nothing is asked of this text.

## N01 — "Adjoint pair" in §A4.15 (b) is not defined in this README

Line 2405 uses the phrase. It is AbelianDualityAndLifting §1.1(e)'s term, and §A2.12 (1) expresses the same condition as the existence of the morphism of biextensions. A possible wording: "over a pair of homomorphisms `(f : X → X′, g : Y′ → Y)`".

## N02 — `## Downstream consumers` has no entry for CrystalsAndSyntomicWindowsPartII

That roadmap uses §A4.15 (a)–(d) in its §3.5. A supplier addition may add that one line (line 4790 onward).

## Verified sound

Previous review: it read another pull request's head (#9810 at 71c17c1) and had no finding, so nothing is due here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A4.15 | AbelianSchemesAndArithmeticModuli A2.12 (own id) | at #9810 head f3fbafb, line 1263; not at this head | yes | Row extension at a point; Baer sum of rows at `x`, `x′` is the row at `x + x′`; rows identified with pull-backs under a morphism; row at `0` split by the unit (its (2)). |
| A4.15 | AbelianSchemesAndArithmeticModuli A4.2 (own id) | yes, line 1720 | yes | `V(F) = Spec Sym(F^∨)`, kernel `V(ω_{A^∨})`; unique map of extensions `E(A) → G` for every vector extension. |
| A4.15 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors, `torsorRepresentability`; the contracted product of (c) is §1.16 (C01). |

| statement | instances tried | values computed | result; change |
|---|---|---|---|
| A4.15 (a), tangent sequence | row `B_x` a Zariski-locally trivial `𝔾_m`-torsor; lift `T[ε]`-point via local unit lift `u ∈ O_T^× ⊂ O_{T[ε]}^×` | kernel `Lie(𝔾_m) = O_T`, surjective locally; quotient `Lie(Y_T)` locally free ⇒ locally split | holds; none |
| A4.15 (a), fibre over 0 | canonical splitting `σ_0` of `B_0 = 𝔾_m × Y_T`; `σ ↦ σ − σ_0` | first law sends `σ_0 + σ_0` to `σ_0` (axes trivialised compatibly, A2.12); fibre `= Γ(T, ω_Y ⊗ O_T)` | additive; none |
| A4.15 (a), torsor and dimension | `X = E` elliptic, `Y = E^∨`, Poincaré `B` | universal row's Lie sequence `0 → O_E → · → O_E → 0`; `dim G_B = 1 + 1 = 2 = dim E(E)` (A4.2 Check 2) | holds; none |
| A4.15 (b), vector part | `g = [n]` on `Y′ = Y`; `g = 0` | pulled-back section `s ↦ s∘dg`; difference `δ ↦ nδ`; `g = 0`: vector map `0` = transpose of `dg` | holds; none |
| A4.15 (c), unit and inverses | `μ(a,a) = a + c` on `P_0`; trivial `P = X × V`, symmetric cocycle `f` | `e = a − c`, unique (`e + 2v = e + v ⇒ v = 0`); `b = μ(e,a)` satisfies `b = b + w ⇒ b = a`; trivial `P`: `e = (0, −f(0,0))` | holds; none |
| A4.15 (d) and Check 2 | `α_p`, `μ_p` over `𝔽_p`; `μ_p` over `ℤ` | `Lie(α_p)(R) = R` (`(bε)^p = 0`); `Lie(μ_p)(R) = R` (`(1+bε)^p = 1`); over `ℤ`: `{b : pb = 0}` is `0`, over `𝔽_p` it is `𝔽_p` | Check 2 true; none |
| Check 1 | `Y = α_p`, `X = 0`, trivial `B` | `Lie(𝔾_m × α_p) = O ⊕ O`; `G_B = 0 × V(O) = 𝔾_a` | true; none |
| Check 3 | trivial biextension of any `(X, Y)` | rows `𝔾_m × Y_T`, canonical splittings add; `G_B = X × V(ω_Y)` | true; none |
| `V(·)` convention | `V(F) = Spec Sym(F^∨)` (A4.2, line 4973) | points `Hom(F^∨ ⊗ O_T, O_T) = Γ(T, F ⊗ O_T)`; matches (a) and (d); `X = A`, `Y = A^∨` gives A4.2's kernel `V(ω_{A^∨})` | consistent; none |
| Route, `E(X) → G_B` | A4.2 universal property, `F = ω_Y` finite locally free | unique `u` and map of extensions exist; only a homomorphism is claimed (an isomorphism is not) | true; none |
| Consumer: CrystalsAndSyntomicWindowsPartII §3.5 (a)(i), step 6 | `Y` with a tangent basis; bend over `(F_c, V_d)` | basis gives `Lie(Y_T) ≅ O_T^I` with base change, so (d) applies; (b) gives vector part `(dV)^t`; (c) with trivial `P` and cocycle | uses agree; none |

Downstream use: the consumer's description of `G_B` on local-ring points in CrystalsAndSyntomicWindowsPartII §3.5(a)(i), 4 clauses:
- biextension of `(X, Y)` by `𝔾_m` → §A2.12 (at #9810's head);
- `G_B` for `Y` with a tangent basis, not necessarily smooth → §A4.15 (d);
- group structure from the symmetric 2-cocycle → §A4.15 (c);
- the homomorphism `G_B → G_{B′}` along a bend, with vector part the transpose → §A4.15 (b).

- **Source locators:** none in the change. The seeded sample falls wholly in untouched text, and nothing in the change is flagged unverified.
- **Library, opened at the pins:**
  - Tau Ceti `CategoryTheory.ShortComplex.baerSum` (def) and `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`, both in `TauCeti/Algebra/Homology/Ext/BaerSum.lean`.
  - `IsShortExact.regularVectorSection` (`TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean`) gives sections of affine vector extensions, the converse direction of (c), so it is not a duplicate.
  - No biextension appears in the pinned Mathlib or Tau Ceti.
- **Ownership:** main and the open heads were searched for Extrig, rigidified extensions, vectorial biextensions, factor sets and contracted products. The hits are other objects:
  - LubinTateFormalModulesAndQuasiCanonicalLifts §4.3a: formal groups;
  - factor sets of abstract groups (FiniteGroupExtensionSplitting, InductionRestriction);
  - AbelianSchemesAndArithmeticModuliPartII §P1.1: the Poincaré bundle on `A × E(A^∨)`;
  - AbelianDualityAndLifting §3.6 at #9810: row extensions, no `G_B`.
- **Automatic checks:**
  - Dependency check: `depcheck: 165 roadmaps, 1117 edges, 0 problem(s)`.
  - Section check: one UNRESOLVED line for §A2.12. On a merge of this head with #9810's head f3fbafb (clean merge) it reports `sections: 0 finding(s)`.
  - The supplier-gap check passed.
- **Elaboration:** `lake env lean` on `Suggested.lean` exits 0 with 21 warnings, all `sorry`. The change touches no Lean.
- **Record:**
  - 58 insertions and 0 deletions; no layer, item or declaration is removed or retitled.
  - §A4.15 is the next free id, placed at the end of Layer A4 before its Examples, with no record line.
  - No hidden characters, HTML comments or TeX.
  - `metadata.toml` keeps `core = true`. No fingerprint changes, and nothing outside the pull request's own folders.
- Filed text: none found.

Overlap check: read the scope of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory. The first two consume Layer A2's dual and Poincaré biextension from here, and the third shares nothing with the change. `G_B` and the factor-set clause have one owner, this roadmap.

Source independence: changed passages only; §A4.15 cites no source, so there is no locator to set its text beside. Its five passages ((a)–(d) and the route) use this README's own notation (`G_B`, rows, `V(ω_Y)`) and match no wording of the open sources read. Mazur–Messing, the nearest published treatment, is paywalled and was not compared. No layer is added, removed or reordered, so the contents were not compared.

Research link: §A4.15 describes the vector extension of the Poincaré biextension through rigidified rows, as in Mazur–Messing 1974 (Extrig) and Coleman 1991 (*Invent. Math.* 103, universal vectorial biextension and p-adic heights). CrystalsAndSyntomicWindowsPartII §3.5 uses it on the route to the Birch–Swinnerton-Dyer formula over global function fields. This rests on A4.2 of this README and on that roadmap's README.

Scope: mainstream mathematics — §A4.15 is the rigidified-extension (Extrig) description of vector extensions in Mazur–Messing (Springer LNM 370, 1974; venue checked on Crossref, text not opened), set on SGA 7 I biextensions (Springer LNM 288, 1972). The roadmap rests on Faltings–Chai (Springer Ergebnisse 22, 1990), and a maintainer ruled the pull request in scope.

## Filed text

Filed text: none found.

## Not verifiable

- Mazur–Messing, *Universal extensions and one dimensional crystalline cohomology*, Springer LNM 370 (1974): paywalled at Springer, with no open copy. Its venue was checked on Crossref; it is used only for the Scope line, and the change cites no locator in it.

Automatic checks set aside as false positives: the section check, whose one line reports §A2.12 as never defined. §A2.12 (biextensions by `𝔾_m`) is added to this roadmap by the open revision #9810 (AbelianDualityAndLifting), which the description's merge order puts first in this folder. On a merge of #9810's head with this head the section check reports 0 findings.

## Source issues

- none

## For the human reviewers

- none
