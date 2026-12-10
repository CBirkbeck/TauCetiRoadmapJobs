# Review of AutomorphicGaloisRepresentationsPartII (pull request #5144 at 389e90f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 397 changed lines since `280fad0`. Every formula, Check and supplier citation of the new Hecke-eigensystem section of AG2.0 was recomputed or opened, as were the sentences it adds to Dependencies, Scope and the supplier contracts; each of the 46 Tau Ceti and 5 Mathlib names it relies on exists at the pin with the hypotheses the text uses. There is no finding. One small correction (the description gives no merge order against the broad pull requests that conflict in this README) and four format notes on untouched text, carried from the previous review, do not block. Two facts are left to the human reviewers.

## C01 — The description gives no merge order against the open pull requests whose heads conflict in this README

A maintainer merging this pull request cannot tell which side is to be rebased. Eight open pull requests change this README and conflict with this head: #4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629. For #4628 I checked the conflict directly. Its head rewrites the AG2.0 Dependencies line (line 731 on `main`), which this pull request extends with a sentence, and it inserts text just before that line, where the new section goes. The description says only "This touches READMEs that the broad open pull requests also edit". A sentence naming the side that rebases, for example "the broad pull requests are rebased onto this one after it merges", would settle it. #3925 also changes this README and merges cleanly.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

This is carried from the previous review and is not repaired. Lines 1268 ("mantovan’s"), 1369 ("shin"), 1680 and 2205 ("cH"), 1774 and 1784 ("hLTT") and 2278 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" uses a prefix that roadmap's headings do not carry

This is carried from the previous review. On `main` the headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` at lines 2695, 2765 and 4418 would let the citation resolve.

## N03 — Untouched text: AHTW is cited by PDF page, not by the printed folio

This is carried from the previous review's C01. Line 33 declares the convention, so no reader is misled, but the house style asks for printed pages. For example, "pp.74–78" (line 3212) are printed pp.73–77, "p.97" (line 3170) is printed p.96, and "pp.104–107" (lines 3171 and 3212) are printed pp.103–106.

## N04 — Untouched text: "dimension predicates of PadicPeriodRings §§6.1–6.3, 7.1–7.4" (line 119) uses a name the supplier no longer gives

This is carried from the previous review. PadicPeriodRings §7.3 defines its predicates by bijectivity of the comparison maps, with dimension equality as a criterion. "Comparison-isomorphism predicates and their dimension criteria" would match the supplier's words.

## Previous findings

- The previous report had no finding. Its C01, N01 and N02 lie in text this change does not touch and are not repaired; they are carried above as N03, N01 and N02. Its N03 is also unrepaired and is carried as N04. Its C02 and C03 concerned another pull request's description and do not apply here.

<details><summary>What was checked</summary>

- The change: one new unit at the end of Layer AG2.0 (README lines 725–1029), one sentence appended to that layer's Dependencies (line 1036) and one to the ownership paragraph of Scope (lines 4158–4169), and two entries in the supplier contracts (lines 4190–4260 and 4321–4326). No heading, layer or item of `main` is removed or retitled. The pull request changes no file outside the six roadmap folders it owns, and no Lean file.
- Automatic checks: all pass. The check of the direction of supply, which confirms that every roadmap cited as a supplier comes earlier in the merge order and that no two roadmaps supply each other, read 34 roadmaps and 193 supplier citations and found no upward or cyclic supplier; this matters here because the new unit cites three supplier roadmaps, all on `main`. `Suggested.lean` is unchanged and elaborates with `sorry` warnings at lines 42 and 89 only.
- The title and description were read against the head: the table row for this roadmap, the claim "README files only (6); no Lean file changes", the account of the untitled AG2.0 units, and "Every cited roadmap is on `main`" all hold. C01 is what they leave out.
- The seeded sample ("Bounded boundary comparison and degree shifting", "P-ordinary arithmetic block comparison") lies in untouched text. Its AHTW locators were read: each resolves under the README's PDF-page convention, and AHTW Theorem 5.4.13 supports clause (b) as written.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| `P_v(t;X)` monic, constant coefficient (736–738) | `n=2`, `t=(1,a,t₂)`; `A=0` | `X²−aX+q t₂`, constant `(−1)²q¹t₂`; over `A=0` the polynomial is `0=X²`, monic, degree not 2 | holds as stated ("degree `n` when `A≠0`") |
| `equivHeckePoly` inversion (739–742) | `n=2`, `q` unit, target `X²+b₁X+b₂` | `t₁=−b₁`, `t₂=q⁻¹b₂`; then `X²−t₁X+q t₂=X²+b₁X+b₂`; `t₂` unit iff `b₂` unit | bijective |
| Attachment forces `q_v∈A^×` for `n≥2` (754–756) | `n=2`; `n=1` trivial character over `ℤ_ℓ`, `S=∅`, `v∣ℓ` | `q t₂=det ρ(Frob)` unit ⇒ `q` unit; `n=1`: exponent `0`, attached although `q_v=ℓ^f` is not a unit | `n≥2` needed, as stated |
| `recip`, `dual` Check for `Δ` at 2 (1009–1012) | `P=X²+24X+2¹¹`, `q=2` | `t=(−24,2¹⁰)`; `recip`: `(a,d)=(−24·2⁻¹¹,2⁻¹¹)`; `X²P(1/X)/P(0)=X²+24·2⁻¹¹X+2⁻¹¹`; dual: `(−48·2⁻¹¹,2⁻⁹)` | agrees with Check and AG2.0's attachment Check |
| `P(t^∨)=q^{n(n−1)}P^{rec}(q^{1−n}X)` (871–874) | `n=2`, general `t` | LHS `X²−(t₁/t₂)X+q/t₂`; RHS `q²[q⁻²X²−t₁(qt₂)⁻¹q⁻¹X+(qt₂)⁻¹]`, the same | equal; matches IntegralHecke §3a.1 inversion |
| `smul` Check (1016–1018) | `(a,d)=(5,6)`, `c=5` | `c•t`: `(25,25t₂)`, `d=150`, `(X−10)(X−15)`; linear scaling gives `d=30` | agrees with IntegralHecke §3b.2 Check |
| `isAttachedTo_iff_isArithAttachedTo_recip` (889–896) | `M=diag(2,3)` | `charpoly M⁻¹=X²−(5/6)X+1/6`; `X²P(1/X)/P(0)=(6X²−5X+1)/6` | equal |
| `IsAttachedTo.dual` with `κ` (906–908) | rank one, `ρ=ε_ℓ`, `t₁=q⁻¹` | `t^∨₁=t₀/t₁=q`; `ε_ℓ⁻¹(Frob^geom)=q`; `κ^{1−n}=κ⁰` | consistent with AG2.0 `IsAttached.dual` |
| `IsAttachedTo.eigensystem_unique` (925–926) | `n=2`; `A=𝔽_p`, `v∣p` | equal polynomials give `t₁=t′₁`, `qt₂=qt′₂`, so `t₂=t′₂` as `q` unit; at `q=0` no `ρ` is attached | holds |
| Uniqueness Check (1019–1021) | `F=ℚ`, `A=ℚ_ℓ`, `S={ℓ}`, trivial vs `[[1,log ε_ℓ],[0,1]]` | both `(X−1)²` at `p≠ℓ`, `(a_p,d_p)=(2,1)`, `t_{p,2}=1/p`; not isomorphic, same `ρ^ss` | Check true |
| `IsAttachedTo.semisimplification`, "the converse fails" (927–931) | `F=ℚ`, `S={ℓ}`, Kummer extension of `1` by `ε_ℓ` for `p≠ℓ` | `ρ^ss=ε_ℓ⊕1` attached; `ρ` ramified at `p`, not attached | converse fails, as stated |
| `restrictField` (936–951) and its Check (1022–1025) | `n=2`, `f=2`, `(a,d)=(2,1)`; `n=1` | `a²−2d=2`, `d²=1`: `(X−1)²`; constant `(−1)^{n(f+1)}b_n^f`; `n=1`: `X−(−b₁)^f` | Check true |
| `toAnemicEigenSystem` (991–999) | `ρ=ℤ_ℓ(1)⊕ℤ_ℓ`, `ℓ=3`, `p=2` | arithmetic `P=(X−2)(X−1)`: `(t,s)=(3,1)`; geometric `(3/2,1/4)` equals `galoisAnemicEigenSystem ρ^∨` | agrees with AutomorphicForms §5.8b Check |
| `ofAutRep` twists (975–983) | rank 2, `ψ_v(ϖ_v)=c`; `‖det‖^s` | `(ct₁,c²t₂)`, the §5.8a twist; `‖ϖ_v‖^s=q_v^{−s}`, so `normTwist s` | consistent |
| Rank-one Check (1005–1008) | `F=ℚ`, `v=p≠ℓ` | `ε_ℓ(Frob^geom)=p⁻¹=‖p‖`; `ε_ℓ(Frob^ar)=p`, the value of `‖·‖⁻¹` | Check true |
| `isGaloisType_iff` (959–974) | rank one over `𝔽₅`, `t̄₁=1` | trivial character attached, factors through `G_{F,S}`; §3b.1 Check "trivial line realized" | consistent |
| Sample: bounded boundary locators (3211–3213) | AHTW v1 | 5.2.6–5.2.10 on PDF pp.74–78 (printed 73–77); line 33 declares PDF pages | resolves; N03 |
| Sample: P-ordinary (b) (3126–3143, 3170–3171) | AHTW Theorem 5.4.13 | `d=n²[F⁺:ℚ]`; semisimple; `ρ̃_f` to `GL_{2n}`; determinant `f(P̃_v)`; sub `ρ₁`, weights `λ_{τ,1}+n−1>…>λ_{τ,n}`; PDF pp.98–99 | supports (b) as written |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3a.1 | yes, on `main` | yes | polynomial, coefficients, normalized reciprocal, inversion `ι(P)=q^{n(n−1)}P^rec(q^{1−n}X)`, Frobenius conversion |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3b.1 | yes | yes | Galois type for any `T`, finite discrete `k`, any `G`, `Frob`, `P` |
| Hecke eigensystems (AG2.0) | IntegralHeckeAndGaloisDeterminants §3b.2 | yes | yes | twist by `scaleRoots`, contragredient transport; root-multiplier Check `X²−25X+150` |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.2 | yes | yes | units topology, `res`, `dual`, `tensor`, `twist`, base change |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.7 | yes | yes | semisimplification with equal characteristic polynomials |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §1.8 | yes | yes | Brauer–Nesbitt over any field |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §2.1 | yes | yes | decomposition groups |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §2.2 | yes | yes | unramifiedness, Frobenius polynomial at the arithmetic lift, restriction `ρ(Φ)^f`, quotients unramified |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §5.1 | yes | yes | Frobenius set of a density-one set is dense |
| Hecke eigensystems (AG2.0) | ArithmeticGaloisRepresentations §5.3 | yes | yes | recognition in a common Hausdorff field |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §5.8a | yes | yes | `AnemicEigenSystem`, `t_v`, `s_v`, `map`, restriction, `twist` `(χ_v t_v, χ_v² s_v)` |
| Hecke eigensystems (AG2.0) | AutomorphicFormsOnReductiveGroups §5.8b | yes | yes | `galoisAnemicEigenSystem` at arithmetic Frobenius, `q_v` units, `X²−t_vX+q_vs_v` |
| Hecke eigensystems (AG2.0) | AG2.0: integral Frobenius polynomial | yes, this README | yes | eigenvalues `t_{v,i}`; contragredient roots `q^{n−1}/β_j` |
| Hecke eigensystems (AG2.0) | AG2.0: good-place attachment | yes | yes | `IsAttached` and its `unique`, `twist`, `dual` |
| Hecke eigensystems (AG2.0) | AG2.0: algebraic Galois characters | yes | yes | `r_{ℓ,ι}(‖·‖)=ε_ℓ`; local values at geometric Frobenius |
| Hecke eigensystems (AG2.0) | AG2.0: Rationality of the good Hecke polynomials | yes | yes | coefficients in `M_π`, hence `t_{v,i}∈M_π` |

- Source locators checked against the text: 8 AHTW results of the two sampled targets (Assumption 5.2.6, Lemma 5.2.7, Proposition 5.2.8, Theorem 5.2.9, Remark 5.2.10, Lemma 5.4.12, Theorem 5.4.13, Lemma 5.4.18 with proof), at AHTW lines 2920–3073 and 3856–4268. The changed passages cite no source.
- Library declarations opened at the pin: 46 Tau Ceti names in 17 modules, each found with its namespace. Read in full: `TauCeti.glnHeckePolynomial` and its lemmas (`TauCeti/NumberTheory/HeckeRing/GLn/HeckePolynomial/Basic.lean`), the module `TauCeti/NumberTheory/GaloisRepresentation/FrobeniusRecognition.lean`, `Matrix.charpoly_aeval_eq_resultant` (`TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean`). From Mathlib: `Polynomial.resultant`, `Polynomial.resultant_map_map` (`Mathlib/RingTheory/Polynomial/Resultant/Basic.lean`), `Matrix.charpoly_map` and `Matrix.charpoly_units_conj` (`Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`).
- The claim "The library has no Hecke-eigensystem carrier and no attachment predicate" was checked by searching both pinned libraries; it holds.
- Cross-roadmap citations resolved: 12 supplier sections and 4 internal AG2.0 labels (the table above). The supplier-contract entries, the Dependencies sentence and the Scope sentence were read against them.
- Record: 10 layers at the merge base and 10 at the head. No heading, layer or item is removed or retitled. The two altered lines each gain one sentence at their end.
- Automatic checks: all pass. Dependency check: `depcheck: 34 roadmaps, 193 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged) gives `sorry` warnings at lines 42 and 89 and nothing else.
- Open pull requests: none drops an id this README cites, and this one drops none. The conflict with #4628 was verified on the AG2.0 Dependencies line.

Downstream use: AG2.0's `IsAttached` read through `isAttached_iff_isAttachedTo`, 6 clauses: `π` regular algebraic cuspidal → AG2.0 regular algebraicity; `ι:ℚ̄_ℓ≅ℂ` → Conventions; continuous semisimple `r` → ArithmeticGaloisRepresentations §§1.2, 1.7; finite `S` with the `ℓ`-adic and ramified places → ArithmeticGaloisRepresentations §2.2 and AG2.0 integral Frobenius polynomial; eigensystem of `π` → `HeckeEigensystem.ofAutRep`; coefficient change by `ι⁻¹` → `HeckeEigensystem.map`.

Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared with them. The one shared object is the rank-two Hecke eigensystem, owned by AutomorphicFormsOnReductiveGroups §§5.8a–5.8b on `main`; the new section compares with it and does not restate it, as GlobalGaloisDeformations §6.7 also treats that owner. No board package or other roadmap declares a rank-`n` eigensystem carrier or attachment predicate.

Source independence: changed passages only. The changed passages cite no source locator. 6 passages (the carrier, the attachment definition, the restriction-to-subfields paragraph, `isGaloisType_iff`, the Scope sentence, the anemic comparison) were compared with 3 supplier texts (IntegralHeckeAndGaloisDeterminants §§3a.1, 3b.1–3b.2; AutomorphicFormsOnReductiveGroups §§5.8a–5.8b; ArithmeticGaloisRepresentations §2.2); no sentences are shared. The largest share of the README's locators is ACC+, in 25 of 151 source parentheticals. No layer is added, removed or reordered, so the contents were not compared.

Research link: the new section is the interface for attaching Galois representations at good places, in which the existence theorems of Harris–Lan–Taylor–Thorne (2016) and Allen et al. (ACC+, 2023, Theorem 2.3.2, Definition 2.3.6) are stated. This rests on the README's AG2.0 text and its bibliography.

## Not verifiable

- The 46 Tau Ceti names were located in the pinned sources by file and namespace but not elaborated: the object files of their 17 modules are not built at the pin.
- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorem 2.3.3, in the sampled target: no text in the sources cache. The sample lies in untouched text.
- The description's runs of its cycle and topic scripts: not rerun.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in the first hypothesis of Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` meets the `l`-adic places, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place; affects a stated result.

## For the human reviewers

- **Provenance.** The description says the requested API came from a survey of a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing is ported. No Lean is added; the README's proposed names were not compared with that repository.
- **Merge order.** Eight broad open pull requests (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) conflict with this head in this README; #3925 merges cleanly. Which side rebases is not stated (C01).
