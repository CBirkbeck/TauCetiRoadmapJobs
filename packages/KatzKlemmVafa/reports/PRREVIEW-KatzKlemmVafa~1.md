# Review of KatzKlemmVafa (pull request #10669 at 76d9084)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings, all about inputs the plan rests on rather than about a false formula. The two deepest external inputs, the Gromov–Witten/pairs correspondence for toric threefolds behind §4.3 and Pardon's families correspondence behind §5.3, are neither stated nor cited, and §5.3 needs curve counts on a non-algebraic twistor family that no layer or supplier builds; stable pairs, expanded degenerations and relative stable pairs are defined a second time although DonaldsonThomasTheoryDictionary Layer 11 defines them. Every formula checked against Pandharipande–Thomas and Oberdieck–Pandharipande agrees with the source. There are five small corrections and two format notes; nothing is left for a human to decide.

## R01 (P2) — §4.3 rests on the Gromov–Witten/pairs descendent correspondence for toric threefolds, which the roadmap neither states nor cites, and which is not a localization computation

An implementer reading §4.3 is told to "construct the relative toric cap and tube calculations by localization" and to "prove the relative correspondence for the toric pieces" (lines 269–273 of `TauCetiRoadmap/KatzKlemmVafa/README.md`), with no statement of that correspondence and no source. Localization reduces the toric theory to vertex and edge terms; the equality of the two sides after `−q = e^{iu}` is a separate theorem. Pandharipande–Pixton say so themselves: their Theorem 1 is proved from "the absolute toric correspondence and the relative projective bundle geometries" (end of §1.5), and their introduction (§0.1) lists the inputs: the correspondence for nonsingular quasi-projective toric threefolds via the capped vertex, which rests on the local-curve case and on `A_n × ℙ¹`, the rationality of descendent pair series on toric threefolds, and the toric descendent correspondence of their earlier paper. None of these is a target of §4.3, a supplier section or a reference, so the headline product of §4.4 has an unowned prerequisite.

The smallest change: state the toric correspondence §4.3 uses as a target with its hypotheses (nonsingular quasi-projective toric threefold, equivariant descendent insertions, the variable change and the prefactors), give its locators (the "Toric correspondence" statement in §0.4 of Pandharipande–Pixton and the papers it cites for the proof), and either list the local-curve and `A_n × ℙ¹` inputs as numbered sections of this layer or say which roadmap owns them.

## R02 (P2) — §5.3 uses Pardon's families Gromov–Witten/pairs theorem on a twistor family without citing it, stating it, or providing curve counts on a non-algebraic threefold family

§5.3 asks to "construct the transverse twistor family for the class, identify its family virtual counts with the two reduced theories, and implement Pardon's semipositive threefold comparison" (lines 381–384). The unconditional status of the Hodge multiple-cover law depends entirely on this step: in Oberdieck–Pandharipande, Theorem 42 is attributed to Pardon, and §7.2 derives it from Pardon's theorem for Calabi–Yau threefolds together with a family version taken from a 2025 text of Pandharipande (their [63], Theorem 4); the same paper leaves the relative analogue as Conjecture 40. The README has no reference for either work, no statement of the theorem (what "semipositive" requires, which insertions, which families), and no section that proves it.

There is also no carrier for the statement. A twistor family of a K3 or abelian surface is a complex-analytic family that is not algebraic, while §1.2 constructs pair spaces only "for smooth projective surfaces and threefolds" with "proper-support opens on quasi-projective targets", and the stable-map side comes from AlgebraicGromovWittenTheory §§3.1–4.5, which works with schemes. The *Needs:* line of §5.3 (§§4.4, 5.2 and QuantumLefschetz §4.3) supplies neither moduli nor virtual classes for that family.

The smallest change: add the two references with locators; state the family correspondence as a numbered target with its exact hypotheses; and say where stable maps and stable pairs on the twistor family, with their virtual classes, are constructed (a new section here, or a named supplier section). If instead an algebraic one-parameter family is meant, as Oberdieck–Pandharipande §8.3 discusses, say so and replace "twistor".

## R03 (P2) — Stable pairs, expanded degenerations, relative stable pairs and the `ch₂` insertion are defined here although DonaldsonThomasTheoryDictionary Layer 11 already defines them

Two roadmaps would own the same definitions. §1.2 defines stable pairs ("pairs `O_Z → F` with `F` pure of dimension one, zero-dimensional cokernel", lines 64–66), §3.1 defines "expansions by chains of projective normal bundles" and "relative stable pairs with normal admissibility and finite expansion stabilizers" (lines 175–178), and §5.2 defines the insertion `ch₂(p)` (lines 350–351). DonaldsonThomasTheoryDictionary, an open roadmap earlier in the merge order, defines stable pairs and their families, expanded degenerations, admissibility and relative stable pairs in its §11.1, and the descendent operators in its §11.3 (in `TauCetiRoadmap/DonaldsonThomasTheoryDictionary/README.md` at that roadmap's head). That roadmap states that it proves no existence or representability theorem, so the moduli spaces, obstruction theories, degeneration formulas and everything else in §§1.2 and 3.1 stay here.

The smallest change: in §§1.2, 3.1 and 5.2 cite DonaldsonThomasTheoryDictionary §§11.1 and 11.3 for the definitions, add it to the *Needs:* lines and to the supplier contracts, and keep the constructions. For §5.2 note the sign: there `τ₀(p)` is `−π_*(ch₂(I•)·p)`, which equals this roadmap's `ch₂(p)` built from the universal sheaf `F` because `ch₂(I•) = −ch₂(F)`.

## C01 — Three of the four theorems in `Suggested.lean` are small computations that ask an implementer for nothing

`coverIndex_mul` closes by unfolding `coverIndex` and `ring`; `doubleRoot` closes by `simp` once the divisors of 2 are listed; `productCoefficient_one` evaluates one coefficient (and `productCoefficient 0 = 1` is a single `simp`). They mirror the checks at the end of §4.4. If they are kept as sanity checks of the two definitions, say so in their docstrings; only `productCoefficient_vanish` is a statement with content.

## C02 — The module docstring of `Suggested.lean` does not say which headline theorems are not statable or what is missing

The file states none of the roadmap's headline theorems (the product formula of the Conventions, the fibration formula of §5.1, the cover law of §5.3), and its docstring says only that the declarations are "suggested declaration forms for selected targets". A reader cannot tell whether a headline was omitted by choice. The pinned Tau Ceti has a K3 predicate and stable maps but no virtual or reduced class, so `R_{g,β}` cannot be written; say that, naming each headline and the missing carrier.

## C03 — The references omit three works whose theorems the layers use by name

§2.3 cites "Kawai–Yoshioka, Theorem 5.80" with no reference entry. §2.2's "required dependence on the square even for divisible classes" and the linear-system/Hilbert-scheme presentation are the Kool–Thomas results that Pandharipande–Thomas invoke in §§4.5–4.6 (their [28], [29]). The map-side identity called "PT Theorem 3" in §§4.2 and 5.1, and the `h ≤ 0` values in §4.4, are quoted there from Maulik–Pandharipande (their [35], including its Lemma 2). Add the three entries with their locators so a reader can find the primary statements.

## C04 — The threefold BPS numbers of §§4.2 and 5.1 are never defined

§1.1 defines the BPS transform only for the surface integrals along a ray `mα`. §4.2 then speaks of "the connected threefold map BPS count" and "the logarithmic pair BPS count", and §5.1 of `n^X_{g,d}`. Say in §4.2 that they are obtained by the same transform applied to the vertical potential of `X` (Pandharipande–Thomas §2.2) and, for pairs, by the expansion of §3.5 there in the basis already written in §3.2.

## C05 — Two *Needs:* lines omit sections their text uses directly

§3.2 localizes on `S × ℙ¹` "at zero and infinity" but lists only §§2.2–2.3 and 3.1, so QuantumLefschetz §4.3 reaches it only through §2.1. §4.4 says "insert the signed primitive product of §2.3 and use §3.2" and uses the transform of §1.1, but lists only §§4.2–4.3. Listing them makes each section schedulable from its own line.

## N01 — The mathematics is written with TeX delimiters and macros throughout

Nearly every formula in the README uses `$…$`, `$$…$$`, `\sum`, `\frac`, subscripts with braces. The house style is Unicode with ASCII in code spans and displays as code blocks; the content need not change.

## N02 — `Suggested.lean` form

The four theorems have no docstrings, and the module docstring lacks the "<title>: target signatures" opening.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: product formula (PT Thm 1) | `Q¹` coefficient; `h=0` | PT uses `(y^½−y^−½)^{2g}` = `(y+y⁻¹−2)^g`; `Q¹`: product gives `20+2y+2y⁻¹` = `24+2(y+y⁻¹−2)`, so `r₀,₁=24`, `r₁,₁=−2` | agrees with PT p. 5 table | none |
| 1.1 BPS transform | `g=0`; compare PT (0.5) | PT: `(1/d)(sin(dλ/2)/(λ/2))^{2g−2}λ^{2g−2}` = `(1/d)(2 sin(du/2))^{2g−2}`; `g=0`: `1/(k·k²u²)` = `k⁻³u⁻²` | agrees | none |
| 1.1 with `doubleRoot` | `α²=−2`, `m=2` | `coverIndex 0 2 = 1+4·(−1) = −3` → `r=0`; `coverIndex 0 1 = 0` → `1/8`; total `1/8` | true | C01 |
| 1.2 stable pairs, threefold class | virtual dimensions | threefold `c₁·β` (PT §3.2); surface `β²+n = 2h−2+n`, reduced `2h−1+n` | consistent with 2.2 | R03 |
| 1.3 rigid contributions | PT §§0.6, 6.2 | condition (⋆) for every effective summand; `L̂ = xL+α`, inequality (6.1); logarithm (6.5) | agrees | none |
| 2.1 uniform thickenings | `k`-fold thickening | class `kβ`, Euler characteristic `kn` ↔ surface pair `(β, n)` (PT §4.4, (4.5)) | agrees | none |
| 2.2 residues | sign and degree | PT Prop 7: `(−1)^{(k−1)n}/(kt)·∫c_{⟨β,β⟩+n+1}`; `(−(−q)^k)^n = (−1)^{(k+1)n}q^{kn}`, same parity; degree `2h−1+n` | agrees with Props 7, 8, 13, 14 | C03 |
| 2.3 Kawai–Yoshioka product | `h=0` | `P_n = ℙ^{n−1}`, `e = n`, `Σ n yⁿ = y/(1−y)²` = `1/(y+y⁻¹−2)` | agrees with PT §5.7 | C03 |
| 3.1 relative and rubber | locators PT §§6.3–6.7 | sections exist with those subjects (relative moduli, rubber, deformation theory, reduced theory, comparison) | supported | R03 |
| 3.2 cover law (PT Thm 6) | index | README `1+(m/k)²α²/2`; PT `(m²/k²)(h−1)+1` with `α²=2h−2` | equal | C05 |
| 4.1 test family | Gram matrix on `S = 3L₁+2L₂−2E` | `L₁²·S = 2`, `L₁L₂·S = 3`, `L₂² = 0`, `E²·S = −2E³ = −2`, `L₁E = 0` | agrees with PT §2.1 | none |
| 4.2 two comparisons | PT Thms 3, 4; Prop 23; §§8.4–8.6; (8.20) | statements at those numbers: `n = Σ r·NL`, `ñ = Σ r̃·NL`, isolated contribution `R̃·ℓ_β` | supported | C03, C04 |
| 4.3 threefold GW/pairs | PT §3.3, App. B; PP Thm 1, §§0.1, 1.5 | PP Thm 1 covers complete intersections in products of projective spaces; PT App. B degenerates `X` to toric pieces; toric input external | statement supported, input unowned | R01 |
| 4.4 inversion | PT Prop 1 | degrees `(2ms+3m, 3ms, −2m(s+1))`, `Δ = 36(h−h′)`, leading coefficient `−2`, `2h−2 = m²(2s−2)` | agrees | C05 |
| 4.4 with `productCoefficient` | `h=0,1`; sign of `w` | `(−1)^g r (−w)^g = r w^g`; `1/((1−yQ)(1−y⁻¹Q)) = 1/(1−(2−w)Q+Q²)`; `h=0`: 1; `h=1`: `24−2w`; `w`-degree ≤ `Q`-degree | true | C01 |
| 5.1 vertical classes (PT Thms 3, 7) | definitions PT §§1.1–1.2 | signature `(1, r−1)`, fibres with at worst one node, quasi-polarization `λ^π`; `Σ_m NL_{m,h,d} = NL_{h,d}` | agrees | C04 |
| 5.2 local pairs (OP Thm 24) | point insertions | OP exponent `−1+Σ(deg+a−2)` = `2m−1` for `ch₂(p)^m`; sign `(−p)^{kn}(−1)^{(k−1)n} = (−p^k)^n` | README `k^{2a−1}Z(x^k)` agrees | R03 |
| 5.3 Hodge cover law (OP Thm 3) | exponent; `a=0`; `t`-coefficient | `z→kz` gives `k^{2g−2}·k^{2m−1} = k^{2g−3+2m}`; `e(E^∨⊗t)/t` at `t^{a−1}`: `(−1)^{g−a}λ_{g−a}`; `a=0`, `g=0`: `k⁻³` | agrees with OP §7.3 and with 1.1 | R02 |

- Source locators checked against the text: 27 in Pandharipande–Thomas (arXiv v3), 7 in Oberdieck–Pandharipande (arXiv v1), 2 in Pandharipande–Pixton (arXiv v2); all hold.
- Library at the pin: `TauCeti/AlgebraicGeometry/K3Surface/Basic.lean` and `TauCeti/AlgebraicGeometry/Curves/StableMaps/` exist; no virtual or reduced class found, so no headline is statable.
- Cross-roadmap citations resolved: 14 (table below), all found, all state what is used.
- Dependency check: `depcheck: 165 roadmaps, 1142 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with AlgebraicGromovWittenTheory, ReducedGromovWitten and QuantumLefschetz read at the heads of the open pull requests that add them.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. `#check` types compared with the README: no binder lost (the file has no section variables).
- Downstream use: Katz–Klemm–Vafa product, 5 clauses: K3 surface → Tau Ceti K3 predicate and K3Surfaces; nonzero effective class → AlgebraicGromovWittenTheory §1.1; `R_{g,β}` → ReducedGromovWitten §3.2; BPS numbers → §1.1; independence and product → §4.4 (through §4.3, see R01).
- Downstream use: fibration formula, 4 clauses: lattice-polarized family and Noether–Lefschetz numbers → §§4.1, 5.1; threefold invariants → AlgebraicGromovWittenTheory §§3.1–4.5; `n^X_{g,d}` → no definition (C04); `r_{g,h}` → §4.4. Downstream use: Hodge cover law, 4 clauses: `H_{g,a}` → ReducedGromovWitten §§3.1–3.2; `(S_k, φ_k)` → §5.2; pair-side law → §5.2; families correspondence → no provider (R02).
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ReducedGromovWitten §3.2 | yes | yes | defines `R_{g,β}` with the sign `(−1)^g` |
| 1.1 | AlgebraicGromovWittenTheory §1.2 | yes | yes | Novikov series for the degree variable |
| 1.1 | K3Surfaces §§5.1–6.2 | yes | yes | cones, twistor continuation, global Torelli, polarized period image |
| 1.2 | SchemeAndStackFoundations §§2.20, 4.14 | yes | yes | relative duality; Hilbert and Quot schemes |
| 1.2 | VirtualFundamentalClass Layers 3–7 | yes | yes | cotangent complexes through the virtual class |
| 1.2 | MinimalModelProgramDictionary §7.3 | yes | yes | Gieseker stability |
| 1.2 | ReducedGromovWitten §§1.2–2.4 | yes | yes | infinitesimal Hodge locus, semiregularity, reduced cycle |
| 1.3 | K3Surfaces §§3.1–4.1 | yes | yes | local families, polarizations, period maps |
| 2.1 | QuantumLefschetz §4.3 | yes | yes | includes residues on nonproper spaces with proper fixed loci |
| 3.1 | VirtualFundamentalClass Layer 9 | yes | yes | relative virtual class |
| 3.1 | AlgebraicGromovWittenTheory §§3.1–4.5 | yes | yes | stable-map stack and virtual class, smooth projective targets |
| 4.1 | K3Surfaces §§4.1, 6.1–6.2 | yes | yes | period domains and global periods |
| 4.3, 5.3 | QuantumLefschetz §4.3 | yes | yes | localization only; not the correspondences (R01, R02) |
| 5.2 | ReducedGromovWitten §3.2 | yes | yes | covers projective abelian surfaces |

Overlap check: read ReducedGromovWitten, QuantumLefschetz, AlgebraicGromovWittenTheory, ToricMirrorTheorem, DonaldsonThomasTheoryDictionary, VirtualFundamentalClassPartII, MotivicStructuresInModuliOfCurves; stable pairs, expanded degenerations, relative stable pairs and descendent operators are shared with DonaldsonThomasTheoryDictionary, which owns the definitions (R03); nothing else shared.

Source independence: 12 passages compared with 3 sources, none shared; largest share Pandharipande–Thomas, 27 of 37 locators; contents compared with Pandharipande–Thomas: independent (Layers 2 and 3 follow its §§4–5 and 6–7 in an order the needs of §§2.1 and 3.2 force; Layers 1 and 4 regroup its §§0–3, 8, 9).

Research link: The headline is Theorem 1 of Pandharipande–Thomas (2016); §5.1 is their Theorem 7 on K3 fibrations; §§5.2–5.3 are Theorems 24 and 3 of Oberdieck–Pandharipande (2026), the point case of the multiple-cover conjecture of Oberdieck–Pandharipande (2016). Rests on the sources read.

Scope: mainstream mathematics — headline: Pandharipande–Thomas, Forum Math. Pi 4 (2016), e4 (DOI record and a later bibliography). §4.3: Pandharipande–Pixton, read as arXiv v2. §§5.2–5.3: Oberdieck–Pandharipande, arXiv preprint of May 2026, counted with the refereed conjecture it proves (Progr. Math. 315, Birkhäuser, 2016).

## Filed text

Filed text: none found.

## Not verifiable

- Kawai–Yoshioka, Theorem 5.80: not opened; the identity of §2.3 was checked only as Pandharipande–Thomas §5.7 quotes it.
- Pardon's paper and the 2025 text of Pandharipande that Oberdieck–Pandharipande cite for Theorem 42: not opened; R02 rests on what Oberdieck–Pandharipande §§1, 6.1 and 7.2 say of them.
- Kool–Thomas and Maulik–Pandharipande: not opened; C03 rests on how Pandharipande–Thomas cite them.
- The journal of Pandharipande–Pixton was not read from the publisher; only the arXiv version was read.
- Oberdieck–Pandharipande was read from arXiv directly, because the sources service did not finish fetching it; it is not recorded in the manifest.
- Pandharipande–Thomas §§8.4–8.7 were read for their statements and numbering, not line by line against §4.2's description of the argument.

## Source issues

- none

## For the human reviewers

- none
