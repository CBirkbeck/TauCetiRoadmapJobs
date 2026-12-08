# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `7d85c93`. The new §2.14 (the unipotent étale category of a connected normal variety over an algebraically closed field, with its `H¹` isomorphism, `H²` injection, lifting criterion and finite towers) and its five Checks were recomputed on `𝔸¹` in characteristic p, `𝔾_m`, an elliptic curve and `ℙ²`, and they match clause by clause what EllAdicHomotopyTypesAndWeights §8.4 takes from it: no finding. Two small corrections (the *Needs:* line omits the owner of the group–Lie algebra cohomology comparison behind the clause on `H²(u_x)`; the section has no source locator) and three format notes (one in untouched text) remain, none blocking, and nothing is left for the human reviewers to decide.

## C01 — The *Needs:* line of §2.14 omits the owner of the comparison between the cohomology of `U_x` and that of its Lie algebra, which the clause on `H²(u_x)` uses

An implementer of the last sentence of (b), "`H^1(u_x)=H^1_et(X,ℚ_ℓ)` and `H^2(u_x)` embeds in `H^2_et(X,ℚ_ℓ)`", needs `Hⁱ(U_x,ℚ_ℓ) ≅ Hⁱ(u_x)` for a pro-unipotent group in characteristic zero. None of the sections the line names provides it: §1.3, §§2.1–2.3, IG.0.3 and EtaleCohomologyFoundations §§F.0.2, F.3, F.4.5 do not state it, and Lie algebra cohomology is defined nowhere in this README. CohomologyOfGroupSchemesAndCurrentAlgebras, on main, owns it. Its §3.3 proves `Hⁿ(U,M) ≅ Hⁿ(Lie U,M)` for smooth unipotent U of finite type in characteristic zero, and its §1.3 passes rational cohomology to filtered colimits of Hopf algebras, that is, to the pro-unipotent `U_x`. That roadmap does not cite this one, so the new edge creates no cycle. The line has a second gap of the same kind. The route of (c) uses a scheme-theoretic section of a surjection of unipotent groups. That is part (b) of the Layer 2 preamble "Unipotent groups and their homogeneous quotients in characteristic zero", which the line does not list either.

The smallest repair adds "CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (rational cohomology of pro-unipotent groups; Hochschild's comparison with Lie algebra cohomology)" and the preamble's anchor to the *Needs:* line. A matching line could go in the supplier contracts. The repair also makes the description's sentence "Units without a source line derive their statement from the sections named in their *Needs:* line" true of §2.14.

## C02 — §2.14 states a comparison theorem without a locator

A reader cannot check (b) against the literature. The first step of its route, that `H²` of the ℚ_ℓ-pro-unipotent completion injects into continuous `H²` of the profinite group `π₁^ét(X,x)` for every unipotent coefficient module, is a published theorem about completions. It is not a statement of any section the *Needs:* line names. The section cites no source at all, and it is the only unit of Layer 2 without one. Its route does give a correct argument: a splitting over `π₁` extends to `U_x` by the universal property, and the image of `π₁` is Zariski dense. The smallest repair is to add the locator of a published statement of the `H¹` isomorphism and `H²` injection for unipotent completions of profinite groups. Alternatively, one sentence could say that the route given is the proof.

## N01 — Layer 2's Dependencies paragraph does not list §2.14's new inputs

The paragraph at line 5392 collects the inputs of every other section of Layer 2. It lacks §1.3 and EtaleCohomologyFoundations §§F.3 and F.4.5, which §2.14 needs.

## N02 — "Tau Ceti continuous group cohomology" in §2.14's *Needs:* line names no declaration

The carrier is Mathlib's `continuousCohomology` (`Mathlib.RepresentationTheory.Homological.ContCohomology.Basic`), with Tau Ceti's API under `TauCeti.RepresentationTheory.Homological.ContCohomology`. §1.3 already names `continuousCohomology`.

## N03 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

In `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md`, the spans "`subgroup H¹_g(G_F,V)`" and "`H¹_g at`" (§4.6, line 6703) and "`subgroup H¹_g`" (supplier contracts, line 9035) include the words "subgroup" and "at". Moving those words outside the backticks fixes them. This is for a separate pull request.

## Previous review

- C01 of the previous report (an order for #3027 missing from the description of #4656) concerned another pull request's text. That pull request has merged as the merge base `7d85c93`, so it is moot here.
- N01 of the previous report (code spans in §4.6 and the supplier contracts) is not repaired. It lies in untouched text that the change does not affect, and it is N03 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.14(a): lisse `ℚ_ℓ`-sheaves of finite unipotent length = continuous unipotent `π₁`-representations; `U_x` the completion | `𝔾_m`; nodal `ℙ¹/(0∼∞)`; order-2 character | `𝔾_m`: `End(1)=H⁰=ℚ_ℓ`, `U_x=𝔾_a`. Nodal curve: loop multiplier ℓ, no global lattice (F.4.5 Check), excluded by normality. Character: not unipotent | Holds; normality is used | none |
| §2.14(b): `Hⁱ(U_x,V)→Hⁱ_et(X,L)` bijective for i≤1, injective for i=2 | `ℙ²`; elliptic curve E; `𝔾_m` | `ℙ²`: `0→ℚ_ℓ(−1)` injective, not onto. E: dim `H¹` 2=2, `H²` 1→1 bijective. `𝔾_m`: 1=1, 0=0 | Holds; degree-2 surjectivity rightly not claimed | none |
| §2.14(b) route: finite levels and `lim¹` | `T=ℤ_ℓ` on `𝔾_m`; ε² via Leray | `H⁰(ℤ/ℓ^m)`, `H¹(ℤ/ℓ^m)` finite, so `lim¹=0`; `R¹ρ_*=0` gives `E₂^{2,0}↪H²`; lim, then ⊗ℚ, keeps injectivity | Supported by §1.3, F.3, F.4.5 | none |
| §2.14(b) clause: `H¹(u_x)=H¹_et`, `H²(u_x)↪H²_et` | E (abelian `u`, dim 2) | `H¹(u)=u∨`, dim 2; `H²(u)=Λ²`, dim 1; needs `Hⁱ(U)≅Hⁱ(u)` (CohomologyOfGroupSchemesAndCurrentAlgebras §3.3), not cited | True; provider missing from the *Needs:* line | C01 |
| §2.14(c): lift ⇔ class vanishes in `H²(U_x,V)` ⇔ in `H²_et`; lifts form an `H¹`-torsor | E, n=1, Heisenberg `U₃→𝔾_a²`, central `V=𝔾_a`; `𝔾_m` | E: class = cup-product generator ≠0 in `ℚ_ℓ(−1)`, so no lift (`U_x` abelian, `U₃` not). `𝔾_m`: `H²(u,V)=0`, so lifts exist | Holds in both directions | none |
| §2.14(d): `U⟨1⟩` = vector group on `H¹∨`; `A_n` finite-dimensional | `𝔸¹` char p; `𝔾_m`; E | dim `U⟨1⟩`: 0, 1, 2; `𝔾_m`: `A_n=ℚ_ℓ[T]/T^(n+1)`, dim n+1 | Holds | none |
| Check 1: `𝔸¹`, char p>0 | ℓ≠p, k algebraically closed | `H¹(𝔸¹,μ_ℓ)=k*/k*^ℓ⊕Pic[ℓ]=0`, so `U_x=1`; `H¹(𝔸¹,ℤ/p)=k[t]/{g^p−g}≠0`, the wild part | True | none |
| Check 2: `𝔾_m` | k algebraically closed | `H¹=ℚ_ℓ(−1)`, dim 1 (Kummer); `H²=0` by affine Artin vanishing (F.3, q>1); `U_x=𝔾_a` | True | none |
| Check 3: elliptic curve | any characteristic ≠ ℓ | `π₁` abelian, so `U_x` abelian; dim `H¹`=2; `Λ²H¹→H²` is the perfect cup pairing, dim 1 → dim 1 | True | none |
| Check 4: `ℙ²` | — | `π₁=1`, `U_x=1`, `H²(u)=0`; `H²_et=ℚ_ℓ(−1)`, dim 1 | True; witnesses non-surjectivity | none |
| Check 5: rank one, finite monodromy | character χ of order 2 | unipotent forces `χ(g)−1` nilpotent, a scalar, hence 0, so χ=1: contradiction | True | none |
| Added consumer line; EllAdicHomotopyTypesAndWeights §§8.4–8.5 and its contract | hypotheses and objects consumed | Both sides: connected, normal, separated, finite type, k algebraically closed, ℓ invertible; consumes (a), (b) `H¹`/`H²`, (d) towers | Match | none |
| §1.3, cited: ε⁰, ε¹ bijective, `R¹ρ_*L=0` | `ℙ¹`, `M=ℤ/ℓ` | Stacks Lemma 59.64.4: finite locally constant ⇔ represented by finite étale; ε²: `0→ℤ/ℓ` injective | Supports §2.14's ε² step | none |

Headline theorems and `Suggested.lean` are unchanged since the merge base. The rows of the last full review for them stand.

- Source locators checked: 2, both cited by §1.3, on which §2.14's degree-2 step rests: Stacks Lemma 59.64.4 (`stacks` line 232536) and Lemma 59.65.1 (`stacks` line 232586). §2.14 itself carries none (C02).
- Library declarations opened at the pins: Mathlib `continuousCohomology` (`Mathlib/RepresentationTheory/Homological/ContCohomology/Basic.lean`); the Tau Ceti `RepresentationTheory/Homological/ContCohomology/` API. Neither library has a unipotent or Malcev completion or rational cohomology of group schemes (`TauCeti/GroupTheory/MalcevEquation.lean` is about group equations).
- Cross-roadmap citations resolved: 9 in all. Four are §2.14's suppliers on main: IG.0.3 (rational `ℚ_p`-local systems), EtaleCohomologyFoundations §F.0.2, §F.3 (finiteness, affine vanishing) and §F.4.5 (rational realization; a normal X gives global lattices). Four are the consumer's places citing §2.14 (§8.4, §8.5, Dependencies, contract). The ninth is CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (C01).
- Dependency check: `depcheck: 48 roadmaps, 203 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. In the merge order, this roadmap is on line 188 and its consumer EllAdicHomotopyTypesAndWeights on line 319.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, not raised. Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8).
- Record: no layer, heading, item or Lean declaration removed or renumbered. One heading was added, §2.14, under an unused id at the end of Layer 2.
- Overlaps: a trial merge with the head of #3027 available here (`3bddf73`) conflicts only in Layer 2's Dependencies paragraph, which this pull request does not change. No id this roadmap cites is dropped, and this pull request drops none.
- Pull request text: the table row "§2.14", "one line per supplier naming the new consumer" and "Every cited roadmap is on `main`" hold for this folder. The sentence on units without a source line fails for (b)'s Lie algebra clause (C01).

Downstream use: EllAdicHomotopyTypesAndWeights §8.4 (the unipotent étale group of a normal variety against the 1-minimal model), 5 clauses: pointed unipotent Tannakian category → §2.14(a) with §2.1 and MotivesAndAlgebraicCycles §§6.1–6.3; universal property of the completion → §2.14(a); `H¹` isomorphism and `H²` injection → §2.14(b), with the Lie form from CohomologyOfGroupSchemesAndCurrentAlgebras §§1.3, 3.3 (C01); finite-depth obstruction and lifting → §2.14(c); finite towers → §2.14(d) with §2.3.

Overlap check: read InverseGaloisAndArithmeticFundamentalGroups, PadicDifferentialEquationsAndRigidCohomology and EffectiveDiophantineMethods (closest on main by vocabulary; the open list contains only revisions of InverseGaloisAndArithmeticFundamentalGroups; the list by results is empty). For §2.14's objects, also read EllAdicHomotopyTypesAndWeights, EtaleHomotopyTypes, RationalHomotopyModels and CohomologyOfGroupSchemesAndCurrentAlgebras. Owners: the ℓ-adic unipotent completion of `π₁` of normal varieties is owned here only (the consumer hands it here); `ℚ_p`-local systems by InverseGaloisAndArithmeticFundamentalGroups IG.0.3 (cited); rational realization by EtaleCohomologyFoundations §F.4.5 (cited); Hochschild's Lie comparison by CohomologyOfGroupSchemesAndCurrentAlgebras §3.3 (to be cited, C01).

Source independence: changed passages only: 4 passages (the statement, route and Checks of §2.14, and the added consumer line) compared with 2 sources (kim2005 on the `ℚ_p`-unipotent completion, lines 32 and 755; stacks Lemmas 59.64.4 and 59.65.1), none shared. The largest share is kim2005, with 136 of 518 linked locators. The arrangement was not compared, because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 build the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). §2.14 feeds EllAdicHomotopyTypesAndWeights' comparison with 1-minimal models. Rests on the README's purpose, its references and the consumer's §8.4.

## Not verifiable

- §2.14 cites no source, so there was no locator to check against a text (C02).
- Whether the current heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict with this pull request's own lines in this README: only the head of #3027 that was available here was trial-merged, and it may be older than that pull request's current head.

## Source issues

- none

## For the human reviewers

- none
