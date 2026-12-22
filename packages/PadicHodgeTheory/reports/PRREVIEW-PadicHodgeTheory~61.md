# Review of PadicHodgeTheory (pull request #7831 at 29d17d8)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `3f88161`. The change adds a single *Needs:* line to §4.4. I checked its 18 citations against the five roadmaps on `main` that they name. Each cited section exists and states what §4.4 uses, and the line creates no cycle. The record's `editorial` kind is right, because every input §4.4 used to reach directly is still reached. Accepted with no findings. There are three small corrections, none blocking: one on the new line (it reaches the p-adic Lie algebra used by the zero-Sen route only indirectly) and two on untouched text. Nothing is left for a human to decide.

## C01 — The new *Needs:* line does not name the owner of the p-adic Lie algebra that the zero-Sen route of §4.4 uses

The paragraph "Zero Sen operator and inertia" of §4.4 (line 842) argues through the Lie algebra of the inertia image, a compact subgroup of `GL(V)`, and through the fact that a compact p-adic Lie group has zero Lie algebra exactly when it is finite. The new line (line 867) cites no section that provides either. The content tools reach the input only along FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 → ArithmeticGaloisRepresentations §7.6 → ArithmeticGaloisRepresentations §5.8 ("Compact subgroup charts"). That path exists only because §R07.P7.3 uses a root of a character. NoncommutativeAndEquivariantIwasawa §0.13a is not reached: none of the 2245 units in §4.4's closure is one of its Layer 0 sections. Item 1 of §0.13a gives this Lie algebra as the `ℚ_p`-span of logarithms in `gl_n(ℚ_p)`, which is the form Sen's theorem uses.

If §R07.P7.3's needs change, §4.4 loses this input without warning. A reader of the line cannot tell where the Lie algebra comes from. The smallest repair is to add `NoncommutativeAndEquivariantIwasawa §0.13a (the Lie algebra of a closed subgroup of GL_n(ℤ_p))` to the line, or `ArithmeticGaloisRepresentations §5.8`. Both roadmaps are on `main`, and neither section needs anything from this roadmap.

## C02 — Untouched text: §4.4, the paragraph "Zero Sen operator and inertia" (line 842), uses Sen's theorem as a route input, but no section on `main` states it, and a consumer cites §4.4 for it

The paragraph tells the implementer to "use Sen's theorem", that the Lie algebra of the inertia image is the smallest `ℚ_p`-subspace whose `C`-span contains the Sen operator. It does not state that theorem as a target. No README on `main` states it either. Yet ModularityAndLanglandsExtensionsPartII, in its supplier list under "From TauCetiRoadmap.PadicHodgeTheory", cites "§4.4 (Sen's theorem: the Lie algebra of the inertia image is the smallest subspace …)". A separate pull request could state Sen's theorem as part of §4.4's zero-Sen target, where that consumer already looks for it.

The open revision #4629 instead states it in a new §4.7, which needs §4.4. If that lands as written, §4.4's route would use a later section. Whichever of the two settles the owner should keep Sen's theorem at or before §4.4.

## C03 — Untouched text: §§4.2–4.3 have no *Needs:* line, so §4.1 lies outside the closure of §4.4

The content tools give §4.2 and §4.3 the supplier edges of Layer 4's Dependencies paragraph and no edge to §4.1. Yet the localization `ι_n` of §4.2 is defined on §4.1's rings (with §4.1's `e_norm,K` in the radius bound), and §4.3 presents `D_rig(V)` over §4.1's `B_(rig,K)^†`. Through the new line, §4.4 now reaches Layer 4 only via §§4.2–4.3, so a goal scheduled from §4.4 (for instance §4.6) can be released before §4.1. A separate pull request could give §4.2 and §4.3 *Needs:* lines that cite §4.1. Alternatively, this one could add §4.1 to the new line of §4.4.

## Verified sound

| statement | instances tried | values computed (this side / other side) | result | change |
|---|---|---|---|---|
| New *Needs:* line of §4.4 against its own text | The 18 edges the content tools read from the line | Before the change: 14 edges, held because the Dependencies paragraph names layer sections twice. After: 18 edges, no hold | Every citation resolves | none |
| FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.17 against §4.4's "inclusion-preserving bijection" at length ≤ p−2 | p=5, V=ℚ₅(−1), T_n=5ⁿℤ₅(−1) | §4.4 gives D_cris(T_n)=5ⁿW·te₋₁, increasing. §R07.3.17 on ℚ₅(1) gives 5⁻ⁿW ↔ 5ⁿℤ₅(1); its dual is 5⁻ⁿW ↔ 5⁻ⁿℤ₅(−1), increasing | Agree after the sign change | none |
| §R07.3.13, strong divisibility | D=(K₀, Φ=5σ, Fil¹=D, Fil²=0), M=5ⁿW; control Φ=σ, Fil¹=D | 5⁻¹Φ(M∩Fil¹)=M. Control: 5⁻¹σ(M)=5⁻¹M≠M | Matches covariant D_cris(ℚ₅(−1)): φ=p, jump 1 | none |
| PhiGammaModulesAndIwasawaCohomology §6.4a, filtered reduction | V=ℚ_p(−1), n=πe₋₁ | φ(n)=qn puts n in Fil¹N, so Fil¹(N/πN)=N/πN. D_cris(ℚ_p(−1)) has jump +1 (PadicLocalLanglandsForGL2Qp §0.2 gives χ jump −1) | Agree | none |
| §4.4 Check that q^h is not a unit in B_F⁺ (q of §6.0) | π=ζ_p−1 | q=Φ_p(1+π) vanishes at 1+π=ζ_p; q≡p mod π | True | none |
| §R07.4.26's contract against §4.4 at small p | p=2, p=3 | §R07.4.26 requires p>2. §4.4 claims no p=2 Wach comparison. At p=2 the Fontaine–Laffaille range [0,p−2] is {0} (§R07.3.17 Check) | Consistent | none |
| Zero-Sen theorem of §4.4 against §R07.P7.3 | Unramified χ with Frobenius ↦ 1+p; the logχ self-extension | χ: Θ=0, χ(I)=1, total image infinite. Extension: Θ=[[0,1],[0,0]]; inertia image has unipotent entries filling pℤ_p (p odd), infinite | Consistent | none |
| Lie-algebra input of the zero-Sen route | G=μ_(p−1)⊂ℤ_p^×; G=1+pℤ_p | log-span 0, G finite; log-span ℚ_p, G infinite. Reached only via §R07.P7.3 → ArithmeticGaloisRepresentations §§7.6, 5.8 | True; reached only indirectly | C01 |
| `editorial` kind of `PadicHodgeTheory.4.4` | Edges the change drops | LocalGaloisDeformationRings §0.4 and PhiGammaModulesAndIwasawaCohomology §§1.0, 1.3, 1.6, 3.9 are still reached via §4.2. ReductiveGroups Layer 1 is used only by §4.6, which lists it | Editorial is correct | none |
| §4.6, the consumer of §4.4 | V=ℚ_p(1); V=ℚ_p⊕ℚ_p(1) | Θ=1 and μ(t)=t give weight +1, matching HT(χ_p)=+1 of §R07.P7.1. diag(1,t) lies in G; diag(t,1) does not | Consistent | none |
| Headline `potentiallyMultiplicativeTwistReduction` (unchanged) | K=ℚ₂, q=2, η of ℚ₂(i)/ℚ₂ | η is ramified (disc −4), so reduction is additive; over ℚ₂(i), η=1 gives split multiplicative | Matches the README | none |
| Closure of §4.4 against §4.1 | The content tools' graph | 2245 units reachable, §4.1 not among them. §4.2's `ι_n` is stated on §4.1's rings | Gap in untouched §§4.2–4.3 | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3 | yes (main) | yes | Rational D_HT, labelled Sen operators, HT ⇔ Θ semisimple with integral eigenvalues, character criterion |
| 4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.13–R07.3.17 | yes (main) | yes | Strongly divisible lattices, U_S, rational admissibility at length < p, lattice bijection on [0,p−2] (contravariant) |
| 4.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.26 | yes (main) | yes | `wachBreuilKisinComparison`, p>2, d≥0; part (ii) is the d=0 Wach / Kisin–Ren comparison |
| 4.4 | PadicLocalLanglandsForGL2Qp §0.2 | yes (main) | yes | D_dif^±, Sen operator, de Rham ⇔ full horizontal basis, D_cris/D_st Robba identities |
| 4.4 | PhiGammaModulesAndIwasawaCohomology §§6.0–6.1 and 6.4a | yes (main) | yes | Wach N(T)=N(V)∩D(T), unramified and coefficient change, D_cris ≅ N(V)/πN(V) with Fil^i={φx∈q^iN} |

- Downstream use: §4.6 (Hodge–Tate cocharacter of the image), 6 clauses: p-adic field `K` → Conventions, §0.1; Hodge–Tate `ρ` → §3.3, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.1; Zariski closure `G` → ReductiveGroups Layer 1; Sen operator Θ, semisimple with integral eigenvalues → §4.4 via PadicLocalLanglandsForGL2Qp §0.2 and §R07.P7.2; tensor and dual formulas → §4.4, §R07.P7.2; points as tensor automorphisms → ReductiveGroups Layer 1 (`TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`, present at the pin).
- Downstream use: `potentiallyMultiplicativeTwistReduction` (§9.3), unchanged here. It elaborates at the pins; `TauCeti.inertiaSubgroup` is in `TauCeti/NumberTheory/LocalField/Unramified/Inertia/Basic.lean`.
- Supplier citations resolved: 13 sections in 5 roadmaps on `main`, plus the 5 internal ids §§0.1, 0.4, 3.3, 4.2 and 4.3. The content tools read all 18 edges, with no hold.
- Automatic checks: all passed at this head. Dependency check, re-run: `depcheck: 79 roadmaps, 305 edges, 0 problem(s)`. Section check, re-run: `sections: 0 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD block)`. Elaboration: `lake env lean` on `Suggested.lean` exits 0, with `declaration uses 'sorry'` (line 70) as the only warning; the change touches no Lean.
- Record against the merge base: no layer, heading, item or Lean declaration is removed, retitled or added; the folder gains 2 lines. `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Seeded sample: none of its 15 targets falls in the changed or affected passages, so none was re-verified. The README flags no locator as unverified. The changed line carries no source locator.
- Overlap check: I read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons, AInfCohomology (#4629), PadicDifferentialEquationsAndRigidCohomology (#4629) and BreuilKisinModules (#5447). Owners of the objects the line cites: rational Sen theory → PadicLocalLanglandsForGL2Qp §0.2 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P7.1–R07.P7.3; Wach modules → PhiGammaModulesAndIwasawaCohomology §6.0; Fontaine–Laffaille lattices → FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.13–R07.3.17 (BreuilKisinModules cites them too); the Wach–Breuil–Kisin comparison → §R07.4.26. Nothing else is shared. #6712 and #3027 conflict with this head in this README: #6712 re-points §4.4's filtered-reduction citation from PhiGammaModulesAndIwasawaCohomology §6.4a to §6.0, and both sections exist. The description's merge-order paragraph says whichever merges second rebases.
- Filed text: none found.

Source independence: changed passages only. 1 passage compared (the new *Needs:* line), which holds roadmap citations and no source wording; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 4 compares the Robba, Sen and differential realizations used in Berger's proof of p-adic monodromy (Berger 2002, B02), and its Wach-lattice part is Berger's *Limites de représentations cristallines* (B04, 2004), linked to Fontaine–Laffaille (1982). This rests on the README's statement of purpose and its sources.

Scope: mainstream mathematics — Fontaine, *Arithmétique des représentations galoisiennes p-adiques*, Astérisque 295 (2004) (venue read on the Numdam cover); Fontaine–Laffaille, Ann. Sci. ÉNS 15 (1982), per the Numdam item the README links; Bhatt–Morrow–Scholze (arXiv 1602.03148v3 read). The change adds no target.

## Not verifiable

- Published venue of BMS1 (Publ. Math. IHÉS): only the arXiv v3 text was read; no other venue claim depends on it.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
