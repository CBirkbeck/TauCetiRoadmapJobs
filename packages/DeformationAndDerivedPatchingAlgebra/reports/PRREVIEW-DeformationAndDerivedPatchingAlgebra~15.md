# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at beb795b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `9c39f15`. The change adds §4.8 (reducedness, normality, Cohen–Macaulayness and regularity of generic fibres of completed tensor products of `O`-flat coefficient rings) and §4.9 (minimal primes under finite coefficient extension and geometrically integral components). It also adds one downstream-consumer sentence and two reference lines. It is accepted with no finding. Both sections state what Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (Appendix A) and Hu–Paškūnas (Appendix A) prove, at the pages given, all six Checks compute correctly, and CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 uses the two sections within their hypotheses. There are five small corrections and one format note, none blocking. Two concern §4.9: a step of its route that its *Needs:* line does not name, and a clash with Mathlib's `GeometricallyIntegral`. Two concern the pull request's description and its unstated order against another open pull request, and one, with the format note, concerns untouched text. Nothing is left for the human reviewers.

## C01 — §4.9's route for (2) uses a power-series subring over which `A` is finite, and the *Needs:* line names nothing that provides it

The route sentence at line 984 says that the bound in (2) is "the generic degree of `A` over a power series subring `O[[x_1,…,x_d]]` over which it is finite". The *Needs:* line (line 994) lists §§1.12, 1.14, 4.6 and native going down, lying over and minimal primes. Neither pinned library has the mixed-characteristic Cohen structure theorem in this form: Tau Ceti's `TauCeti.exists_surjective_mvPowerSeries_spanFinrank` is the coefficient-field presentation. An implementer following the route therefore has no listed input for its central step.

The roadmap can already supply it. Send `x_i` to lifts of a system of parameters of `A/πA` (Tau Ceti `TauCeti.exists_isSystemOfParameters`). Then §4.1 makes `A` finite over `O[[x_1,…,x_d]]`, because `A/(π,x_1,…,x_d)` has finite length. The map is injective because both sides have dimension `d+1` and the source is a domain. Adding "§4.1 applied to a system of parameters of `A/πA`" to the *Needs:* line would close this. The minimality half of (1) also uses incomparability for the finite extension, which is Mathlib's `Ideal.IsIntegral.under_lt_under`.

## C02 — "Geometrically integral" in §4.9 is weaker than Mathlib's `AlgebraicGeometry.GeometricallyIntegral`, and with Mathlib's notion part (3) is false

Line 984 defines `A` to be geometrically integral when `A⊗_O O′` is a domain for every finite `E′/E`. This is Hu–Paškūnas's notion (p. 48) and the one §4.6 uses. Mathlib's `AlgebraicGeometry.GeometricallyIntegral` (`Mathlib/AlgebraicGeometry/Geometrically/Integral.lean`) applied to `Spec A → Spec O` also requires the special fibre to be geometrically integral. The two notions differ on `A=O[[x,y]]/(xy−π)`. Every `A⊗_O O′=O′[[x,y]]/(xy−π)` is a normal local domain: it is a hypersurface, it is regular in codimension one (at `(π′,x)` the element `x` lies in `(π′)`), and it is regular on the generic fibre because `∂_y(xy−π)=x` is a unit there. Its special fibre `k′[[x,y]]/(xy)` is reducible after every extension, though, so for Mathlib's notion no `E′` in (3) exists. One clause after the definition would prevent an implementer from using the library predicate, for example "this is not Mathlib's `AlgebraicGeometry.GeometricallyIntegral`, which also constrains the special fibre".

## C03 — The description does not mention the two sections this pull request adds to DeformationAndDerivedPatchingAlgebra, and one of its sentences is contradicted at this head

The table "New units" has no row for this roadmap. The file count reads "README files (19) and three Lean files", but the head changes 24 README files and 3 Lean files. The note listing statements that rest on a cited source omits §§4.8–4.9, which both say "it is not derived in this section". The sentence "CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps eight other declarations, which stand in passages this pull request does not change" is also contradicted. At this head that README declares no gap: its `gap:completed-tensor-reduced-equidimensional` and `gap:geometric-component-splitting` are now citations of §§4.8 and 4.9.

The following text would be right. Add the row "DeformationAndDerivedPatchingAlgebra | §4.8, §4.9 | CompletedCohomologyAndLocalGlobalCompatibilityPartII (two gaps)". Write "README files (24)". Add to the note "§4.8 (Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin, Proposition A.1 and Corollary A.2) and §4.9 (Hu–Paškūnas, Lemmas A.2–A.5)". Replace the sentence on the eight declarations with one saying that the pull request closes them.

## C04 — This pull request and #5289 both change this README and conflict, and no order between them is stated

#5289 adds §1.17, a downstream-consumer paragraph directly below the line that this pull request extends (line 1901 here), and a reference line after the Christensen–Iyengar entry, where this pull request also appends two lines. The two heads therefore do not merge cleanly in `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md`. The description's merge-order paragraph names #5289 only for ModpRepresentationsOfGL2OverLocalFields. A line under "Shared folders" would settle it, for example "`DeformationAndDerivedPatchingAlgebra`: this pull request → #5289; the second keeps both consumer sentences and all three reference lines". The ids do not collide (§1.17 against §§4.8–4.9).

## C05 — Untouched text: §3.2 (line 522) and the supplier contracts (line 1968) cite `IsRegularLocalRing.globalDimension_le`, which neither pinned library declares

PurityOfBranchLocus records this item (its README, line 442) as realised by `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`. Naming that declaration would fix both lines. The text is the same on `main`, so this belongs in a separate pull request.

## N01 — Untouched text: §2.5's source line (line 420) cites SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They are listed in the §0.17 entry of the supplier contracts (line 1967, "Sections 4.3–4.5 supply H1–H4, hull existence and prorepresentability"), which stands below §2.5. Replacing "above" with "below" would make the line accurate.

## Previous findings

- The previous review of this folder read another pull request's change (§1.17, from #5289), which this head does not contain, and it had no finding. Its C01–C04 concern §1.17 and #5289's description and do not apply here. Its two remarks on untouched text still stand and are repeated as C05 and N01. N01 is corrected: the supplier contracts do name SchemeAndStackFoundations §§4.3–4.5 (line 1967); only the direction word is wrong.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.8 setting and statement vs CEGGPS Prop. A.1, Cor. A.2 | category `C` of CEGGPS16 lines 3304–3315, 3322–3324 | CEGGPS: complete local Noetherian, `O`-flat, residue `k`, `E/ℚ_p` finite; P ∈ {reduced, regular, CM, normal}; localisations at `px`, `py`, `pxy` | README line 970: same category, same four properties, same localisations | match |
| §4.8, P = reduced, `x=y=1` | `A=B=O[[x]]/(x²−p)`, `p` not a square in `E` | free of rank 4 over `O`; generic fibre `E(√p)⊗_E E(√p)≅E(√p)²`, reduced | ring embeds in generic fibre, hence reduced | holds |
| §4.8, P = regular | `A=O[[X]]`, `B=O[[Y]]` | `A[1/p]`, `B[1/p]` regular | `O[[X,Y]][1/p]` regular | holds |
| §4.8, degenerate `x` | `x` nilpotent in `A` | `A[1/px]=0` has every P | `(A⊗̂B)[1/pxy]=0` | holds vacuously |
| §4.8 "in particular reduced" | `A`, `B` reduced and `O`-flat | `A[1/p]`, `B[1/p]` reduced, so `(A⊗̂B)[1/p]` reduced | `A⊗̂B` `O`-flat, so it injects into `(A⊗̂B)[1/p]`: reduced | holds |
| §4.8, CEGGPS proof of A.1/A.5 at README generality | fibre over `q⊆𝔭`, `p∉𝔭` | `A/q` is an `O`-flat domain with residue `k`, so it lies in `C` | fibre is a localisation of `K(A/q)⊗(A/q⊗̂B)[1/y]`, regular by Lemma A.4 | step valid |
| §4.8 Check 2 | `(x−y)(x+y)` in `O[[x,y]]/(x²−p,y²−p)` | `x²−y²=p−p=0` | `x±y` nonzero in basis `1,x,y,xy` | true |
| §4.8 Check 3 (flatness) | `A=k[[x]]`, `B=O[[y]]/(y²−π)` | `A⊗̂B=k[[x,y]]/(y²−π)=k[[x,y]]/(y²)` | `y≠0`, `y²=0` | true |
| §4.9 (1) vs HP Lemma A.2 | HuPaskunas18 lines 2699–2710 | HP: minimal primes of `A′` lie over minimal primes of `A`; `A` equidimensional iff `A′` is | README line 984 (1): same | match |
| §4.9 (1) | `A=O[[u,v]]/(uv)`, any `E′` | minimal primes `(u),(v)` of `A′`, quotients of dimension 2 | `dim A′=dim A=2`: equidimensional both sides | holds |
| §4.9 (2) bound vs HP Lemma A.3 | `A=O[[x]]/(x²−π)`, finite over `O` (`d=0`), generic degree 2 | `#Min(A⊗O′)≤dim_{K(B′)}K(B′)⊗A′=[K(A):K(B)]=2` | over `E(a)`, `a²=π`: exactly 2 | holds; generic degree ≤ HP's generator count |
| §4.9 (2) domain clause vs HP Lemma A.4 | `A` domain, `A′` with one minimal prime | `A′⊂K(A)⊗_E E′`, a product of fields since `E′/E` separable | reduced with one minimal prime, hence a domain | holds |
| §4.9 (3) vs HP Lemma A.5 | `A=O[[x]]/(x²−π)`, `E′=E(a)` | 2 minimal primes = maximum; quotients `O′` | `O′⊗O″=O″` domain for every `E″`: geometrically integral | holds |
| §4.9 (3), "every finite extension of such `E′`" | `E″⊇E′`, `E′` maximising | by (1) each minimal prime of `A′` has one over it in `A″`: `#Min` does not decrease | bounded by (2): `E″` also maximises | true; not in HP's statement |
| §4.9 definition vs Mathlib `GeometricallyIntegral` | `A=O[[x,y]]/(xy−π)` | `O′[[x,y]]/(xy−π)`: hypersurface, regular in codimension one, normal, so a domain: HP-integral | special fibre `k′[[x,y]]/(xy)` reducible: not Mathlib-integral; (3) fails for Mathlib's notion | C02 |
| §4.9 Check 1 | `x²−π=(x−a)(x+a)` in `O′[[x]]` | `x+a↦2a≠0` modulo `(x−a)`: distinct primes | quotients `O′[[x]]/(x∓a)=O′` | true |
| §4.9 Check 2 | `O[[u,v]]/(uv)` | `π∤uv` in a UFD: `O`-flat; minimal primes `(u)`, `(v)` | quotients `O[[v]]`, `O[[u]]`, dimension 2 | true |
| §4.9 Check 3 | `A=k[[x]]`, `E′`, ramified `E″/E′` | `A⊗O′=(O′/πO′)[[x]]`, reduction `k′[[x]]` | `k′[[x]]⊗_{O′}O″=(O″/π′O″)[[x]]`, nilpotent `π″` when `e(E″/E′)>1` | true |
| Line 1901, consumer use | consumer §2.1, `R∞≅R□⊗̂_O A` | `R□`, `A` reduced, `O`-flat, residue `k` (consumer line 97) | §4.8 gives `R∞` reduced; §4.9(3) applied to `A` gives the splitting `E′` | within hypotheses |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.8 | SchemeAndStackFoundations §0.17 | yes, main README line 1552 | yes: `Module.SatisfiesSerreS`, `Ring.SatisfiesSerreR`, Cohen–Macaulay rings, reduced iff (R₀)+(S₁), Serre's normality criterion | already in this roadmap's contracts (line 1967) |
| §4.8 | §1.12 (this roadmap) | yes, line 229 | yes: the joint-maximal-ideal completion `A⊗̂_O B` | — |
| §4.9 | §§1.12, 1.14, 4.6 (this roadmap) | yes, lines 229, 272, 938 | yes: finite factor needs no completion; finite algebras over a complete local base; the geometric-integrality notion | the finite power-series subring is not listed (C01) |
| Downstream consumers, line 1901 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 | yes, its README lines 93–108 at this head | yes: cites §§4.8–4.9 for reducedness and the splitting extension | also in its supplier contracts, lines 554–560; its two former gaps are closed |

- Downstream use: consumer §2.1, 3 clauses: `R∞=R□⊗̂_O A` → LocalGaloisDeformationRings §F.0.1 and BIP Lemma 6.3; reducedness and `O`-flatness of `R∞` → §4.8; finite enlargement making each `A/𝔭` geometrically integral → §4.9(3).
- Source locators checked against the text: 4 (CEGGPS Proposition A.1 p. 82, Corollary A.2 p. 83, proofs to p. 84; Hu–Paškūnas Lemmas A.2–A.5 pp. 49–50, definition p. 48; BIP proof of Lemma 6.3, which applies Hu–Paškūnas Lemma A.5 and CEGGPS Corollary A.2 to the auxiliary factor `A`). Of the 15 seeded targets none lies in the changed text or depends on §§4.8–4.9. The README flags no locator as unverified.
- Library at the pins: Mathlib `AlgebraicGeometry.GeometricallyIntegral` (`Mathlib/AlgebraicGeometry/Geometrically/Integral.lean`), `IsGeometricallyReduced` (`Mathlib/RingTheory/Nilpotent/GeometricallyReduced.lean`), `Ideal.IsIntegral.under_lt_under`, `Ideal.exists_ideal_over_prime_of_isIntegral` (`Mathlib/RingTheory/Ideal/GoingUp.lean`), `Algebra.HasGoingDown.of_flat` (`Mathlib/RingTheory/Ideal/GoingDown.lean`); Tau Ceti `TauCeti.exists_isSystemOfParameters` (`TauCeti/RingTheory/LocalRing/SystemOfParameters.lean`), `TauCeti.exists_surjective_mvPowerSeries_spanFinrank`, `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`. Neither library states §4.8 or §4.9.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §0.17 (main); CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 and its contracts (this head; 0 gap tokens, 13 distinct on `main`). Only that roadmap cites this roadmap's §4.8 or §4.9. A match in UniformWildKernelBounds (main, line 4080) names ReducibilityIdealsAndUltrafilterPatching's own §§4.8–4.9, not this roadmap's.
- Supplier addition: §§4.8–4.9 are the next free ids after §4.7, at the end of Layer 4 before its Examples. The merge-base README names neither id. Each has a *Needs:* line and no record line, and they cite only the sources of the two added reference lines, which match the consumer's locators. The one old line changed (1901) grows by one consumer sentence. Of the 9 layers of the merge base, none is removed or retitled.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged by the pull request. Elaboration exit 0, with 18 `sorry` warnings and nothing else. §§4.8–4.9 are supporting results, not headlines, so they need no signature.
- Pull request text: the description does not mention this folder (C03). Every file the pull request changes lies in one of its 24 roadmap folders.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII and HilbertModularVarietiesAndShimuraCurvesPartII (main), IntegralClosureOfIdealsAndReductionsPartII (#4686) and DeformationAndDerivedPatchingAlgebraPartII (#5319), and for the change's objects LocalGaloisDeformationRings §§F.0.1, F.0.3, 8.17 and CompletedCohomologyAndLocalGlobalCompatibility §5.10. None states reducedness of completed tensor products or the splitting coefficient extension, so §§4.8–4.9 are owned here. The dimension and component-pair statements stay with this roadmap's §4.6 and LocalGaloisDeformationRings §F.0.1.

Source independence: 7 passages compared, changed passages only (§4.8's statement, its remark on localisation and Check 2; §4.9's definition, statements (1)–(3), route sentence and Check 1), with 3 sources (CEGGPS16, HuPaskunas18, BIP). The longest shared run is 7 words, a mathematical statement (CEGGPS16 line 3316). §4.8's Check 2 generalises the single standard example of HuPaskunas18 line 2693. Of the change's 3 locators, CEGGPS16, HuPaskunas18 and BIP have 1 each. Arrangement not compared: no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) identify the irreducible components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016). The roadmap is the algebra of Taylor–Wiles–Kisin patching (Khare–Wintenberger 2009; Calegari–Geraghty 2018). Rests on the README's summary and References and on BIP's proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- **Misprint** in HuPaskunas18 at Appendix A, opening paragraph, p. 48: the source defines the category `C(O)` as local Noetherian `O`-torsion-free algebras with residue field `k`, omitting completeness; it should say complete local Noetherian, as the proof of Lemma A.3 applies Cohen's structure theorem for complete local rings; affects nothing.

## For the human reviewers

- none
