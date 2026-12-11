# Review of ProfiniteCohomologyPartII (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `32c9f79`. The change replaces the declared gap for the independence of Massey values from their representatives (§0.4, the Layer 0 Dependencies, the scope and the supplier contracts) by citations of DGAInfinity §8.5, which this pull request adds; the folder is as the previous review read it, and that review had no finding to repair. §8.5 is at this head and states what §0.4 uses; its route was recomputed by hand and the invariance by enumerating 32,768 changes of representative, and the build and the dependency check are clean. Accepted with no finding, two small corrections (the README's citation still omits that §8.5 assumes `n ≥ 2` and has the opposite sign; and, in untouched text, the characteristic-`p` gap inherited from `main`) and no format note; nothing is left for a human to decide.

## C01 — §0.4 calls itself the specialization of DGAInfinity §8.5, but §8.5 assumes `n ≥ 2` and gives each defining system the negative of the value of §0.3

The pull request's description now says both things; the README does not, and it is the README an implementer reads. §8.5 fixes `n ≥ 2` and takes as value the class of `Σ_{0<m<n} δ_{0m}δ_{mn}`; §0.3 has the same equations but the value `−Σ a_0m ∪ a_mn`. Over `Γ = (ℤ/3)²`, `R = 𝔽₃`, `n = 2`, with the coordinate characters `x, y`, §0.3 gives `{−[x ∪ y]}` and §8.5 gives `{[x ∪ y]}`; they differ, since every coboundary `f(h) − f(g+h) + f(g)` is symmetric in `(g, h)` and `x(g)y(h)` is not. The truth of §0.4 is untouched: negation is a bijection of `H²`, and for `n = 1` every value is the empty sum `0`.

Smallest repair: in §0.4 (lines 276–277), replace "This is the specialization to `C•_cts(Γ, R)` of DGAInfinity §8.5." by something like "For `n ≥ 2` this is DGAInfinity §8.5 for `1 × 1` blocks in `C•_cts(Γ, R)`, whose values are the negatives of those of 0.3; for `n = 1` every value is `0`."; in the contract entry for §8.5 (line 2075) add "for `n ≥ 2`".

## C02 — Untouched text: `README.md` §7.4 (lines 1204 and 1209), the Layer 7 Dependencies (line 1322), the scope (line 1945) and the ProfiniteCohomology contract (line 2060) still declare the characteristic-`p` vanishing of `H²(Γ_K, ℤ/p)` as a gap against ProfiniteCohomology Layer 9

The characteristic-`p` half of the easy local case of 7.4 rests on a statement no supplier makes: ProfiniteCohomology on `main` has no Artin–Schreier sequence and no characteristic-`p` bound in Layer 9 (9.1–9.8) or in Layer 11 (11.1–11.8). The text is `main`'s and the change does not touch it, so this does not block. The repair is the usual one: state it in ProfiniteCohomology as a new section at the end of Layer 9 and cite that section in place of the token, or state it in this roadmap. LocalFieldsRamificationPartII on `main` (§3.5 and its contracts) declares the same gap against the same supplier, so one section there serves both.

## Verified sound

| Statement | Instance | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §0.4, independence of representatives (citation changed) | `Γ = ℤ/2` swapping `x, y` in `R = 𝔽₂[x,y]/(x,y)²`; `n = 3`; 4 cocycles, so 64 triples, × 512 gauges `u ∈ R³` | `d⁰u ∈ {0, x + y}`, so representatives vary; `|B²| = 16`; value sets of sizes 0, 1, 2 occur for 24, 16, 24 triples | `V(a) = V(a + du)` in all 32,768 pairs; 0 differences | holds | none |
| §0.4 against §8.5, sign of the value | `Γ = (ℤ/3)²`, `R = 𝔽₃`, `n = 2`, characters `x, y` | §0.3: `{−[x ∪ y]}` | §8.5: `{[x ∪ y]}`; `x ∪ y` at `((1,0),(0,1))` is 1, at the swap 0; coboundaries symmetric | sets differ; invariance unaffected | C01 |
| §0.4 at `n = 1` | any `Γ, R`; `a₀₁` and `a₀₁ + du` | §0.3: no equation, value the empty sum, `V = {0}` for both | §8.5: assumes `n ≥ 2` | §0.4 true; outside §8.5 | C01 |
| §8.5 route as §0.4 uses it: corner of the curvature | `G = 1 + U` block unitriangular | `G⁻¹E₀ₙ = E₀ₙ` (column 0 of `G⁻¹` is `e₀`) | `E₀ₙG = E₀ₙ` (row `n` of `G` is `eₙ`); so `G⁻¹κG = κ` | holds | none |
| §8.5 route: clearing the corner | `δ″ = δ′ − bE₀ₙ` | `δ′E₀ₙ = 0` (column 0 of `δ′` zero), `E₀ₙδ′ = 0` (row `n` zero), `E₀ₙ² = 0` | `κ(δ″) = κ(δ′) − (db)E₀ₙ`: same class | holds | none |
| §8.5 Check at `n = 2` against the §0.4 Check | `G⁻¹ = 1 − U + U²` | `(G⁻¹δG)₀₂ = a₁u₂ − u₁a₂`, `(G⁻¹dG)₀₂ = −u₁du₂` | `d(u₁a₂ − a₁u₂ + u₁du₂) = du₁a₂ + a₁du₂ + du₁du₂`; §0.4's Check is its negative with `(u₀, u₁)` | consistent | none |
| §0.4 Check, the `𝔽₉` witness (untouched, affected by the citation) | `Γ = ℤ/2`, `i ↦ −i`, `u₁ = i`, `a₀₁ = d⁰i`, at `(σ, σ)` | `a₀₁(σ) = −2i = i`; `−(a₀₁ ∪ du₁) = −(i · σ(i)) = −1 = 2` | `d(a₀₁ ∪ u₁)(σ,σ) = σ(1) − 0 + 1 = 2` | holds | none |
| Contract entry §8.5 (line 2075, changed) | against §8.5's hypotheses | contract: unital DG algebra or DG category, any commutative ring | §8.5: with or without unit, `n ≥ 2`, `p_i ≥ 1` | covered; silent on `n ≥ 2` | C01 |
| §7.4, characteristic-`p` case (inherited gap) | `K = 𝔽_p((t))` | needed: `H²(Γ_K, ℤ/p) = 0` | no section of ProfiniteCohomology on `main` states it | unowned since `main` | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | DGAInfinity §8.5 | yes, added at this head (end of Layer 8, after §8.4) | yes for `n ≥ 2`: `1 × 1` blocks, degree-zero `u_i`, any commutative ring | sign opposite, `n = 1` trivial (C01) |
| §0.4 | ProfiniteCohomology Layer 2 | yes, on `main` | yes: the explicit low-degree complex (unchanged) | — |
| Layer 0 Dependencies | DGAInfinity Layers 1 and 8 | yes, on `main` and at this head | yes | — |
| Scope (line 1948) | DGAInfinity §8.5 | yes | yes | — |
| Contract (line 2075) | DGAInfinity §8.5 | yes | yes, omitting `n ≥ 2` | C01 |

- Previous review (same folder text, no finding): nothing to repair; its two small corrections stand as C01 and C02. The folder and DGAInfinity are unchanged since the head it read.
- Record: 12 layers at `32c9f79` and at this head, no heading or Lean declaration removed, added or restated; the change removes only the gap token and its contract wording.
- Source locator checked: 1 (HW, §7, p. 26; printed page 26, HW line 1096–1099: another choice of cocycles conjugates the lift). Of the sample only 0.4 lies in changed text; the other 14 targets are untouched and unaffected.
- Library opened at the pin: Tau Ceti `Algebra/Homology/AInfinity/Algebra/Massey/Higher.lean` (`masseyProduct`, `MasseyDefiningSystem.value_mem`; no invariance under change of representatives) and `Algebra/Homology/DG/Twisted/Gauge.lean` (`gauge` by closed units of degree zero, not `1 + U`): §8.5 duplicates nothing.
- Cross-roadmap citations resolved: 5 (table above); DGAInfinity on `main` ends Layer 8 at §8.4 and the other open revision of DGAInfinity has no §8.5, so the id has one adder.
- Elaboration: `lake env lean` on `Suggested.lean` gives no error and 8 `sorry` warnings; the file is unchanged since the merge base, and the elaborated signatures of its 17 declarations show no lost binder.
- Automatic checks: all pass on this head. Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its title, the DGAInfinity row of its table and its note on the sign and on `n ≥ 2` agree with this head; the generated status file of the folder still names the closed gap once, as the description says. Downstream use: not run (review of the change; headline statements and `Suggested.lean` untouched).

Overlap check: read ProfiniteCohomology (main), ArithmeticGaloisDuality (main), DGAInfinity (main, this head, the other open revision); the one shared object of the changed text, gauge invariance of degree-one matric Massey products, is owned by DGAInfinity §8.5 and cited here.

Source independence: changed passages only; 4 passages (the §0.4 sentence and needs line, the Layer 0 Dependencies, the scope line, the §8.5 contract) compared with 1 source (HW §7), none shared; largest share HW, 38 of 42 parenthesised locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion, Layer 4 rests on Michailov (2013) and Moravec (2012). Rests on the README's Summary and References and on HW §7.

## Not verifiable

- Dwyer, Theorem 2.4: settled as cited by its locator alone; the change does not touch it.

## Source issues

- none

## For the human reviewers

- none
