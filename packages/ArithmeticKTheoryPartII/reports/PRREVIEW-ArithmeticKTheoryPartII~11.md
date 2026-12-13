# Review of ArithmeticKTheoryPartII (pull request #5277 at 3d2f4bb)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 130 lines changed since `a873d03`: the ten supplier gaps inherited from `main` are replaced by ten sections of this roadmap (§§0.6, 0.7, 4.6, 4.7, 5.5, 7.8–7.10, 8.7, 8.8), and the mathematics of all ten was recomputed and holds. One finding blocks: the theorem of the new §8.7 is also stated as AlgebraicTopology §5.9 by the open pull request #5314, with weaker hypotheses and in a different layer, so it has two owners. There are three small corrections and two format notes, none blocking. Nothing is left for a human to decide.

## R01 (P2) — The Bockstein–Künneth theorem of §8.7 is also stated, in AlgebraicTopology, by the open pull request #5314

Whichever of the two pull requests merges second leaves the statement with two owners that disagree on its hypotheses and on where it belongs, and an implementer of §8.2 cannot tell which one to prove.

§8.7 (README lines 955–957) proves that `β_d(x×y)` maps under the Künneth Tor map to a generator of `Tor₁(⟨u⟩,⟨v⟩)≅ℤ/p^d`, for spaces "with finitely generated integral homology", and says "This section belongs at the end of AlgebraicTopology Layer 6". Pull request #5314 (head `6874ec7`) adds to `TauCetiRoadmap/AlgebraicTopology/README.md`, at its line 1833, "### 5.9 Bocksteins of cross products and the Künneth Tor term": the same statement with the same `u, v, d, x, y`, in Layer 5 after the Künneth sequence of its §5.1, with the sentence "No finiteness of the homology of X or Y is assumed" and a chain-level route; its consumer list (line 5071) reads "ArithmeticKTheoryPartII (§8.2) consumes §5.9's Künneth Tor term". The chain computation confirms that finiteness is not needed: with `∂A=p^r a`, `∂B=p^s b`, the class `β_d(x×y)` is that of `∂(A⊗B)/p^d = p^(r−d)a⊗B ± A⊗p^(s−d)b`, the standard Tor generator, for any spaces.

The smallest change is to give the statement one owner. Either §8.7 is withdrawn, §8.2 and the AlgebraicTopology paragraph of the supplier contracts cite AlgebraicTopology §5.9, and the description names #5314 as the pull request this one then depends on; or §8.7 stays and #5314 drops its §5.9 and that consumer line. If §8.7 stays, drop "with finitely generated integral homology" and name the layer the statement belongs to consistently with the Künneth sequence it extends.

## C01 — Seven of the ten new sections are general statements whose suppliers are on `main`

The scope paragraph (line 985) says the ten sections "are owned here", and each says in its own text that it "belongs at the end of" a layer of another roadmap. For §§0.6, 4.6 and 5.5, which are about `K_q/ℚ`, the ppav atlas of this construction and the CM lines of §5.1, that is a reasonable home. But §0.7 (relative group homology and the homological Hochschild–Serre sequence for profinite groups), §7.8 (completed relative homology), §7.9 (lisse `ℤ_p`-sheaves with finitely generated stalks), §7.10 (Quillen's surjectivity onto `K_(4k−1)(𝔽_ℓ;ℤ_p)`), §4.7, §8.7 and §8.8 (low Postnikov splitting, low homology of `K(A,n)`) are not special to symplectic K-theory, and a roadmap earlier in the merge order that wants one of them would have to cite this one. Their suppliers (ArithmeticGaloisDuality, InverseGaloisAndArithmeticFundamentalGroups, KTheoryFiniteLocalFields, EtaleHomotopyTypes, AlgebraicTopology, StableHomotopyKTheory) are all on `main`, and this pull request already adds 35 units to other suppliers in exactly that way. The author may prefer to move these seven to the ends of the layers they name and cite them; nothing stated becomes false if they stay.

## C02 — §7.10 states a theorem with neither a source nor a route

§7.10 (line 832) asks for surjectivity of `π^s_(4k−1)(S;ℤ_p)→K_(4k−1)(𝔽_ℓ;ℤ_p)` and its `*Needs:*` line lists KTheoryFiniteLocalFields §§1.1–1.2 and GeneralAlgebraicKTheory §13.8c, which give the order of the target and Bott classes but not the surjectivity; the section itself says it "is stronger than the order formula". FGV §7.7 (printed p. 47; FGV line 2161) takes it from Quillen's letter to Milnor on the image of `π_iO→π_i^s→K_iℤ` (1976). Adding that locator, or one sentence of route (the image of J in degree 4k−1 has `p`-part of order `p^(1+v_p(k))` when `(p−1)|2k`, which is the `p`-part of `ℓ^(2k)−1` for such ℓ, and Quillen shows it injects), would give an implementer a starting point. The same holds, less acutely, for §§7.9 and 8.8, which also carry no locator.

## C03 — The description says no supplier states the ten declarations

The description says of this roadmap's ten: "None of the nine roadmaps they were declared on states them". At `main` that is true, but #5314 states one of them as AlgebraicTopology §5.9 (R01). The paragraph would say so, and say which of the two pull requests carries the statement.

## N01 — Extraction-line locators remain

Lines 103 and 105 of §0.4 still end "FGV line 667" and "FGV lines 667–704", and the form recurs throughout the untouched locators; "Proposition 2.15 and Remark 2.16, author copy pp. 15–16" beside them already gives the place. Would drop them.

## N02 — SmoothRepresentationsOfLocalGroups §SR.5.4 is added by two open pull requests

This pull request and #4856 each add a unit numbered §SR.5.4 to SmoothRepresentationsOfLocalGroups: the second to merge renumbers its addition and its citations. This roadmap does not cite that section.

## Questions for the author

- §0.6's route puts "the two groups" equal to `H²(U,M)` and `H²(G,M)` for `G=Gal(ℚ(p)/ℚ)`. Which cited section identifies `H²_et(ℤ[1/p],M)` with the continuous cohomology of the fundamental group for finite `p`-primary `M`? ArithmeticKTheory §6.11 and ArithmeticGaloisDuality §R02.4.4 were read only at the paragraphs cited, and neither paragraph states it; the rest of those two roadmaps was not searched in full.

## Previous findings

- The previous review, of `a873d03`, had no findings (no R-numbered point). Its small correction and format notes:
- C01 (ten inherited gaps) — repaired: no "must provide" paragraph and no gap token remains; the ten statements are §§0.6, 0.7, 4.6, 4.7, 5.5, 7.8–7.10, 8.7, 8.8. The repair introduced R01 (§8.7) and the remarks C01 and C02.
- N01 (extraction-line locators) — not repaired: lines 103 and 105 keep "FGV line 667" and "FGV lines 667–704". Raised again as N01.
- N02 (§SR.5.4 added twice) — unchanged; written again as N02.

## Verified sound

| Statement | Instances | This roadmap's side | Source, supplier or computed side | Result |
|---|---|---|---|---|
| §0.6 full-cover H² descent (new; sampled) | `G⊃U` of index 2, `M=ℤ/3`; q=3, t=0 and t=1 | Coind ≅ ⊕_(G/U) M permuted simply transitively; trace = sum = coinvariant quotient. q=3: both sides 0 | t=0: over ℤ[1/3] χ=0, h⁰=h¹=1, h²=0; over O′₃ χ=−1, h⁰=1, h¹=2, h²=0. t=1: h⁰=0, h¹=1, χ=−1, h²=0 | holds; right exactness needs cd₃≤2, given by §R02.4.4 |
| §0.7 relative Hochschild–Serre edge (new) | `G=S₃, N=C₃, H=C₂, M=ℤ/3` sign | `HN=G`, `N∩H=1`; `H₁(N,1;M)=C₃⊗M=ℤ/3`, Q acts by (−1)(−1)=1, coinvariants ℤ/3 | `H₁(S₃,C₂;M)=H₁(S₃;M)=H₁(C₃;M)_(C₂)=ℤ/3` since `H₁(C₂;M)=M_(C₂)=0` | isomorphism; row b=0 is 0 |
| §4.6 embedding atlases (new; sampled) | g=0; general g | g=0: a point in a projective space. `χ(L^(3n))=6^g n^g` for `L=(1,λ)*𝒫`, `φ_L=2λ`; Segre gives products; restriction gives factors | FGV line 2773–2785: embedding with O(1) restricting to `3Δ*L`, quasi-projective, smooth surjection (line 2790) | supported |
| §4.7 / §4.4 coherent Moore realization (new; sampled 4.4) | p=3, g=1 | Moore smash `M(ℤ/p^n,2)` with reductions, limit over n | FGV lines 2811–2830: p>3 first, `H¹(BSp₂(ℤ);𝔽₃)≠0`, Moore spaces `M(ℤ/p^k,2)` with reduction maps | supported |
| §5.5 CM reciprocity, all σ (new, text of the former contract) | `ℚ(√−23)`, Φ={id}, σ=Frob_𝔭, 𝔭∣2 | `[X]=[𝔭⁻¹]`, `Art[X]=Frob_𝔭⁻¹` = inverse of the one factor | Check of §5.1 (unchanged): class of order 3, product and inverse differ | agrees with §5.1 |
| §7.8 completed H₁ and cocycles (new; serves sampled 7.1) | Γ=ℤ_p, H=1, M=ℤ_p; Γ=C₂, M sign | ℤ_p: cocycles = Hom_cts(ℤ_p,T)=T. C₂: `α(1,m)=0=−α(c,m)+α(c,m)`, free in `α(c,·)`, so T | `Hom(H₁,T)`: `H₁=ℤ_p` in both (C₂: `H₁(C₂;M)=0`, `M_(C₂)=0`, so `H₁(C₂,1;M)=M`) | bijection holds |
| §7.9 lisse sheaves, finitely generated stalks (new) | `μ_(p^n)` on Spec ℤ[1/p] | torsion stalk: admitted here, outside finite free | IG.0.3: fibre equivalence for finite free ℤ_p-modules; F.4.5: rational with global lattice | extension is genuine; citations state what is said |
| §7.10 sphere-unit surjectivity (new) | (p,k,ℓ)=(3,1,2), (3,1,19), (5,1,2), (5,2,2) | targets ℤ/3, ℤ/9, 0, ℤ/5 | `π₃^s⊗ℤ₃=ℤ/3`, `π₃^s⊗ℤ₅=0`, `π₇^s⊗ℤ₅=ℤ/5`; 19≡1 mod 9 does not generate | consistent; ℓ=19 excluded correctly |
| §8.7 Bockstein of a cross product (new; sampled; R01) | `∂A=p^r a`, `∂B=p^s b`, d=min(r,s) | `β_d(x×y)=[∂(A⊗B)/p^d]=[p^(r−d)a⊗B±A⊗p^(s−d)b]` | generator of `Tor₁(ℤ/p^r,ℤ/p^s)=ℤ/p^d`; other choices of x,y differ by cross products, killed by the Tor map | true, without finite generation |
| §8.8 low Postnikov and K(A,n) homology (new) | `A=ℤ/p^k`, n=1; `A=ℤ`, n=2 | model `Λ[x]⊗ℤ_p[y]`: `H_(2j−1)=ℤ_p/(j·p^k)`; j=p gives `ℤ/p^(k+1)` in degree 2p−1 | `H_(2j−1)(Bℤ/p^k;ℤ_p)=ℤ/p^k`. n=2: `x^j↦j!γ_j`, unit iff j<p, so degree ≤2p−2 | bound and sharpness hold |
| §7.3 Needs (changed; sampled) | `G_q⊃N=Gal(H_q/K_q)`, `H=D_q` | `D_q≅Gal(K_q/ℚ)` maps onto Q, so `HN=G_q` | hypothesis of §0.7's relative form | covered |

The rows for untouched statements stand as in the previous review, of `a873d03`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.4 | ArithmeticKTheory §§6.11, 6.15–6.16 | yes | yes | §0.6 replaces the former gap |
| §0.4 | ClassFieldTheory Layer 11 | yes, "the global class formation and global Artin reciprocity" | yes; citation unchanged, as in the previous review | only the contract clause left the `*Needs:*` line |
| §0.4 | SchemeKTheoryOperations §§6.1, 6.9–6.11, 6.14 | yes, all five headings | yes; citation unchanged, as in the previous review | only the contract clause left the `*Needs:*` line |
| §0.5 | ClassFieldTheory Layers 11, 13 | yes | yes; citation unchanged, as in the previous review | only the contract clause left the `*Needs:*` line |
| §0.5 | ArithmeticGaloisDuality R02.2 | yes (layer) | the cohomological spectral sequence only; the relative homological form is now §0.7 | — |
| §0.6 | ArithmeticKTheory §6.11 | yes, "Local norms and cyclotomic Picard descent" | yes: descent for `E=F(μ_m^(⊗i))` at twist i+1, ℓ odd or F totally imaginary | field can be smaller than `K_q`, as §0.6 says |
| §0.6 | ArithmeticGaloisDuality §R02.4.4 | yes | yes: for ℓ a unit and r≥3, `H^r(G_S,M)≅⊕_(v real)Ĥ^r(G_v,M)`, zero for odd ℓ | — |
| §0.7 | CohomologyOfGroups §6.3 | yes, on `main` | yes: `E²_(p,q)=H_p(Q,H_q(N,M))⇒H_(p+q)(G,M)` for discrete G | new supplier, earlier in the merge order |
| §0.7 | ArithmeticGaloisDuality R02.1, R02.2 | yes (layers) | yes: compact coefficients and limits; cohomological Hochschild–Serre | — |
| §1.1 | SymplecticGeometry (the CotangentLagrangian roadmap of its folder) | yes | yes: the folder holds CotangentLagrangian | — |
| §1.1 | CotangentLagrangian §§2.0–2.1 | yes, "Elementary matrix polar package", "Compact intersections and group applications" | yes: polar decomposition over ℝ and ℂ and its group applications | the ids were written §§C2.0–C2.1 before; the headings carry 2.0 and 2.1 |
| §1.1 | StableHomotopyKTheory §§3.27, 4.16–4.18 | yes | yes; citation unchanged, as in the previous review | — |
| §1.1 | AbelianSchemesAndArithmeticModuli §A5.4 | yes, "Polarization types and the Pfaffian" | yes; citation unchanged, as in the previous review | — |
| §1.1 | HermitianKTheoryOfPoincareCategories §§0.5, 8.1, 8.3 | yes | yes; citation unchanged, as in the previous review | — |
| §1.1 | GeometryOfNumbersAndQuadraticArithmetic §§6.5–6.8a, 6.10a–6.11 | yes | yes; citation unchanged, as in the previous review | — |
| §1.1 | GeneralizedCohomology G5.4–G5.6 | yes (headings 5.4–5.6, tagged G5.4–G5.6) | yes; citation unchanged, as in the previous review | — |
| §1.1 | TopologicalKTheory T4–T5, T7 | yes | yes; citation unchanged, as in the previous review | — |
| §4.2 | PELModuli §§M1.5, M1.12, M2.3–M2.4, M2.8–M2.9, M3.9, M6.2–M6.3, M6.9 | yes, all ten headings | yes; citation unchanged, as in the previous review | the embedding atlases are now §4.6 |
| §4.2 | EtaleHomotopyTypes §§5.2, 5.3a | yes | yes; citation unchanged, as in the previous review | only the contract clause left the `*Needs:*` line |
| §4.4 | EtaleHomotopyTypes §§6.6–6.9 | yes | componentwise realization, zigzag and automorphism naturality; the coherent graded and Moore forms are now §4.7 | — |
| §4.4 | GeneralizedCohomology G2.8 | yes (heading 2.8, tagged G2.8) | yes; citation unchanged, as in the previous review | — |
| §4.4 | StableHomotopyKTheory §§7.1–7.17, 7.28 | yes | yes; citation unchanged, as in the previous review | — |
| §4.4 | BordismFormalGroups F6.3 | yes (heading 6.3, tagged F6.3) | yes; citation unchanged, as in the previous review | — |
| §4.4 | GeneralAlgebraicKTheoryPartII §§4.1–4.3 | yes | yes; citation unchanged, as in the previous review | — |
| §4.6 | PELModuli §§M2.4, M2.8, M6.3 | yes | yes: finite unramified Isom schemes, representability and smoothness, the stack `𝔄_g` | — |
| §4.7 | EtaleHomotopyTypes §§6.6–6.9 | yes | yes: `Et_p^gr`, the zigzag, mod-p comparison, automorphism naturality | — |
| §4.7 | GeneralizedCohomology G2.8 | yes | yes: the Γ-machine | — |
| §5.1 | ComplexMultiplicationAndExplicitReciprocity §§1.2, 2.1–2.2 | yes | for automorphisms fixing the reflex field; every σ is now §5.5 | — |
| §5.1 | ClassFieldTheory Layers 11, 13 | yes | yes; citation unchanged, as in the previous review | — |
| §5.3 | ArithmeticGaloisDuality R02.2 | yes (layer) | the cohomological spectral sequence only; relative homology is now §0.7 | — |
| §5.5 | ComplexMultiplicationAndExplicitReciprocity §§1.2, 2.1–2.2 | yes | yes, as for §5.1 in the previous reviews | §2.2 only for automorphisms fixing the reflex field |
| §5.5 | ClassFieldTheory Layers 11, 13 | yes | yes: arithmetic Artin reciprocity and the Hilbert class field | — |
| §7.1 | ArithmeticGaloisDuality R02.1, R02.2 | yes (layers) | compact coefficients and the cohomological spectral sequence; the relative and completed forms are now §§0.7, 7.8 | — |
| §7.1 | StableHomotopyKTheory §§7.1–7.17, 7.28 | yes | yes; citation unchanged, as in the previous review | — |
| §7.1 | BordismFormalGroups F6.3 | yes | yes; citation unchanged, as in the previous review | — |
| §7.1 | GeneralAlgebraicKTheoryPartII §§4.1–4.3 | yes | yes; citation unchanged, as in the previous review | — |
| §7.3 | ClassFieldTheory Layer 13 | yes | yes; citation unchanged, as in the previous review | — |
| §7.3 | IntegralIwasawaTheory §2.3 | yes, "The extensions represented by each arithmetic module" | yes; citation unchanged, as in the previous review | — |
| §7.3 | CyclotomicClassGroupsAndStickelberger §0.5 | yes, "The prime above p and the split-at-p quotient" | yes; citation unchanged, as in the previous review | — |
| §7.3 | ArithmeticGaloisDuality R02.2 | yes (layer) | the cohomological spectral sequence only; the relative edge map is now §0.7 | — |
| §7.4 | ArithmeticGaloisDuality R02.1 | yes (layer) | yes; citation unchanged, as in the previous review | — |
| §7.4 | EtaleCohomologyFoundations §§F.0.2, F.4.1–F.4.6 | yes | finite and rational coefficients; the finite-type integral equivalence is now §7.9 | — |
| §7.6 | ArithmeticKTheory §§3.1–3.5, 6.15–6.16 | yes, all seven headings | yes: finite generation and ranks (§§3.1–3.5), Bott degrees and the ordinary comparison (§§6.15–6.16); citation unchanged | the `*Needs:*` line of the restriction comparison |
| §7.6 | GeneralAlgebraicKTheory §§13.8b–13.8c | yes, "The Brauer-lift comparison", "Finite-field groups and degree-four vanishing" | yes: `K₂ᵢ₋₁(F_q)≃ℤ/(qⁱ−1)` through the Brauer lift; citation unchanged | — |
| §7.6 | ArithmeticGaloisDuality R02.1 | yes (layer "Compact coefficients, limits and continuous extensions", §R02.1.3 lattices, rational and torsion coefficients) | yes: the coefficient sequence ℤ_p→ℚ_p→ℚ_p/ℤ_p; citation unchanged | — |
| §7.6 | KTheoryFiniteLocalFields §§1.1–1.2 | yes | finite coefficients and Bott classes; the surjectivity is now §7.10 | — |
| §7.8 | ArithmeticGaloisDuality R02.1 | yes (layer) | yes: compact coefficients and limits | — |
| §7.9 | EtaleCohomologyFoundations §§F.0.2, F.4.1–F.4.6 | yes | yes: Galois category of finite étale covers; lisse coefficients and restriction | — |
| §7.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes, "Local systems" | yes: `ℤ_p-Loc(X)` ≃ representations on finite free ℤ_p-modules | new supplier, on `main` |
| §7.10 | KTheoryFiniteLocalFields §§1.1–1.2 | yes | finite coefficients and Bott classes only | surjectivity itself has no citation: C02 |
| §7.10 | GeneralAlgebraicKTheory §13.8c | yes, "Finite-field groups and degree-four vanishing" | the order formula only | as above |
| §8.2 | AlgebraicTopology Stage 6 | Layer 6 on `main` | products and Künneth; the Bockstein statement is now §8.7 | — |
| §8.2 | StableHomotopyKTheory §§7.3–7.4 | yes | yes; citation unchanged, as in the previous review | — |
| §8.3 | StableHomotopyKTheory §§3.20, 3.34–3.37 | yes | Postnikov towers and Serre classes; the low splitting is now §8.8 | — |
| §8.3 | GeneralizedCohomology G3.8 | yes (heading 3.8, tagged G3.8) | yes; citation unchanged, as in the previous review | — |
| §8.7 | AlgebraicTopology Stage 6 | Layer 6 on `main` | products and Künneth | second owner at #5314: R01 |
| §8.8 | StableHomotopyKTheory §§3.20, 3.34–3.37 | yes | yes: Postnikov towers, Serre classes | — |
| §8.8 | GeneralizedCohomology G3.8 | yes | yes: Postnikov covers | — |

- Source locators checked against the text: 3 (FGV Appendix A.4, lines 2773–2797, for §4.6; FGV §A.5, lines 2811–2830, for §§4.4 and 4.7; FGV §7.7 and footnote 13, lines 2154–2194, for §7.10). Sampled targets outside the changed passages (§§2.2, 3.2, 4.1, 4.3, 6.3, 7.5, 8.4, 8.5, 8.6) were not read again.
- Library declarations opened at the pin: `TauCeti.ContinuousCohomology.shapiroIso` (`TauCeti/RepresentationTheory/Homological/ContCohomology/Shapiro/AllDegrees.lean`, closed subgroup, compact totally disconnected G, discrete coefficients) and `TauCeti.ContinuousCohomology.corestriction` (`…/Corestriction/AllDegrees.lean`, open subgroup of finite index, inverse Shapiro followed by the trace `f↦∑ g•f(g⁻¹)`); both as the README describes them.
- Cross-roadmap citations of the changed sections: 58 rows above, one per section and roadmap cited, every cited heading opened at this head; the citation tool finds none of the README's citations or Lean names missing.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 165 edges, 0 problem(s)`, no UPWARD or CYCLE line. No "must provide" and no gap token remains in the README. Nothing changes outside the pull request's 24 folders.
- Elaboration (run again on this head): `lake env lean` on `TauCetiRoadmap/ArithmeticKTheoryPartII/Suggested.lean` gives four `sorry` warnings (lines 61, 104, 135, 158) and nothing else; the file is unchanged.
- Record: against the merge base, no heading, layer or Lean declaration removed or retitled; twelve headings added (ten sections, two supplier subsections).
- The pull request's text against this head: the paragraph on this roadmap's ten declarations agrees with the README section by section (each new section is at the end of the layer that first uses it; the supplier layers named agree), except the sentence of C03 and "AlgebraicTopology Layer 6" for §8.7 (R01).

Overlap check: read ArithmeticKTheory, KTheoryFiniteLocalFields, StableHomotopyKTheory (on main; the third list is empty) and, for the ten new statements, every open roadmap by object; shared: the Bockstein–Künneth theorem, stated here as §8.7 and by #5314 as AlgebraicTopology §5.9 (owner undecided, R01). The other nine were found in no other roadmap. #5417, the other open pull request that changes this folder, merges cleanly with this head.

Source independence: changed passages only; 3 passages compared with 1 source (FGV), none shared; largest share FGV, about 94 of 116 locators; no layer added, removed or reordered, so the arrangement was not compared.

Research link: the headline theorems are the main results of Feng–Galatius–Venkatesh, The Galois action on symplectic K-theory (2022), Theorems 7.8 and 8.1, resting on Borel (1974), Mirzaii–van der Kallen (2002) and the Mazur–Wiles Bernoulli criterion now cited from IntegralIwasawaTheory §12.7; from the README Summary and FGV §1.1.1.

## Not verifiable

- charney1987, Corollary 4.5 (§8.4): recorded as uncertified; untouched by this change.
- Quillen's letter to Milnor (1976), which FGV §7.7 cites for the surjectivity of §7.10: not among the recorded sources and not read; the statement was checked on four instances only.
- The part of the pull request's description after the cut of the quote: not available to this review.

## Source issues

- **Error** in FGV at Theorem 6.6(i), equation (6.3), p. 36: the source says the image of the translating line X under its arithmetic Artin map (2.11) is the class of the sum over Φ of w_(στ)⁻¹σw_τ; it should be the inverse class, since for ℚ(√−23), identity type and σ restricting to Frobenius at 𝔭 over 2, the conjugate of ℂ/O is ℂ/𝔭⁻¹; affects a stated result.
- **Error** in FGV at §7.3, the formula after (7.19), p. 42: the source says the cocycle α(σ,x) is the class of σ⊗x; it should be minus that class once (6.3) carries its inverse, by the source's own relation (7.17); affects the proof.
- **Gap** in FGV at Theorem 8.1 and its proof, p. 48: the source allows p = max n_j and says p ≥ n_i makes ch_(n_i) p-integral; it should require p > max n_j, since ch_p of a line bundle is c₁^p/p!; affects a stated result.

## For the human reviewers

- none
