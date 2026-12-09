# Review of ModularityAndLanglandsExtensions (pull request #4867 at ad68709)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 51 changed lines since `a0d9a08`. Checked: whether this head repairs the previous review's finding and correction (both repaired), the lifting theorem for extensions now stated in §2.53 against Emerton–Gee's Theorem 6.1.1, Lemma 6.3.1 and Theorem 6.3.2, the route of §2.53 against Böckle–Iyengar–Paškūnas's Propositions 2.6–2.7, the new negative-control Check, §3.33 and its Checks, the supplier citations, and the pull request's text. No finding remains, so the folder is accepted; there are one small correction and one format note, neither blocking. One point is left for the human reviewers: Arthur's book, the only source of §3.33, was not read.

## C01 — The route of §2.53 does not say that the two cyclotomic twists must leave the product of the determinants unchanged

In the route paragraph of §2.53 (line 1248), the two lifts "are twisted by powers of `ε^{p−1}`" until the weight hypothesis holds, and at the end "a twist by an unramified character … restores the determinant ψ". As written the two powers are free. If the sub of dimension `d₁` is twisted by `ε^{(p−1)a}` and the quotient of dimension `d₂` by `ε^{(p−1)b}`, the determinant of the lift is ψ times `ε^{(p−1)(d₁a+d₂b)}` times an unramified character, and no unramified twist removes a nonzero power of ε (take `d₁=d₂=1`, `a=1`, `b=0`). Böckle–Iyengar–Paškūnas (proof of Proposition 2.7, p. 7) twist the sub by `ε^{d₂(p−1)N}` and the quotient by `ε^{−d₁(p−1)N}` in their convention, so that `d₁a+d₂b=0`; the remaining discrepancy is unramified because the lifting theorem replaces the lift of the sub by another of the same weights. Adding "by powers chosen so that the product of the two determinants stays ψ" to the sentence would make the sketch complete. The statement of §2.53 is not affected.

## N01 — The supplier contracts do not list LocalGaloisDeformationRings §3.4 for §2.53

The needs line of §2.53 (line 1261) cites LocalGaloisDeformationRings §3.4 for the crystalline lifting rings of a fixed Hodge type, and the citation resolves, but the supplier contracts gained only the PadicHodgeTheory subsection; a line there for §3.4 (the crystalline quotient with trivial inertial type and regular Hodge type, and its irreducible components) would match.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.53 lifting theorem for extensions vs Emerton–Gee Thm. 6.3.2 | hypotheses read at printed p. 165; `d₁=0`; p = 2 | EG: sub with crystalline lift of weights λ, irreducible quotient over `F̄_p`, lift of weights "slightly greater" = min μ ≥ max λ + 1 at every σ, strict at one; quotient lift kept, sub lift on same component. README identical, plus λ regular | matches; README narrower by regularity, which the proof needs | none |
| §2.53 weight hypothesis, convention | `HT(ε)=−1` on both sides; Lemma 6.3.1 with V = sub ⊗ quotient^∨ | weights of V = λ − μ ≤ −1, ≤ −2 at one τ; `h¹−h¹_f = h⁰(V^∨(1)) = 0` | direction right | none |
| §2.53 "λ regular" sentence vs proof of Thm. 6.1.1 | EG §1.12 dimension formula; proof p. 160–161 | dim `R^{crys,λ}` = `1+d²+Σ_σ #{i<j: λ_{σ,i}>λ_{σ,j}}`, equal to `1+d²+[K:ℚ_p]d(d−1)/2` iff λ regular; proof uses the latter for the special fibre and bounds the locus by that minus r | README's reason is correct | none (source issue below) |
| §2.53 Check 4 (reversed weights) | p = 5, 7; p = 3 as control | `h¹(ω̄⁻²)=1+h⁰(ω̄⁻²)+h⁰(ω̄³)`: p ≥ 5 gives 1+0+0; p = 3 gives 1+1+0 (so p ≥ 5 needed). `H¹_f(χε⁻²)`: `h⁰=0`, `D_dR/Fil⁰=0` → 0; `H¹(O′(χε⁻²))` torsion-free since reduction `ω̄⁻²≠1`, so a crystalline lift splits integrally | Check true | none |
| §2.53 route vs BIP proof of Prop. 2.7 | `d₁=d₂=1`, twists (1,0) and (N,−N) | (1,0): det = ψ·`ε^{p−1}`·unramified, not repairable; (N,−N): det = ψ·unramified, repaired by an n-th root ≡ 1 | sketch omits the balance | C01 |
| §2.53 statement and Checks 1–3 (unchanged since the previous review) | n = 1; `1⊕ω̄⁻¹`, ψ = `ε⁻¹`; n = 2, weight 0 | ρ = ψ; weights {0,1}, det `ε⁻¹`; {1,−1} sums to 0 | true | none |
| §3.33 statement and Checks | weight-18 form × trivial; trivial over `ℚ(√5)`; quadratic χ | `(−1)^{18/2} = −1` (opposite type, excluded); `5^{1/2−s}` → 1 at 1/2; `W(χ)=1` | true | none |
| Reference entries | BIP Props. 2.6, 2.7; EG Thm. 6.1.1, Lemma 6.3.1, Thm. 6.3.2 and its proof | printed pp. 6, 7; 160, 165, 165, 165–167 | all agree with the text | none |
| Headline §4.34 (`satoTate_elliptic`, Lean, unchanged) | elaboration at this head | `sorry` at line 65 the only warning | unchanged | none |

- Previous review's findings at this head: R01 (Emerton–Gee's Theorem 6.3.2 unowned) repaired: §2.53 now says "The lifting theorem for extensions is also a target of this section" and "Those stacks and that bound are part of this target", and the needs line adds LocalGaloisDeformationRings §3.4. C01 (reference entries) repaired: the entries now list "Propositions 2.6–2.7, pp. 6–7" and "Theorem 6.1.1, p. 160; Lemma 6.3.1 and Theorem 6.3.2, p. 165".
- Downstream use: CompletedCohomologyAndLocalGlobalCompatibilityPartII §5.2 (local route), 3 clauses: crystalline ψ with prescribed values on `μ_p∞` → PadicHodgeTheory §3.6; regular crystalline lift of determinant ψ → §2.53; placement on components → the consumer's own declared contract.
- Downstream use: LevelOneAutomorphicFormsForClassicalGroups §1.8, 3 clauses: type → §3.4; `ε(1/2,π×π′)` → AutomorphicLFunctionsAndLocalFactors §AL.3.6.2; value 1 for same type → §3.33.
- Source locators checked against the text: 7 in 2 sources (emerton-gee-2023 lines 817–823, 6582, 6595, 6631–6634, 6797–6799, 6804–6806, 6816–6828, 6839–6843, 6864; bipd-2022 lines 243–245, 281–313).
- Cross-roadmap citations resolved: LocalGaloisDeformationRings §3.4 (on main and at this head: potentially semistable and crystalline quotients of fixed type), PadicHodgeTheory §§3.3–3.6, AutomorphicLFunctionsAndLocalFactors §AL.3.6.2, EndoscopicTransferAndUnitaryTraceComparison §11.0h; the consumers' citations of §2.53 and §3.33 at this head resolve.
- Dependency check: `depcheck: 36 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. LocalGaloisDeformationRings and PadicHodgeTheory precede this roadmap in the merge order and are on main.
- Automatic checks: all passed on this head. The pull request changes no file outside its 31 roadmap folders. Record: 6 layers at the merge base, all kept with their titles; 5 headings added, none removed; `Suggested.lean` unchanged.
- Seeded sample: none of the 15 sampled targets lies in changed or affected text; they stand as accepted on main. The README flags no locator as unverified.
- Pull request's text: the sentences about this folder (two new units §2.53 and §3.33; §2.53 states two targets, cites Theorem 6.1.1 and Lemma 6.3.1, and adds LocalGaloisDeformationRings §3.4 to its needs line) agree with the head.
- Overlap check: read AutomorphicGaloisRepresentationsPartII, PotentialAutomorphyInfrastructurePartII, ModularityAndLanglandsExtensionsPartII; nothing shared. By object, the nine roadmaps that mention Emerton–Gee were searched: none states Theorem 6.3.2, the existence of crystalline lifts or the moduli stacks of étale (φ,Γ)-modules, so §2.53 is their single owner.

Source independence: changed passages only; 7 passages compared with 2 sources (the statement, the lifting theorem, its proof outline, the route paragraph and Check 4 of §2.53 with emerton-gee-2023 §§6.1, 6.3 and bipd-2022 Props. 2.6–2.7), none shared (longest common run 5 words, "on the same irreducible component", forced by the statement); no layer is added, removed or reordered, so the arrangement was not compared; Arthur's text for §3.33 could not be read.

Research link: §2.53 is the crystalline lifting with fixed determinant by which Böckle–Iyengar–Paškūnas (2022) prove Zariski density of crystalline points for every p, resting on Emerton–Gee's (2023) lifting of extensions; §3.33 is Arthur's Theorem 1.5.3(b) (2013), used in level-one classification. Rests on the README's references and the two texts read.

## Not verifiable

- Arthur, *The Endoscopic Classification of Representations*, Theorem 1.5.3(b), pp. 47–48 of the 2011 manuscript (§3.33): no copy among the texts held for this roadmap, and the previous review's request for the Clay archive copy failed. The statement and Checks were recomputed; the wording and pages were not compared.
- The publication details of bipd-2022 (Proc. Natl. Acad. Sci. USA 120, 2023): arXiv v1 was read.

## Source issues

- **Gap** in emerton-gee-2023 at Theorem 6.1.1 and its proof, printed pp. 159–161 (and hence Theorem 6.3.2, p. 165): the source says the codimension bound holds for any Hodge type, using special-fibre dimension `[K:ℚ_p]d(d−1)/2+d²`; it should be assumed that the Hodge type is regular, the only case with that dimension by the formula of §1.12; affects the proof.

## For the human reviewers

- Not tested: Arthur's *Endoscopic Classification* (the only source of §3.33; README "Reference: arthur-2013") could not be read from a legal copy; its wording and page locators were not compared with the README.
