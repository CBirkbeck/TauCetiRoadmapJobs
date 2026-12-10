# Review of LocallyAnalyticDistributions (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `e63e000`. I checked the three units added at the end of §0.0 (lattice barrelledness and how it compares with Mathlib's `BarrelledSpace`, Banach–Steinhaus for lattice-barrelled sources, and exactness of the compact-type completed tensor) and the two added list lines statement by statement. I recomputed every Check, resolved the AdicSpacesPartII §R0.18 citation on main, and opened the Mathlib and Tau Ceti declarations they name at the pins. There is no finding. The verdict is accepted, with one small correction (a Check points to the wrong Checks) and one format note (a source for the barrelled units), neither blocking. The new Banach–Steinhaus unit is the general form of PadicDifferentialEquationsAndRigidCohomology §RD.5.40(a). That roadmap comes later in the merge order, so it is the one that should cite this unit, as the description says. Nothing is left for a human to decide.

## C01 — The third Check of *Banach–Steinhaus for barrelled spaces* points to "the preceding Checks" for K^(I), but those Checks do not contain it

A reader who follows the pointer finds the two Checks just above, about K and about finitely supported sequences, and no K^(I). The space K^(I) with every lattice open is set up in the second Check of *Barrelled spaces* (`TauCetiRoadmap/LocallyAnalyticDistributions/README.md`, line 217). The sentence is at line 234: "On the barrelled space K^(I) of the preceding Checks". Writing "of the second Check of *Barrelled spaces*" would say where the space is.

## N01 — The *Barrelled spaces* and *Banach–Steinhaus* units could cite their standard source

Both units say "Source: derived". The definition (every closed lattice is open), the theorem, and the Baire and final-topology examples are in Schneider's notes, §6. There they are the definition before Proposition 6.15, Proposition 6.15 itself (pp. 39–40) and Examples 1)–3) (p. 40). LocallyAnalyticRepresentationsOfLocalGroups already cites "Schneider, §6" for this contract, so that locator could be added to each unit's source sentence.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Barrelled: gauge, `{p_M<1}⊆M⊆{p_M≤1}` | K=ℚ_p, M=pℤ_p | p_M(x)=p·\|x\|; {p_M<1}=p²ℤ_p⊆M; {p_M≤1}=pℤ_p=M | Pass | none |
| (i) closed M ⇒ p_M lsc, discrete case | ℚ_p, M=ℤ_p, x=1, c=1/2 | \|a\|=1/p; outside pℤ_p, p_M≥1>1/2 | Pass | none |
| (i) same, dense case | ℂ_2, M=O, x=1, c=1/2 | \|a\|=2^(−1/2)≈0.71; outside aM, p_M≥0.71>1/2 | Pass | none |
| (i) M open ⇔ p_M continuous | lattice {\|x_n\|≤\|p\|^n} on finitely supported c₀ | p_M(p^m e_n)=p^(n−m), unbounded on ball radius p^(−m); M not open | Pass | none |
| (i) {q≤1} closed lattice needs ultrametric q | q=Σ\|x_i\| on K^(2) | e_1, e_2 ∈ {q≤1}, e_1+e_2 has q=2: not a submodule | Pass (hypothesis needed) | none |
| (ii) `BarrelledSpace` ⇒ barrelled | c₀(ℕ,ℚ_p), unit ball | Baire; closed lattice = ball, open | Pass | none |
| (iii) countable limit keeps `BarrelledSpace` | K^(ℕ)=lim K^n at p=2, q=Σ\|x_i\| | M_n=2^n·ℤ_2 e_n; q≤Σ2^(−n)≤2 on Σ M_n | Pass | none |
| (iv) / Check 2: K^(I), I uncountable | lattice with c_i e_i, N+1 indices with \|c_i\|≥1/N | q≥(N+1)/N>1; lsc at e_1+e_2: q(x+y)≥2 | Pass | none |
| Check 1: gauge of O_K | ℚ_p, x=p | inf{\|a\| : p∈aℤ_p}=1/p=\|p\| | Pass | none |
| Check 3: Baire | ℚ_p, M=ℤ_p | ℚ_p=⋃ p^(−n)ℤ_p; M open | Pass | none |
| Check 4: non-barrelled normed space | c=p, m=2 | p²e_n∈M iff n≤2; p²e_5 in ball, not in M | Pass | none |
| Banach–Steinhaus, lattice form | E=K^(I), F=K, coordinate maps; ι=∅ | ⋂f_i^(−1)(O_K)={\|x_i\|≤1 ∀i}, a lattice, open; empty ι gives E | Pass | none |
| BS: lattice bounded ⇔ `IsVonNBounded` | F=ℚ_p, S=ℤ_p and S=ℚ_p | ℤ_p⊆1·ℤ_p, bounded both ways; ℚ_p⊄aℤ_p, unbounded both ways | Pass | none |
| BS: `PolynormableSpace.banach_steinhaus` interface | Barrelled.lean in the pinned Mathlib | hypothesis pointwise `IsVonNBounded`; conclusion `UniformEquicontinuous`; needs `BarrelledSpace` | Matches README | none |
| BS Check 1 | c=p on ℚ_p | \|p^n x\|≤\|x\|; \|p^(−n)·1\|=p^n→∞ | Pass | none |
| BS Check 2 | c=p, finitely supported c₀ | f_n(e_3)=0 for n≠3; \|f_n(e_n)\|=p^n, ‖e_n‖=1 | Pass | none |
| BS Check 3 | K^(I) | every lattice open, so every intersection lattice open | Pass | C01 (pointer) |
| Exactness (a), functoriality | f=g=id; f=0; f_1+f_2 | id⊗̂id=id; 0⊗̂g=0; additive on x⊗y | Pass | none |
| Exactness (b), stage construction | B=K^(ℕ), stages K^n, A=Ke_1 | A_n=K=B_n∩A_(n+1); C_n=K^(n−1), injective transitions; kernel Ke_1 closed | Pass | none |
| (b) using §R0.18 (b), (c) | f=q_n, X=K; f injective | ker q_n=A_n; ker(f⊗̂X)≅0⊗̂X=0 gives injective transitions | Pass | none |
| Exactness Checks 1–3 | V=K; V=K^(ℕ), split K→K²→K; V=0 | original sequence; (K^(ℕ))² projection kernel = image; all zero | Pass | none |
| Exactness Check 4 | c₀₀⊂c₀ | algebraic quotient nonzero, separated quotient 0 | Pass | none |
| Downstream consumer line | LocallyAnalyticRepresentationsOfLocalGroups, main and #4856 | barrelled gap cited in §§0.2, 0.3, 0.5; tensor gap in §§0.9, 1.5 | Pass | none |
| AdicSpacesPartII contract sentence | §R0.18 on main | unit exists; any complete nontrivially valued K; (a)–(c) as described | Pass | none |
| Headline `naHahnBanach` (unchanged) | U=0 | ℓ=0, ℓ′=0, norms 0=0 | Pass | none |
| Headline `naFrechet_openMapping` (unchanged) | f=id on K | open map | Pass | none |
| Headline spectral convergence (unchanged) | n=0, P=1 | `resultant_zero_left_deg`: 1^N=1 and 1^0=1; difference 0, Gauss norm 0 | Pass | none |
| Headline `tateAlgebra_isCompactOperator` (unchanged) | d=0 | Tate algebra K, finite rank, compact | Pass | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Exactness of the compact-type completed tensor* | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) (b), (c) | yes, main, "R0.18 supporting results" | yes: kernel comparison is a topological isomorphism; strictness of f⊗̂X; complete nontrivially valued K | stated with X on the right; used on the left by symmetry |
| Exact supplier contracts, From AdicSpacesPartII | same unit | yes | yes | sentence accurate |
| §0.0 opening text, *Locally convex limits*, *Projective tensor and separated completion* | PadicLocalLanglandsForGL2Qp §0.1 | yes, main, "0.1 Locally analytic functions, distributions and Banach duality"; this pull request adds only §6.12 there | yes: locally convex inductive and projective limits, the completed projective tensor comparison and compact-type/nuclear duality, for complete discretely valued L over finite F/ℚ_p | untouched lines; the cited domain matches §0.0's "complete and discretely valued over a finite extension of Q_p"; the new units do not cite it |

- Previous review: accepted, no open finding; its four earlier items concern text this change leaves untouched.
- Scope: 57 lines, all in the folder's README; one old line is kept, with a sentence appended; `Suggested.lean` is unchanged; no change outside the folders the pull request names. The seeded sample lies outside the changed and affected passages.
- Library: Mathlib `BarrelledSpace`, `BaireSpace.instBarrelledSpace`, `WithSeminorms.banach_steinhaus`, `PolynormableSpace.banach_steinhaus` (`Mathlib/Analysis/LocallyConvex/Barrelled.lean`), `PolynormableSpace` (`.../WithSeminorms.lean`), `Seminorm.continuous'` (`Mathlib/Analysis/Normed/Module/Seminorm/Basic.lean`); Tau Ceti `TauCeti.latticeGauge`, `latticeGaugeSeminorm`, `isNonarchimedean_latticeGauge`, `mem_of_latticeGauge_lt_one`, `latticeGauge_le_one` (`TauCeti/Analysis/LocallyConvex/LatticeGauge/Basic.lean`). All are present at the pins. Tau Ceti's `Analysis/LocallyConvex/Barrelled.lean` treats Mathlib's notion only, so it is no duplicate.
- Citations: AdicSpacesPartII §R0.18 resolved on main; the consumer's section numbers match on main and at #4856. Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. Direct elaboration of `Suggested.lean` gives four `sorry` warnings only, exit 0. The 8 elaborated signatures were compared with the README (file unchanged), and no binder is lost.
- Downstream-use check: not run, since this is a review of the change; the headline statements are unchanged.
- Overlap check: read LocallyAnalyticRepresentationsOfLocalGroups (main, #4856), PadicDifferentialEquationsAndRigidCohomology (main, #4172), QuaternionicModularForms (#4628), CompactOperators, PadicFunctionalAnalysis and RestrictedPowerSeries. This roadmap owns Banach–Steinhaus for lattice-barrelled spaces: it is earlier in the order and works over any complete K. PadicDifferentialEquationsAndRigidCohomology §RD.5.40(a) states the spherically complete, discretely valued case, and should cite this roadmap there. Compact-type tensor exactness and lattice barrelledness are owned here. PadicFunctionalAnalysis's Tate-ring Banach–Steinhaus and Banach scalar-extension exactness are different objects. Nothing else is shared.
- Source independence: changed passages only; 5 passages compared with 1 source (Schneider's notes §6, pp. 39–41). Nothing is shared beyond the forced definition "every closed lattice … is open". The changed passages add no locator, so the largest share stays Colmez, 27 of 176 citation groups. No layer is added, removed or reordered.
- Research link: the roadmap supplies the distribution analysis used for non-ordinary p-adic L-functions (Loeffler, arXiv:1304.4042; Colmez 2010; Pollack–Stevens 2011), Schneider–Teitelbaum's p-adic Fourier theory (2001) and eigenvarieties (Coleman 1997; Buzzard 2006; Urban 2011). The new units serve locally analytic representations (Schneider–Teitelbaum; Emerton's memoir, 2017). This rests on the README summary and its References.

## Not verifiable

- none: the changed passages cite no locator. Schneider's notes §6 were read in the author's lecture notes.

## Source issues

- none

## For the human reviewers

- none
