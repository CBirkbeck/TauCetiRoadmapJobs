# Review of ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (pull request #4629 at 233ef48)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one change narrows a citation in the *Needs:* of 8.19b from EllipticCohomology Layer 1 to EllipticCohomology §1.4. That section exists at this head, introduced by this pull request's sectioning of EllipticCohomology, and it states the ring of integral algebraic modular forms `ℤ[c₄, c₆, Δ]/(c₄³ − c₆² − 1728Δ)` from which `f = Δ^w P(j)` follows. There is no finding. Accepted with one small correction, which does not block: the supplier contract for EllipticCohomology still names the whole of Layer 1. There is one question for the author, and nothing is left for the human reviewers.

## C01 — The supplier contract for EllipticCohomology still names Layer 1 for the object the changed *Needs:* line now cites as §1.4

The point of the change is that a reader, or anyone deciding which part of EllipticCohomology this roadmap waits for, sees only the section it uses. The entry under "From TauCetiRoadmap.EllipticCohomology" (line 2672) still reads "Layer 1 (Deligne's computation of the ring of integral algebraic modular forms of level one, …). Used in 8.19b." Its parenthesis describes exactly §1.4 ("Integral algebraic modular forms": the ring, with weights 4, 6, 12). Layer 1 at this head also contains §1.5, the Tate curve and the Serre–Tate and Tate–Messing deformation theory, which 8.19b does not use. The pull request's description says citations that name a single section's object now name that section, and this entry names one. Writing "§1.4" for "Layer 1" in that entry would fix it, or "§§1.4, 1.6" if the question below is answered that way.

## Questions for the author

- 8.19b step (5) applies "modular forms of level one with coefficients in a ring" to analytic functions on `ℍ` whose `q`-expansions have coefficients in a subring `R ⊂ ℂ`. §1.4 states the algebraic ring. The passage from analytic forms with integral `q`-expansions to that ring is §1.6 ("Comparison with analytic modular forms", through the Tate `q`-expansions, "including … the integral lattice"), and the earlier citation of Layer 1 reached it. Should the integrality of `P_k` come through §§1.4 and 1.6? Or should it come straight from the field case (ImaginaryQuadraticClassNumber §3.1) by the triangular argument, using `Δ^m j^k = q^{m−k}(1 + O(q))` with integral coefficients? That argument works: in weight 12, `f = a + bq + …` gives `f = Δ(a·j + (b − 720a))`. The route does not say which is meant, so the citation cannot be settled from the text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 8.19b *Needs:* "the integral algebraic case is EllipticCohomology §1.4" | weight 12 | §1.4: weight-12 part spanned by `c₄³, c₆², Δ` mod relation = `{c₄³, Δ}` = `Δ·{j, 1}`, dim 2 = dim `M₁₂` | `Δ·P(j)`, `deg P ≤ 1` | C01 (contract only) |
| same | weight `12m`, general | `4a + 6b + 12c = 12m` forces `b` even and `3 ∣ a`; `c₆² = c₄³ − 1728Δ` reduces every monomial to `j^{a′}Δ^m` | `Δ^m·ℤ[j]_{≤m}`, as the README says | none |
| same | weight 24; weight 4 | weight 24: `Δ²{j², j, 1}`, dim 3 = dim `M₂₄`. Weight 4: `c₄`, not of the form `Δ^wP(j)`; README applies it only to `f_i^{12}`-symmetric functions, weight `12kw` | consistent | none |
| §1.4 / §1.6 convention (`c₆` sign), used through `j` | first coefficients | `c₄ = 1 + 240q`, `c₆ = −1 + 504q`: `c₄³ − c₆² = 1728q + O(q²)` = `1728Δ`; `c₆²/Δ = j − 1728` | consistent with `j = c₄³/Δ` | none |
| 8.19b (5): `P_k ∈ R[X]` for coefficients in `R ⊂ ℂ` | weight 12, `f = a + bq + …` | `Δj = c₄³ = 1 + 720q + …`, `Δ = q − 24q² + …`: `f = Δ(a·j + (b − 720a))`, both coefficients in `R` | true without §1.6; see the question | none |
| 8.19b locator: Damerell 1970, §2, Theorem 1, p. 290 | text read | Source: §2 "Statement of Theorem 1" opens p. 289; Theorem 1 printed p. 290: order `S = ℤ + fR`, `n − s₀ ∈ ℤ`, `0 < s₀ ≤ n`, `g₂, g₃` algebraic ⇒ normalised value algebraic. README: same | locator and statement right | none |
| Headline 8.5, `chowlaSelberg_classMean` (unchanged) | `D = 3, 4`; `D > 4` | `w(ℚ(√−3)) = 6`, `w(ℚ(i)) = 4`; the hypothesis `4 < D` keeps `w = 2`, where the class mean equals `γ + log(2π/√D) − L′/L(1, χ)` | hypothesis needed and present | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.19b | EllipticCohomology §1.4 | yes, `### 1.4 Integral algebraic modular forms (E1.4)`, at this head | yes: `ℤ[c₄,c₆,Δ]/(c₄³−c₆²−1728Δ)`, weights 4, 6, 12 | changed item; contract C01 |
| 8.19b | ImaginaryQuadraticClassNumber §3.1 | yes | yes: `q`-expansion principle for coefficient subfields, `F₁ = ℚ(j)` | untouched |
| 8.19b | ModularCurvesPartII §5.6 | yes | yes: `Φ_m ∈ ℤ[U,V]`, leading coefficient 1, degree `ψ(m)` | untouched |
| 8.19b | ModularCurvesPartII §1.4a | yes | yes: quasi-period `η`, `η(ω₁)ω₂ − η(ω₂)ω₁ = 2πi` | untouched |
| 8.19b | ModularForms §10D | yes | yes: `(2πi)⁻²℘(u; Λ_z) − 1/12 = X_Tate(t)`, division values, homogeneity | untouched |
| 8.19b | IntegralIwasawaTheory §6.0 | yes | yes: Siegel–Klingen rationality at every totally real base; Deligne–Ribet congruences | untouched |
| 8.19b | LFunctions Layer 2 | yes (partial zeta functions) | heading matches; as accepted on `main` | untouched |
| 8.19b | LFunctions Layer 5 | yes (finite-order Hecke L-functions) | heading matches; as accepted on `main` | untouched |
| 8.19b | LFunctions Layer 6 | yes (Grossencharacters) | heading matches; as accepted on `main` | untouched |

- Previous review: it was of another pull request's head and had no finding. Its format note concerned `*Sources:*` labels written by that pull request. This head keeps `main`'s `*KNOWN*`/`*NEW*` labels, so the note does not arise here.
- Record: README at `66d1f26` against this head: no layer, heading, statement or Lean declaration removed or renumbered; the family index files are unchanged.
- Seeded sample: of its fifteen targets only 8.19b falls in the change (its *Needs:* line). Its Damerell locator was read in the cached text (Damerell1970 lines 72–118). The other fourteen are untouched and unaffected.
- Supplier sections opened: EllipticCohomology §§1.4–1.6 at this head; EllipticCohomology on `main`, where Layer 1 has no numbered sections; the same layer at the heads of the two other open pull requests that change EllipticCohomology, neither of which defines §1.4 otherwise.
- Automatic checks: all passed; dependency check `depcheck: 35 roadmaps, 170 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged): only the `sorry` warning at line 68. The elaborated types of `logPeriod` and `chowlaSelberg_classMean` were compared with README 8.5 and are unchanged.
- Description: "against `main` it changes 87 READMEs" matches the change (86 outside this folder plus this one). The description's general rule on narrowing citations holds for the changed *Needs:* item but not for the contract entry (C01).

Overlap check: read HeightsForLogSingularMetrics, GluedTargetAndDivisionInequality and ProjectiveModelsAndPeriodBoundsOnShimuraVarieties (on `main`). None cites EllipticCohomology or the ring of integral algebraic modular forms, and the change adds no object; nothing shared. The other open pull request changing this folder (the one adding published theory to the general roadmaps) conflicts with this one only in BaseChangeAndGaloisRepresentationsForUnitaryGroups; whichever merges second is rebased, as the description says.

Source independence: changed passages only. One passage (the changed *Needs:* item) compared with 2 texts (EllipticCohomology §1.4 and Damerell 1970 §2): nothing shared beyond the name of the ring. Largest share [FormalProof], 91 citations of 86 distinct files, against at most 12 for any published source (Mumford). Arrangement not compared: the change adds, removes or reorders no layer.

Research link: 8.5 is the Chowla–Selberg formula (Chowla–Selberg 1967), read as a Faltings height (Colmez 1993). 8.14–8.19 bring Bost's slope method (Bost 1996), arithmetic Hilbert–Samuel and successive minima (Gillet–Soulé, Zhang) and Mumford's proportionality to unitary Shimura varieties. 8.19b–8.19d rest on Damerell's algebraicity of CM `L`-values (1970). This rests on the README's References.

## Not verifiable

- none for the changed passage.

## Source issues

- none

## For the human reviewers

- none
