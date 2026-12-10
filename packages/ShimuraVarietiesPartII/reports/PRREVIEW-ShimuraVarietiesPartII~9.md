# Review of ShimuraVarietiesPartII (pull request #5059 at 89b57a9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `b1afaa5`. The change turns three declared supplier gaps into citations of ShimuraData §§4.10–4.11 and GlobalShtukasAndFunctionFieldLanglands §6.6, and normalizes the sign of `Ψ_2` in §5.2. Every changed passage was checked against the cited sections at this head and against KZ and KPZ at their locators. The previous review's one finding, that §5.2 took `Ψ_3=Ψ_1⊕Ψ_2` with no choice of sign, is repaired: §5.2 now fixes the sign, and its argument and its new Check were recomputed and hold. No finding remains. There are two small corrections and one format note, all on untouched text and none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: the README and `Suggested.lean` say the pinned Tau Ceti does not register conjugation as a comodule algebra, but it does

This is in Scope and ownership (README line 1316), in the supplier contracts under "From Tau Ceti" (line 1326), and in the module docstring of `Suggested.lean` (line 27). At the Tau Ceti pin `f98bd9c`, `TauCeti/Algebra/AlgebraicGroup/Hopf/Conjugation/Coaction.lean` declares `TauCeti.HopfAlgebra.conjugationComoduleAlgebra` and `TauCeti.HopfAlgebra.conjugationInvariants`, and `TauCeti/AlgebraicGeometry/Quotient/Conjugation.lean` declares `TauCeti.HopfAlgebra.conjugationQuotient` and `conjugationQuotientMap`. The pin still lacks the classification of the quotient's geometric points by semisimple classes, so no headline becomes statable.

This pull request need not change it. The open pull request #4856 already rewords the docstring of `Suggested.lean` to name these declarations, and its head merges cleanly with this one in this folder.

## C02 — Untouched text: nineteen supplier contracts are still declared as gaps

The README on `main` declares 22 gaps, and this change closes three of them. The other nineteen remain. Examples are the hodge-cover refinement and the fundamental invariant form asked of ShimuraData Layer 4, the R-smooth tori asked of ReductiveGroupsPartIII Layer 2, and the integral local Shimura varieties asked of HeckeStacksAndLocalShtukas §HS2. Each is closed the same way as the three here: state it in the supplier as a new section at the end of its layer and cite that section, or state it in this roadmap when it is special to it. They are inherited from `main` and do not block.

## N01 — Untouched text: the "From Mathlib" and "From Tau Ceti" paragraphs give line numbers at revisions that are not the pins

Line 1322 is dated at Mathlib `1b1ccf4b`, and line 1326 gives line numbers at Tau Ceti `2fd255d`; the pins are Mathlib `9a422c5` and Tau Ceti `f98bd9c`. The declaration name and file alone would not drift.

## Previous findings

- R01 (P2) of the previous review, "§5.2 sets Ψ_3=Ψ_1⊕Ψ_2 with no choice of sign": **repaired**. §5.2 (line 959) now reads "Replace Ψ_2 by −Ψ_2 if they disagree; this changes neither GSp(V_2), S_2^± nor c_2 (ShimuraData §4.10(d)). Write V_3=V_1⊕V_2, Ψ_3=Ψ_1⊕Ψ_2, so that Ψ_3(x,h(i)x) is definite for every h∈X_3". The invariance argument is correct: for `h′=ghg⁻¹`, `Ψ_i(x,h′_i(i)y)=c_i(g_i)Ψ_i(g_i⁻¹x,h_i(i)g_i⁻¹y)`, and `c_1(g_1)=c_2(g_2)` on `G_3(ℝ)`, so the relative sign is constant on the single `G_3(ℝ)`-class `X_3`. The new Check (line 977) computes as stated. With the sign fixed, the proof sketch of §5.3, its first Check and the product polarization of §§5.4–5.5 stand as written.
- C01 and N01 of the previous review lie in untouched text and are not repaired at this head. They are carried over above as C01 and N01.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | ShimuraData §4.10 | yes, at this head (new in this pull request) | yes | (a)–(c): multiplier sequences, no simplicity hypothesis |
| §2.3 | ShimuraData Layer 4 (hodge-cover refinement; fundamental invariant form) | layer exists | no: declared gaps, inherited from `main` | C02 |
| §2.3 | ReductiveGroupsPartII §RG2.1, §RG2.3 | yes (Layers RG2.1, RG2.3) | yes | unchanged items |
| §2.3 | ReductiveGroupsPartIII Layer 2 (R-smooth tori; R-smooth abelian type) | layer exists | no: declared gaps, inherited | C02 |
| §2.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §3.13, §3.16 | yes | yes | very-good chains; chains with a perfect pairing |
| §2.3 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes | yes | Zarhin's trick |
| §2.4 | ShimuraData §4.10 | yes | yes | as for §2.3 |
| §2.4 | ReductiveGroupsPartIII §5.3a (stabilizer closed immersion) | §5.3a exists | partly: the extension is a declared gap, inherited | C02 |
| §2.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§3.14–3.15, 3.17, §3.16 | yes | yes | Dᴴ and type-A enlargements |
| §2.4 | ReductiveGroupsPartII §RG2.1, §RG2.3 | yes (Layers RG2.1, RG2.3, on `main`) | yes | unchanged items: valued root data and the Kottwitz homomorphism; full fixers and parahorics |
| §2.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.116 | yes (on `main`) | yes | Zarhin's trick, unchanged item |
| §2.4 | ShimuraData Layer 4 (hodge-cover refinement; fundamental invariant form); ReductiveGroupsPartIII Layer 2 (R-smooth tori; R-smooth abelian type) | layers exist | no: declared gaps, inherited from `main` | C02 |
| §2.5 | ShimuraData §4.10 | yes | yes | (d): common-multiplier datum of a finite product, centre an extension of G_m by ∏Z^κ |
| §2.5 | ReductiveGroupsPartII §RG2.1, §RG2.3; ReductiveGroupsPartIII Layer 2, §5.3a | as above | as above | unchanged |
| §5.2 | ShimuraData §4.10 | yes | yes | (d): sign change keeps GSp and c_i; direct sum is a Hodge embedding after it |
| §5.2 | ShimuraData §4.11 | yes | yes | (a): G_3 connected reductive, G_3^der≅G^der |
| §5.2 | ReductiveGroupsPartII §RG2.1 | yes | yes | unchanged |
| §5.3 | ShimuraData §4.10 | yes | yes | (c) for (G_3,X_3) with ι_3: Z_(G_3) extension of G_m by Z^κ |
| §5.3 | ShimuraData §4.11 | yes | yes | (b), torus hypothesis supplied by §2.1 and §2.6 |
| §5.3 | BunGAndNewtonStrata §1.28 | yes | yes | ordinary classes under a derived isogeny |
| §5.3 | GeometricSatakeAndFusionPartII §7.7, §2.8 | yes | yes | good embeddings; trace symplectic restriction |
| §5.3 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §2.1 | yes | yes | integral tensor datum |
| §5.3 | ReductiveGroupsPartII §RG2.3; ReductiveGroupsPartIII Layer 2 | as above | as above | Layer 2 items are inherited gaps |
| §5.6 | ShimuraData §4.11 | yes | yes | (a),(b): diagonal Z_(G_3^der), product of Z^κ |
| §5.6 | ReductiveGroupsPartII §RG2.1 | yes | yes | unchanged |
| §7.4 | GlobalShtukasAndFunctionFieldLanglands §§6.1–6.2 | yes | yes | constant twists; irreducible companions |
| §7.4 | GlobalShtukasAndFunctionFieldLanglands §6.6 | yes, at this head (new in this pull request) | yes | semisimple, open curve, algebraic and p-plain |
| §7.4 | ArithmeticGaloisRepresentations §§5.1, 5.13 | yes | yes | Frobenius density; function fields |
| §7.4 | ReductiveGroupsPartIII §§0.6, 1.3 | yes | yes | unchanged |
| Layers 2, 5, 7 Dependencies | ShimuraData §§4.10, 4.11; GlobalShtukasAndFunctionFieldLanglands §6.6 | yes | yes | the same citations, collected |

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
|---|---|---|---|---|
| §5.2 construction, sign of Ψ_2 (changed; seeded) | V_i=ℚ², Ψ(x,y)=x₁y₂−x₂y₁, h(i):(x₁,x₂)↦(−x₂,x₁); Ψ₂=±Ψ₁; g with det<0 | relative sign constant on X_3; after normalization Ψ_3(x,h(i)x) definite | Ψ(x,h(i)x)=x₁·x₁−x₂·(−x₂)=x₁²+x₂²; det g<0 flips both; + sum definite, − sum signature (2,2) | agrees |
| §5.2 conjugation formula (changed) | h′=ghg⁻¹, g∈G_3(ℝ) | Ψ_i(x,h′_i(i)y)=c_i(g_i)Ψ_i(g_i⁻¹x,h_i(i)g_i⁻¹y) | Ψ(gu,gv)=c(g)Ψ(u,v) with u=g⁻¹x, v=h(i)g⁻¹y | agrees |
| §5.2 new Check (changed) | G_1=G_2=GL₂, α=id | G_3 diagonal GL₂; unsigned sum x₁²+x₂²−x₃²−x₄² | fibre product {(g,zg): z²=1}=GL₂×μ₂, identity component diagonal; −Ψ₁ same GSp, same det | agrees |
| §5.2 locator (seeded) | KZ §4.3.7 and Lemma 4.3.8; §4.4.6–4.4.7 | pp.40–41; pp.43–44 | KZ lines 1770–1803 (pp.40–41); Theorem 4.4.6 p.43, §4.4.7 p.44 | agrees |
| §5.3 proof sketch, centre via ShimuraData §§4.10, 4.11 (changed) | G_1=G_2=Res_{K/ℚ}G_m, K imaginary quadratic | Z_(G_3) extension of G_m by Z^c×Z^c | G_3={(a,b):Na=Nb}, dim 3=1+1+1; kernel of N is K¹×K¹ | agrees |
| §5.3 first Check, "two values of one sign" (affected) | K′=ℚ(√2), two real places | sum of two copies of Ψ_3(x,h(i)x) | each copy definite of the same sign once §5.2 normalizes | agrees |
| §5.4 with −Ψ_2 (affected; seeded) | self-dual V_2,Zp under Ψ_2 and −Ψ_2 | lattice self-dual, stabilizer unchanged | dual lattice for −Ψ equals dual for Ψ; KZ §4.3.5, Prop 4.3.6 on p.40 | agrees |
| §2.1 locator (seeded; cited by changed §5.3) | KZ Definition 4.2.2 | p.34; Hodge type, split Weil-restricted G^der, Z^c induced tori, very special | KZ lines 1481–1490, p.34: the three bullets and very special parahoric | agrees |
| Contract §4.10 vs ShimuraData §4.10 (changed) | GSp_{2g} | 1→Z^c→Z_G→G_m→1; sign clause | Z^c=μ₂, t↦t², kernel μ₂; (d) negates ψ_i | agrees |
| Contract §4.11 vs ShimuraData §4.11 (changed) | G=G₂=GL₂ | product formula under torus hypothesis | Z^κ(G_3)=μ₂ (order 2) against μ₂×μ₂ (order 4): hypothesis needed and present | agrees |
| §7.4 *Needs:* and contract §6.6 (changed) | ℓ=2, ℓ′=3, Frobenius 3 on A¹/F₅; L=Q̄_ℓ⊕M, Frob_M=−1 | p-plain needed; semisimple companions | 3∈ℤ₂^× but 3∉ℤ₃^×; P_x=(T−1)(T−(−1)^d) | agrees |
| Headlines (unchanged) | `Suggested.lean` | states no theorem; docstring names what is missing | elaborates, exit 0, no output | agrees |

Downstream use: §5.3 (good Hodge embedding of (G_3,X_3) with G_3^fix=G_3°), 4 clauses the change re-supplies: Z^c tori → §2.1, §2.6; Z_(G_3) extension of G_m → ShimuraData §4.10(c); Z^c_(G_3)=Z^c_(G_1)×Z^c_(G_2) → ShimuraData §4.11(b); ι_3 a Hodge embedding → §5.2 with its sign normalization and ShimuraData §4.10(d).

- Source locators checked against the text: KZ §4.3.5, Proposition 4.3.6, §4.3.7, Lemma 4.3.8 with proof (pp.40–41), Theorem 4.4.6 (p.43), §4.4.7 (p.44), Definition 4.2.2 (p.34); KPZ proof of Proposition 7.2.19 (p.84).
- The seeded sample falls in changed or affected text at §5.2, §5.4 and §2.1 (all verified). The other targets (0.5, 1.5, 3.4, 3.7, 3.9, 4.1, 4.4, 4.7, 4.11, 4.12, 6.1, 7.2) lie in untouched text the change does not affect.
- Cross-roadmap citations resolved at this head: 28 rows above; ShimuraData §§4.10, 4.11 and GlobalShtukasAndFunctionFieldLanglands §6.6 read in full.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `conjugationComoduleAlgebra`, `conjugationInvariants` (Coaction.lean), `conjugationQuotientMap` (Quotient/Conjugation.lean).
- Automatic checks: all pass at this head. Dependency check: `depcheck: 34 roadmaps, 181 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so there is no `#check` or one-tactic probe to run.
- The change against `main`: README only, 16 insertions and 15 deletions; no heading, layer, item or Lean declaration removed; 19 gap slugs remain of 22. No file changed outside the pull request's 23 roadmap folders.
- Pull request text against the head: three gaps closed here, the §5.2 sign normalization and its Check described as they are, README files only. It agrees with the head.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusionPartII, ReductiveGroupsPartIII; nothing shared. Multiplier sequences and matched fibre products are owned by ShimuraData §§4.10–4.11 and open-curve companions by GlobalShtukasAndFunctionFieldLanglands §6.6, all cited here. The open pull request #4856 also changes this README and `Suggested.lean`, in other lines; a trial merge of the two heads is clean in this folder (its conflicts are in ExcursionOperatorsAndSpectralActionPartII and ExoticMonoidalStructuresAndAbstractAutomorphicity), and the description states the order.

Source independence: changed passages only; 4 passages (the §5.2 sign sentences, its new Check, the §5.3 parenthetical, the §4.10 and §4.11 contract sentences) compared with 2 sources (KZ §4.3.7 and Lemma 4.3.8; KPZ Lemma 7.2.5 and the proof of Proposition 7.2.19), none shared: neither source discusses the sign. Largest share KZ, 43 of 125 locators that open with a source key. Contents not compared: no layer is added, removed or reordered.

Research link: §5.2–§5.3 are the matched-datum step of Kisin–Zhou's independence of ℓ for Frobenius conjugacy classes (KZ §4.3.7, Lemma 4.3.8, 2024), resting on the multiplier sequences of Kisin–Pappas–Zhou (KPZ Lemma 7.2.5, 2026); §7.4 uses function-field companions (KZ Proposition 5.3.5). Rests on the README Summary and KZ §§4.3, 5.3.

## Not verifiable

- none: every changed or affected passage was read against its source at its locator, the suppliers at this head and the library at the pin.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, when run on this folder alone, lists the other roadmap folders this pull request changes; those folders are the pull request's own.

## Source issues

- **Gap** in KZ at §4.3.7, p.40: the source says ι_3 on V⊕V_2, induced from ι and ι_2, is a Hodge embedding of (G_3,X_3), with no choice of sign for the forms; it should negate the form on V_2 when h and h_2 polarize with opposite signs; affects the proof.
- **Gap** in KPZ at the proof of Proposition 7.2.19, p.84: the source takes the plain direct sum of the factor forms as a Hodge embedding of the common-multiplier datum; it should negate some factor forms so that all factors polarize with one sign; affects the proof.

## For the human reviewers

- none
