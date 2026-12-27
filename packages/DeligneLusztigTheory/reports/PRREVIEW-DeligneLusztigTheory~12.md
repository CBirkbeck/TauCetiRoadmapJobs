# Review of DeligneLusztigTheory (pull request #9352 at 8e921e3)

**Verdict:** accepted

**Summary.** The three previous findings are repaired: descent now covers arbitrary dimension, reduction covers every ℓ ≠ p, and the dual group has a construction from named suppliers. No blocking finding remains; there are no small corrections and one remaining format note. The earlier publication-status note remains for the human reviewers.

## N01 — The Mathlib inputs in §3.10 could be named explicitly

In `TauCetiRoadmap/DeligneLusztigTheory/README.md`, line 1265, “Mathlib localization of modules and group algebras” remains from the previous N03. Naming `LocalizedModule` and `MonoidAlgebra` would make these inputs searchable; both exist at the pin.

## Previous findings

- R01 — repaired: §3.3, lines 1146–1152, constructs arbitrary-dimensional torsor descent; §§3.2 and 3.5 no longer invoke the curve-only §F.10.5.
- R02 — repaired: §3.9, lines 1224–1230, constructs integral sums over ordinary labels with prescribed ℓ′-part and reduces them for every ℓ ≠ p.
- R03 — repaired: §3.4, lines 1160–1164, constructs the dual pair using ReductiveGroups §9D.3 and ReductiveGroupsPartII §RG2.5.1 and states the rational-series comparison.

Previous C01 and C02 are repaired by the Layer 3 module-docstring paragraph and the description's Dependencies paragraph. Previous N01 and N02 are repaired by the HAL link and code spans. Previous N03 is repaired except for the wording recorded in N01 above.

## Verified sound

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| §3.1 fixed torus and coordinate algebra | G_m, q = 5, ℓ = 2 | Cokernel ℤ/4 = H_w; k[C₄] = k[z]/(z−1)⁴; one geometric point, length four. | agrees | notation and library name only |
| §3.2 perfectness after dropping §F.10.5 | Split torus, q = 5, ℓ = 2 | C₁ = k[C₄] in degree zero: free rank one on both sides despite 2 dividing 4. | agrees | free-action supplier suffices |
| §3.3 adjunction | A = B = k[C₄], C = A | A ⊗ᴸ_A V = V = RHom_A(A,V); unit and counit are identity maps. | agrees | formula formatting only |
| §3.3 local-system descent | Γ = C₃, ℓ = 3, Z = Γ × A² | Stalk k[Γ] ⊗ V = V; both cohomology complexes are V(−2)[−4], including V = 0. | agrees | repairs R01 in dimension two |
| §3.3 derived tensor is necessary | Point with trivial C₃-action, ℓ = 3 | Quotient cohomology is k in degree zero; k ⊗ᴸ_k[C₃] k has Tor_i = k for every i ≥ 0. | excluded by freeness | negative control |
| §3.4 dual construction | SL₂; split and nonsplit rank-one tori, q = 5 | Root/coroot coordinates (2,1) flip to (1,2); F* = ±5 yields fixed-torus orders 4 and 6. | agrees | repairs R03 |
| §3.4 rational modular labels | Split G_m, q = 7, ℓ = 3 | Six ordinary characters have ℓ′-parts ±1; three characters map to each of the two modular labels. | agrees | comparison retains rational labels |
| §3.5 descent on strata | Trivial C₃-torsors over a point and A², ℓ = 3 | Both descent complexes are respectively V[0] and V(−2)[−4]; neither base is a curve. | agrees | new §3.3 supplies both |
| §3.6 multiplicity formula | A = k[C₃], L = k, one projective A in degree j = 2 | Projective-cover multiplicity 1 = dim H⁻² RHom_A(A[−2],k); other degrees give 0 = 0. | agrees | code span only |
| §3.8 multiplicative prototype | Trivial group, one label, avg = eG = eL = 1 | 1·(1·1) = 1·1 = 1; the summed projector identity is also 1 = 1. | agrees | notation clarification only |
| §3.9 integral reduction | GL₂(F₂) = S₃, ℓ = 3 | Ordinary projector coefficients: (5,1,−1)/6 and (1,−1,1)/6; sum (1,0,0), reducing to e₁ = 1. | agrees | repairs R02 |
| §3.9 residual constituents and lattice independence | H = C₆ = G_m(F₇), ℓ = 3 | e± = (1 ± g³)/2; mod 3: e+ = 2+2g³, e− = 2+g³; ζ₆ʲ reduces to (−1)ʲ. | orthogonal idempotents, sum 1 | every lattice has the same label |
| §3.9 separation away from finitely many primes | Labels 1 and −1 on G_m | Difference 2; reductions coincide at ℓ = 2 and differ at every odd ℓ. | agrees | retained conclusion |
| §3.10 support, dependent on descent | Torus, R = k[t], N = R/(t²) in one label | Own label: {(t)} = {(t)}; other labels: empty = empty. | agrees | repaired input preserves the test |

Rows for untouched statements stand as in the previous review of `19f309c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | ReductiveGroups §§4.2–4.3, 7.1–7.2, 7.5, 7a.1–7a.5 | yes, main | yes | lattices, roots, centralizers, Frobenius and rational tori |
| 3.1 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes | dual based root datum |
| 3.2 | ReductiveGroups §§7a.2, 7a.6 | yes, main | yes | Lang theorem and torsor |
| 3.2 | EtaleCohomologyFoundations §§F.1, F.3, F.5–F.6, F.10.4a | yes, main | yes | coherent actions, finiteness, duality and free-action perfectness |
| 3.3 | EtaleCohomologyFoundations §§F.2.5a, F.3.0, F.10.4a | yes, main | yes | quotient, dimension bound, equivariant perfectness; descent is constructed here |
| 3.4 | ReductiveGroups §§7.4–7.5, 7a.2–7a.6, 9D.3 | yes, main | yes | §9D.3 includes existence and the full isogeny theorem |
| 3.4 | ReductiveGroupsPartII §RG2.5.1 | yes, main | yes | lattice flip; §3.1 fixes the Frobenius convention |
| 3.5 | EtaleCohomologyFoundations §§F.3, F.5–F.6 | yes, main | yes | finiteness, localization and duality |
| 3.6 | EtaleCohomologyFoundations §§F.3, F.4.4, F.5, F.10.3 | yes, main | yes | finiteness, reduction, duality and perfect-complex traces |
| 3.8 | ReductiveGroups §§7.3, 7a.4–7a.5 | yes, main | yes | parabolics, rational Borel pairs and tori |
| 3.9 | EtaleCohomologyFoundations §§F.4.0, F.4.4–F.4.5 | yes, main | yes | stable lattices and coefficient comparisons |
| 3.10 | EtaleCohomologyFoundations §F.5 | yes, main | yes | duality, unchanged |

- Sources: eight numbered locators reopened in three texts: BonnafeRouquier2003 Remark 3.1, Lemma 3.2, Remarks 9.3 and 11.3, Lemma 12.1; Lanard2018 Propositions 2.1.1–2.1.2; Eteve2023 Theorem 4.2.1. Also read Bonnafé–Rouquier §§4.1 and 11.3. The changed portions of sampled §§3.1–3.3 and 3.8 and the affected §3.10 were checked; the other sample targets remain outside this incremental change.
- Pinned declarations opened: `Submodule.smithNormalForm`, `Mathlib/LinearAlgebra/FreeModule/PID.lean:507`; `DerivedCategory`, `Mathlib/Algebra/Homology/DerivedCategory/Basic.lean:88`; `LocalizedModule`, `Mathlib/Algebra/Module/LocalizedModule/Basic.lean:88`; `MonoidAlgebra`, `Mathlib/Algebra/MonoidAlgebra/Defs.lean:76`. Neither library supplies the equivariant compact-support cohomology needed by the added headlines.
- Signatures: all 22 declarations were checked with `#check @name` on a copy. No type changed. The five omitted `Finite F` instances concern definitions that still make sense without finiteness; the finite-field theorem signatures retain it. No theorem was added or changed, so the previous padding assessment stands.
- Supplier citations: the twelve rows above resolve on main. SmoothRepresentationsOfLocalGroups §SR.6a.7 still receives its stated specialization from the broader §3.9; no reverse dependency was introduced.
- Record and scope: no existing layer or item was removed. The 26 existing-unit fingerprint transitions arise from opening material and conventions, leaving Layers 1–2 unchanged; the roadmap-wide `editorial` record is appropriate. `core = true`; no changes outside the three authorized folders and two record files.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Independent dependency check: `depcheck: 169 roadmaps, 955 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against 4dc9198b3802 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` and the signature probe both passed with 17 `sorry` warnings only. The only Lean edit is the module-docstring paragraph. The PR title and description accurately describe this revision and its repaired supplier contracts.
- Filed text: none found.

Overlap check: read FiniteReductiveGroups, IntegralRepresentationsOfGeneralLinearGroups, ReductiveGroups and RepresentationTheoryOfGroupsAndAlgebrasDictionary, including the relevant open scopes. ReductiveGroups owns general group realization and isogenies; ReductiveGroupsPartII owns the dual datum. DeligneLusztigTheory constructs the modular complexes and projectors; FiniteReductiveGroups excludes modular theory, and IntegralRepresentationsOfGeneralLinearGroups treats ordinary characters. The open dictionary's §2.1 defines duality and cites existence rather than developing its proof. No competing construction of the repaired results was found. The description states that the second of #3027 and #9352 to merge must merge main and retain both layers; #6810 merges cleanly.

Source independence: changed passages only: eight passages compared with three sources, no copied prose or reused source material found. BonnafeRouquier2003 supplies all three newly explicit result locators (§11.3, Remarks 9.3 and 11.3). No layer was added, removed or reordered in this increment; the previous independent-arrangement assessment stands.

Research link: Layer 3 is Bonnafé–Rouquier 2003 (Theorem A: Deligne–Lusztig complexes generate the perfect complexes; series idempotents) and Lanard 2018 (Prop. 2.1.2), used by Eteve 2023 (Thm 4.8.2) and Fu 2026 (Thm 4.7.6) to compute inertial Fargues–Scholze parameters of depth-zero representations. Rests on the README and the four texts read.

Scope: mainstream mathematics — Bonnafé–Rouquier, Publ. Math. IHÉS 97 (2003), and Lanard, Compos. Math. 154 (2018), state Layer 3's theorems (venues read in Fu's bibliography; texts read on arXiv). §3.10 makes precise the reduction used in Eteve §4.8.3 and Fu §1.1 and follows from §§3.6–3.7. No source is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Published-version numbering of Bonnafé–Rouquier and Lanard was not compared; the cited arXiv versions were read. The settled unavailable citations of unchanged Layers 1–2 were not reopened.

## Source issues

- **Misprint** in Eteve2023 at §4.2.1, printed p. 131: the source says the projected restriction is obtained by taking the character summand of itself; it should be the character summand of the unprojected restriction; affects nothing.

## For the human reviewers

- Licence: Eteve's thesis (HAL tel-04323431) and Fu's preprint (arXiv 2610.16445v1) are not journal publications; Layer 3 cites them for conventions, notation and the application. The thesis link now points to HAL.
