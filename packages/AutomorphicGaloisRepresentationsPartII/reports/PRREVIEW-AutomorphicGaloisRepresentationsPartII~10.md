# Review of AutomorphicGaloisRepresentationsPartII (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 397 changed lines since `280fad0`. The new Hecke-eigensystem section of AG2.0 was recomputed formula by formula and Check by Check, its 12 supplier sections were opened on `main`, and its 46 Tau Ceti and 5 Mathlib declarations were found at the pin with the hypotheses the text uses; the sentences it adds to Dependencies, Scope and the supplier contracts agree with it. There is no finding. One small correction (the description states no merge order against the open pull requests whose heads conflict in this README) and four format notes on untouched text do not block. Two facts are left to the human reviewers.

## C01 — The description gives no merge order against the open pull requests whose heads conflict in this README

A maintainer cannot tell which side is to be rebased. Eight open pull requests change this README with heads that conflict with this one: #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629. A trial three-way merge of this README with the heads of #4628 and of #4172 gives two conflicts each: at the place where the new section is inserted (after the coefficient-field unit of AG2.0), and on the AG2.0 Dependencies line, which this pull request extends by a sentence and those heads extend by "SmallRamificationAndAbelianVarietyBaseCases §5.0d for the character tensor of compatible data". The description says only "This touches READMEs that the broad open pull requests also edit. The new sections sit at the ends of layers, away from existing text." One sentence naming the side that rebases would settle it, for example "the broad pull requests are rebased onto this one after it merges". #3925 also changes this README; the same trial merge with its head is clean.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 1268 ("mantovan’s"), 1369 ("shin"), 1680 and 2205 ("cH"), 1774 and 1784 ("hLTT") and 2278 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" uses a prefix that roadmap's headings do not carry

On `main` its headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` at lines 2695, 2765 and 4418–4419 would let the citation resolve.

## N03 — Untouched text: AHTW is cited by PDF page, not by the printed folio

Line 33 declares the convention, so no reader is misled, but printed pages are the usual form. "pp.74–78" (line 3212) are printed pp.73–77, "pp.98–99" (line 3171) are printed pp.97–98, and "pp.104–107" (lines 3171 and 3212) are printed pp.103–106.

## N04 — Untouched text: "dimension predicates of PadicPeriodRings §§6.1–6.3, 7.1–7.4" (lines 118–119) uses a name the supplier does not give

PadicPeriodRings §7.3 is headed "Comparison-isomorphism predicates, implications and coefficient independence" and defines its predicates by bijectivity of the comparison maps. "Comparison-isomorphism predicates" would match the supplier's words.

## Previous findings

- The previous review read this same head and had no finding. Its C01 (no merge order) is not repaired and is raised again as C01, with the conflict now verified against two heads. Its four format notes lie in text this change does not touch; they are unrepaired and are carried above as N01–N04.

<details><summary>What was checked</summary>

- The change: one new unit at the end of Layer AG2.0 (README lines 725–1028), one sentence appended to that layer's Dependencies (line 1036), one to the ownership paragraph of Scope (lines 4158–4169), and three entries in the supplier contracts (lines 4190–4260 and 4321–4326). No heading, layer or item of `main` is removed or retitled; the two altered lines each gain text at their end only. The pull request changes no file outside the six roadmap folders it owns, and no Lean file.
- Automatic checks: all pass. The check of the direction of supply (every roadmap cited as a supplier is earlier in the merge order and no two roadmaps supply each other) read 34 roadmaps and 193 supplier citations and found no upward or cyclic supplier; the three roadmaps the new unit cites are on `main`. `Suggested.lean` is unchanged and elaborates with `sorry` warnings at lines 42 and 89 only.
- The title and description were read against the head: the table row for this roadmap, "README files only (6); no Lean file changes", the count of twelve sections, the account of the untitled AG2.0 units and "Every cited roadmap is on `main`" all hold. C01 is what they leave out.
- The seeded sample ("Bounded boundary comparison and degree shifting", "P-ordinary arithmetic block comparison") lies in untouched text. Its AHTW locators were read: each resolves under the README's declared PDF-page convention, and AHTW Theorem 5.4.13 supports clause (b) as written.
- The added lines were scanned for hidden text (HTML comments, tags, links, zero-width and bidirectional characters): none.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `P_v(t;X)` monic, constant coefficient (736–738) | `n=2`; `A=0` | `X²−t₁X+q t₂`, constant `(−1)²q¹t₂`; over `A=0` polynomial is `0`, monic, degree not 2 | holds with "degree `n` when `A≠0`" |
| `equivHeckePoly` (739–742) | `n=2`, `q` unit, target `X²+b₁X+b₂` | `t₁=−b₁`, `t₂=q⁻¹b₂`; `t₂` unit iff `b₂` unit; `q=0`: `t₂` lost | bijective exactly as stated |
| Attachment forces `q_v∈A^×` for `n≥2` (754–756) | `n=2`; `n=1`, trivial character over `ℚ_ℓ`, `S=∅` | `q t₂=det ρ(Frob)` unit ⇒ `q` unit; `n=1`: exponent `n(n−1)/2=0`, `X−1` attached | `n≥2` needed, as stated |
| `P(t^∨)=q^{n(n−1)}P^{rec}(q^{1−n}X)` (871–874) | general `n`, coefficient of `X^{n−j}` | exponent `(n−1)j+(j²+j−2nj)/2=j(j−1)/2`; coefficient `(−1)^j q^{j(j−1)/2}t_{n−j}/t_n` both sides | equal; IntegralHecke §3a.1 inversion |
| `recip` formulas (875–878) | `n=2`, `(a,d)=(t₁,qt₂)` | `recip₁=q⁻¹t₁/t₂=a/d`; `recip₂=q⁻²/t₂`, `d′=1/d`; `recip.recip_i=t_i` | as stated |
| `Δ` at 2 Check (1009–1012) | `P=X²+24X+2¹¹`, `q=2` | `t=(−24,2¹⁰)`; `recip`: `(−24·2⁻¹¹,2⁻¹¹)`; dual: `t₁/t₂=−48·2⁻¹¹`, `q/t₂=2⁻⁹` | agrees with Check and with AG2.0's attachment Check |
| `smul` and its Check (863–865, 1016–1018) | `(a,d)=(5,6)`, `c=5` | `(25, 25t₂)`, `d=150`, `(X−10)(X−15)`; linear scaling gives `d=30` | agrees with IntegralHecke §3b.2 Check |
| `isAttachedTo_iff_isArithAttachedTo_recip` (889–896) | `M=diag(2,3)` | `charpoly M⁻¹=X²−(5/6)X+1/6`; `X²P(1/X)/P(0)=(6X²−5X+1)/6` | equal |
| `IsAttachedTo.twist`, `.dual` with `κ` (897–908) | `κ=ε_ℓ`, `ε_ℓ(Frob^geom)=q⁻¹`; rank one | `(q^{−s})•t=normTwist s`; `recip.normTwist(1−n)=t^∨`; rank one `t^∨₁=1/t₁` | consistent with AG2.0 `IsAttached.twist`, `.dual` |
| `eigensystem_unique` and the `𝔽_p` Check (925–926, 1013–1015) | `n=2`; `A=𝔽_p`, `v∣p` | `qt₂=qt′₂` gives `t₂=t′₂` for `q` unit; at `q=0`, `P=X²−t₁X`, constant `0`, no `ρ` | holds |
| Uniqueness Check (1019–1021) | `F=ℚ`, `A=ℚ_ℓ`, `S={ℓ}`, trivial vs `[[1,log ε_ℓ],[0,1]]` | both `(X−1)²` at `p≠ℓ`, `(a_p,d_p)=(2,1)`; `log ε_ℓ≠0`, not isomorphic | Check true |
| `semisimplification`, "the converse fails" (927–931) | Kummer extension of `1` by `ε_ℓ`, ramified at `p≠ℓ`, `S={ℓ}` | `ρ^ss=ε_ℓ⊕1` attached; `ρ` ramified at `p∉S` | converse fails |
| `restrictField` and Check (936–951, 1022–1025) | `n=2`, `f=2`, `(a,d)=(2,1)`; general constant term | `a²−2d=2`, `d²=1`: `(X−1)²`; `t_{w,2}=d²q_v⁻²=t_{v,2}²`; constant `(−1)^n((−1)^n b_n)^f=(−1)^{n(f+1)}b_n^f` | Check true |
| `isGaloisType_iff` and transports (959–974) | `c=q^{n−1}` | `c•recip=q^{n−1}•q^{1−n}•t^∨=t^∨`; `κ^{1−n}(Frob^geom)=q^{n−1}`; `q=0`, `n≥2`: both sides fail | consistent with §§3b.1–3b.2 |
| `ofAutRep` twists (975–983) | `ψ=‖·‖^s`; `π^∨` | `ψ_v(ϖ_v)=q_v^{−s}` gives `normTwist s`; `T_i` on `π^∨` is `T_{n−i}T_n⁻¹` on `π` | consistent with AG2.0's `P_v(π_v⊗‖det‖^t)` |
| `toAnemicEigenSystem` (991–999) | `ρ=ℤ_ℓ(1)⊕ℤ_ℓ`, `ℓ=3`, `p=2` | arithmetic `(X−2)(X−1)`: `(t,s)=(3,1)`; `c•t`: `(ct₁,c²t₂)`, the §5.8a twist | agrees with §5.8b Check |
| Rank-one Check (1005–1008) | `F=ℚ`, `v=p≠ℓ` | `ε_ℓ(Frob^geom)=p⁻¹=‖p‖`; `ε_ℓ(Frob^ar)=p`, value of `‖·‖⁻¹` | Check true; AG2.0 has `r_{l,ι}(‖·‖)=ε_l` |
| Sample: bounded boundary locators (3173–3213) | AHTW v1 | 5.2.6–5.2.10 on PDF pp.74–78; `(T_n²p^{N₂}J_m)^{N₁}=0`, `N₁` from `n,F`, `N₂` from `a,λ,L` | resolves; N03 |
| Sample: P-ordinary (b) (3126–3143, 3170–3171) | AHTW Lemma 5.4.12, Theorem 5.4.13 | PDF pp.97–99: `d=n²[F⁺:ℚ]`, semisimple, `ρ̃_f` to `GL_{2n}`, `f(P̃_v)`, sub `ρ₁` weights `λ_{τ,1}+n−1>…>λ_{τ,n}`, support | supports (b) |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, on `main` | yes | polynomial, coefficients, normalized reciprocal, inversion `ι(P)=q^{n(n−1)}P^rec(q^{1−n}X)`, Frobenius conversion |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3b.1 | yes | yes | Galois type for any `T`, finite discrete `k`, any `G`, `Frob`, `P`; specialization to `G_{F,S}` |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3b.2 | yes | yes | twist by `scaleRoots`, contragredient transport by normalized reflection; Check `X²−25X+150` |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.2 | yes | yes | framed representations with units topology, `res`, `dual`, `tensor`, `twist`, coefficient change |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.7 | yes | yes | semisimplification with equal characteristic polynomials |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.8 | yes | yes | Brauer–Nesbitt over any field, any characteristic |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §2.1 | yes | yes | decomposition groups, Frobenius lifts |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §2.2 | yes | yes | `I_L=I_K∩G_L`, unramifiedness, Frobenius polynomial at the arithmetic lift, restriction `ρ(Φ)^f`, quotients unramified |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §5.1 | yes | yes | Frobenius set of a density-one set is dense |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §5.3 | yes | yes | recognition in a common Hausdorff field, no characteristic hypothesis |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §5.8a | yes | yes | `AnemicEigenSystem`, `t_v`, `s_v`, `map`, restriction, `twist` `(χ_v t_v, χ_v² s_v)` |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §5.8b | yes | yes | `galoisAnemicEigenSystem` at arithmetic Frobenius, `q_v` units, `X²−t_vX+q_vs_v` |
| Hecke eigensystems (AG2.0) | AG2.0: integral Frobenius polynomial | yes, this README | yes | eigenvalues `t_{v,i}` of `T_{v,i}`; contragredient roots `q^{n−1}/β_j` |
| Hecke eigensystems (AG2.0) | AG2.0: good-place attachment | yes | yes | `IsAttached` and its `unique`, `twist`, `dual` |
| Hecke eigensystems (AG2.0) | AG2.0: algebraic Galois characters | yes | yes | `r_{l,ι}(‖·‖)=ε_l`; uniformisers to geometric Frobenius |
| Hecke eigensystems (AG2.0) | AG2.0: Rationality of the good Hecke polynomials | yes | yes | coefficients of `P_v(π_v;X)` in `M_π` |

- Source locators checked against the text: 7 AHTW results of the two sampled targets (Assumption 5.2.6, Lemma 5.2.7, Proposition 5.2.8, Theorem 5.2.9, Remark 5.2.10, Lemma 5.4.12, Theorem 5.4.13) and the extent of Lemma 5.4.18 with its proof, at AHTW lines 2920–3080, 3856–3943 and 4134–4268. The changed passages cite no source.
- Library declarations opened at the pin: 46 Tau Ceti names in 17 modules, each found in its file with its namespace. Statements read: `glnHeckePolynomial`, `pow_choose_two_mul_eq_of_glnHeckePolynomial_eq`, `glnHeckePolynomial_pow_mul_eq_scaleRoots` (needs `T 0 ≠ 0`), `C_coeff_zero_mul_glnHeckePolynomial_rev_mul_comp` (`TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.lean`); the two recognition theorems (`TauCeti/NumberTheory/GaloisRepresentation/FrobeniusRecognition.lean`: density one, unramified on the set, common Hausdorff field, no characteristic hypothesis); `Matrix.charpoly_aeval_eq_resultant` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean`, degree bounds `n` and `m`); `IsUnramified.frobCharpolyGeom_res_continuousAbsoluteGaloisGroupExtend` (`TauCeti/NumberTheory/GaloisRepresentation/Unramified/Restriction.lean`). Mathlib: `Matrix.charpoly_map`, `Matrix.charpoly_units_conj` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`), `Polynomial.resultant`, `Polynomial.resultant_map_map` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`).
- "The library has no Hecke-eigensystem carrier and no attachment predicate": no structure or definition of that kind in the pinned Tau Ceti or Mathlib; the eigensystem files there concern classical newforms.
- Cross-roadmap citations resolved: 12 supplier sections and 4 internal AG2.0 labels (the table above); the supplier-contract entries, the Dependencies sentence and the Scope sentence were read against them.
- Record: 10 layers at the merge base and 10 at the head; nothing removed or retitled; the two changed lines only gain text at their end.
- Automatic checks: all pass. Dependency check: `depcheck: 34 roadmaps, 193 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged) gives `sorry` warnings at lines 42 and 89 and nothing else; its three declarations are untouched, so no signature was compared again.
- Open pull requests: none drops an id this README cites and this one drops none. Trial merges of the README: conflicts with the heads of #4628 and #4172 (two hunks each), clean with #3925.

Downstream use: AG2.0's `IsAttached` read through `isAttached_iff_isAttachedTo`, 6 clauses: `π` regular algebraic cuspidal → AG2.0 regular algebraicity; `ι:ℚ̄_ℓ≅ℂ` → Conventions; continuous semisimple `r` → ArithmeticGaloisRepresentations §§1.2, 1.7; finite `S` containing the `ℓ`-adic and ramified places → ArithmeticGaloisRepresentations §2.2; eigensystem of `π` → `HeckeEigensystem.ofAutRep` on AG2.0's integral Frobenius polynomial; coefficient change by `ι⁻¹` → `HeckeEigensystem.map`.

Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared with them (the last two name AutomorphicGaloisRepresentationsPartII as owner of attached Galois representations). The one shared object is the rank-two eigensystem, owned by AutomorphicFormsOnReductiveGroups §§5.8a–5.8b on `main`; the new section compares with it and does not restate it. No roadmap on `main` or open pull request other than this one declares a rank-`n` eigensystem carrier or an attachment predicate to one.

Source independence: changed passages only. The changed passages cite no source locator; 6 passages (the carrier, the attachment definition, the restriction to finite extensions, `isGaloisType_iff`, the Scope sentence, the anemic comparison) were compared with 3 supplier texts (IntegralHeckeAndGaloisDeterminants §§3a.1, 3b.1–3b.2; AutomorphicFormsOnReductiveGroups §§5.8a–5.8b; ArithmeticGaloisRepresentations §§2.2, 5.3), none shared. Largest share ACC+, 25 of 151 source parentheticals. No layer is added, removed or reordered, so the contents were not compared.

Research link: the new section is the good-place interface in which the existence theorems of Harris–Lan–Taylor–Thorne (2016) and Allen et al. (ACC+, 2023, Theorem 2.3.2, Definition 2.3.6) are stated; the README's AG2.0 text and bibliography.

## Not verifiable

- The 46 Tau Ceti names were located in the pinned sources by file and namespace and not elaborated against a test file.
- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorems 2.3.3, 2.3.5 and 2.3.7, cited in the sampled targets: no text in the sources cache. The sample lies in untouched text.
- The description's runs of its cycle and topic scripts were not rerun.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in the first hypothesis of Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` meets the `l`-adic places, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place, since primes with Frobenius complex conjugation rule out every finite `S` otherwise; affects a stated result.

## For the human reviewers

- **Licence.** The description says the list of requested API came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing is ported. No Lean is added; the README's proposed names were not compared with that repository.
- **Merge order.** Eight open pull requests (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) conflict with this head in `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/README.md`; which side rebases is not stated (C01).
