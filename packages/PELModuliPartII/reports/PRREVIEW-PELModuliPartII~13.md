# Review of PELModuliPartII (pull request #6292 at de41e7e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 26 lines changed since `c7f9a4f`. The one finding of the previous review is repaired: §7.11 now states the wedge and Krämer local-model input as clause (f), with locators in Kraemer03, RSZ21 and BHKRY20 that I read and that support it, and the route of (b)–(e) derives from it. The earlier small corrections on §7.10, the module docstring and the description are repaired, and so are both format notes. One small correction remains, the three supplier gaps the roadmap already had on `main`; no format note; nothing is left for the human reviewers.

## C01 — Three supplier gaps the roadmap already had on `main` remain: gap:zink-display-equivalence, gap:unitary-multichain-stabilizer and gap:bad-prime-projectivity

Unchanged, not new, and not blocking. §7.11 still reaches gap:unitary-multichain-stabilizer through the local-model diagram of §7.5, which its new clause (f) and the route of (b)–(e) use. The repair is the usual one: state each as a new section at the end of the supplier layer it names (PELModuli Layer M2, ReductiveGroupsPartII after §RG2.3.5, ShimuraCompactifications Layer 7, a roadmap this pull request already revises), cite those sections, and drop the contracts under `## Exact supplier contracts`.

## Previous findings

- R01 — repaired: §7.11(f) states "The wedge local model of signature (n−1,1) … is flat, normal and Cohen–Macaulay, and smooth outside a single point y", the Krämer resolution with fibre ℙ^(n−1), and the n=2 charts; the route derives (b)–(e) from it.
- C01 — repaired: the Check reads "At a self-dual unramified inert place of residue characteristic prime to a", and the route says the places above the primes dividing a "are outside this comparison" (RSZ21, Remark 3.7(iii), p. 12).
- C02 — repaired: the module docstring has a sixth bullet for §§7.11 and 10.2, with the carriers they lack.
- C03 — repaired: the description now says §7.10 "compares localizations with the semi-global moduli only at places prime to the polarization ideal a of the CM factor" and needs §§6.7 and 7.2.
- C04 — not repaired: the three inherited gaps stand (C01 here).
- N01 — repaired: `(κ_X)^∨∘κ_{X^∨}=id`, `M₀×_{O_F}N_Pap`, `M₀×_{O_F}N_Kra` and `Hom_{O_F}(T_ℓA₀,T_ℓA)` are code spans.
- N02 — repaired: the contract names §R07.1.43, "quasi-polarizations, multipliers, Rosati involutions and polarized adjoints, made for every duality with the properties it lists".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §7.11(f): setting matches Kraemer03 §2 | 𝔭 above p∣D, D odd | D squarefree, so −D is p times a unit: R₀=ℤ_p, π₀=−D, K=ℚ_p(√−D)=F_𝔭, residue characteristic odd, as Kraemer03 p. 3 requires | correct | none |
| §7.11(f): wedge local model, n≥3 | Kraemer03 Thm 3.2 | normal, Cohen–Macaulay, flat, smooth off y=ΠΛ⊗k; printed p. 6 (Kraemer03 line 179) | as stated | none |
| §7.11(f): y is the only point where Π kills the Lie quotient | subspace F of Λ⊗𝔽_p | Π kills (Λ⊗𝔽_p)/F ⇔ ΠΛ⊗𝔽_p⊆F; both have dimension n (Λ⊗𝔽_p free of rank n over k[Π]/Π²), so F=ΠΛ⊗𝔽_p | correct | none |
| §7.11(f): Krämer resolution, n≥3 | Theorem of §1; Prop. 4.3; Step 1 | regular, flat, proper, isomorphism off y, fibre ℙ(ΠΛ)≅ℙ^(n−1): pp. 2–3, 8, 9 (lines 67–77, 244, 281–284) | as stated | none |
| §7.11(f): fibre over y is an effective Cartier divisor | at a crossing; away from it | crossing chart yz=u: component cut out by one coordinate; elsewhere the reduced special fibre is cut out by δ | correct | none |
| §7.11(f): n=2 | wedge chart; Krämer chart; exceptional fibre | uv−p (BHKRY20 p. 20), singular at one point (RSZ21 p. 33); uv−δ regular (p. 21); fibre ℙ¹, a curve on a regular surface; three components, and the route claims two only for n≥3 | correct | none |
| §7.11 route: fibre of N_Pap above 𝔭 is Cohen–Macaulay, normal for n≥3 | n=2; n≥3 | δ nonzerodivisor on flat CM; dimension n−1≥2 with zero-dimensional singular set gives R₁ and S₂; n=2: uv=0, not normal, and not claimed | correct | none |
| §7.10 route and first Check | inert v₂ and split v₁∣a over one p | §7.2 undefined at ν above p; route and Check now exclude such ν; RSZ21 Remark 3.7(iii) gives a prime to finitely many given primes | consistent | none |
| Module docstring, §§7.11 and 10.2 | §10.2 at this head | ∂M* "is a divisor, smooth and proper over `O_F`"; compactifications proper and flat | docstring agrees | none |

The rows of the previous review, of `c7f9a4f`, for the statements this change does not touch stand as they are there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.10 | PELModuli §§M4.5–M4.6 | yes, main | yes | needs line unchanged |
| §7.10 | SchemeAndStackFoundations Layer 1 | yes, main | yes | |
| §7.10 | IgusaVarietiesAndTorsionConcentration §0.31 | yes, main | yes: Drinfeld levels at split places, as the changed route uses them | |
| §7.10 | EndoscopicTransferAndUnitaryTraceComparison §10.2 | yes, main | yes | |
| §7.11 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, at this head | yes | |
| §7.11 | HermitianFormsAndLattices §§3.2, 4.2 | yes, main | yes: existence and uniqueness by local invariants; unimodular lattices | |
| §7.11 | SchemeAndStackFoundations §0.17, Layer 1 | yes, main | yes: Cohen–Macaulay and Serre's conditions, used by the new route of (b) | |
| Exact supplier contracts | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.43 | yes, at this head | yes: stated for a duality with the listed properties and for O-linear dualities | |
| §0.1 | PELModuli §M2.15 | yes, main | yes: displays over rings of characteristic p and polarized O-displays over W(R), the objects §0.1 distinguishes its O-displays from | the change in §0.1 only sets one formula in code font; the equivalence over p-nilpotent rings is the inherited gap of C01 |
| §0.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.1, §R07.1.43 | yes, at this head | yes: p-divisible groups and their duals; §R07.1.43 states quasi-polarisations and Rosati involutions for a duality with natural biduality | |
| §0.1 | HilbertModularVarietiesAndShimuraCurves §R18.5.4 | yes, main | yes: strict O_K-action on the Lie algebra of a formal module over a π-nilpotent base | |
| §0.1 | EndoscopicTransferAndUnitaryTraceComparison §7.6 | yes, main | yes: the covariant rational Dieudonné module (dual of the contravariant one) over F̄_p, the convention of the isocrystal (P[1/π],F) | named on the needs line only |
| §0.1 | VectorBundlesAndIsocrystals Layer 0, “Ramified coefficient rings and coefficient changes” | yes, main | yes: W_O(A) with its ghost maps, Frobenius and Verschiebung for every O-algebra A | |
| §0.1 | VectorBundlesAndIsocrystals Layer 1, “Finite isocrystals over the completed maximal unramified coefficient field”, “Mixed-characteristic supplier comparison”, “Dieudonné–Manin classification of finite isocrystals” | yes, main | yes: W_O(k)[1/π]≅K̆ with its Frobenius, K-isocrystals, and the slope decomposition over F̄_q | |

- Source locators checked against the text: 8. Kraemer03 Theorem of §1 (pp. 2–3), §2 setting (p. 3), Theorem 3.2 (p. 6), Proposition 4.3 (p. 8), Step 1 of the proof of Theorem 4.5 (p. 9); RSZ21 Remark 3.7(iii) (p. 12) and proof of Theorem 6.7 (p. 33); BHKRY20 proofs of Theorems 2.3.2 and 2.3.3 (pp. 20–21).
- Library declarations opened at the pin: none; the change touches no library claim.
- Cross-roadmap citations resolved: the 14 rows above; the new internal need §5.6 exists and states the crossing chart the route of (f) uses; §7.5 states the diagram with wedge and Krämer equations.
- Record kept: no heading and no Lean declaration removed since `c7f9a4f`; the 10 layers of the merge base stand, Layer 10 is added.
- Automatic checks: all passed at this head; three supplier gaps listed as inherited from `main` (C01).
- Dependency check: `depcheck: 29 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, no messages; the file states nothing, and only its docstring changed. No file outside the folders the pull request owns is changed.
- Overlap check: read GrossZagierAndArithmeticHeightsPartII, IgusaVarietiesAndTorsionConcentration, ShimuraVarietiesPartII; nothing shared: PELModuliPartII owns §7.11 and Layer 10, GrossZagierAndArithmeticHeightsPartII consumes them. The other open pull request changing this folder merges cleanly with this one.
- The pull request's text: read against this head; it states the new clause of §7.11, the restriction of §7.10, the contract line and the docstring addition.

Source independence: changed passages only; 4 passages compared with 3 sources (Kraemer03, RSZ21, BHKRY20), none shared beyond formulas and standard terms; largest share LL22, 44 of about 324 citations of source keys; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 10 states the toroidal compactifications of Howard (2015) and Bruinier–Howard–Kudla–Rapoport–Yang (2020), which the latter use for the modularity of unitary generating series and the divisors of Borcherds products; Layers 6–7 build the Rapoport–Smithling–Zhang models used by Li–Zhang (LZ22). README summary and the sources read.

## Not verifiable

- Pappas's theorem on the wedge local model in its original source: not in the References and not read; clause (f) cites it through Kraemer03 Theorem 3.2, RSZ21 and BHKRY20, which were read.
- The seeded sample lies in text this change does not touch, except §7.10, whose changed route and Check were checked; the rest was not rechecked.

## Source issues

- none

## For the human reviewers

- none
