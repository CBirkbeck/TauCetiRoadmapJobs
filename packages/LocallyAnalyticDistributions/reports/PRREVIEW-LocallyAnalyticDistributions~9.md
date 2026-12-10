# Review of LocallyAnalyticDistributions (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `e63e000`. I checked the three units added at the end of §0.0 (barrelled spaces in the lattice sense and their comparison with Mathlib's `BarrelledSpace`, Banach–Steinhaus for barrelled sources, exactness of the compact-type completed tensor), the added consumer line and the added supplier sentence: every statement, proof step and Check was recomputed, the AdicSpacesPartII §R0.18 citation was resolved on main, and the Mathlib and Tau Ceti declarations named were opened at the pins. No finding; accepted, with one small correction (a Check's pointer) and one format note (a source locator for two units), neither blocking. Nothing is left for a human to decide.

## C01 — The third Check of *Banach–Steinhaus for barrelled spaces* sends the reader to "the preceding Checks" for K^(I), and the Checks just before it do not contain that space

A reader following the pointer finds the two Checks directly above, on K and on the finitely supported sequences, and no K^(I). The space K^(I) with every lattice open is built in the second Check of *Barrelled spaces* (`TauCetiRoadmap/LocallyAnalyticDistributions/README.md`, line 217); the sentence at line 234 reads "On the barrelled space K^(I) of the preceding Checks". Writing "of the second Check of *Barrelled spaces*" names the place.

## N01 — *Barrelled spaces* and *Banach–Steinhaus for barrelled spaces* could carry the standard locator beside "derived"

Both units give "Source: derived". The definition (every closed lattice is open), the theorem and the Baire and inductive-limit examples are in Schneider's notes, §6: the definition before Proposition 6.15, Proposition 6.15 (pp. 39–40) and the Examples after Corollary 6.16 (p. 40). §0.0 already cites these notes, so the locator could be added to each source sentence.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Gauge sandwich `{p_M<1}⊆M⊆{p_M≤1}` | K=ℚ_p, M=pℤ_p | p_M(x)=p·\|x\|; {p_M<1}=p²ℤ_p; {p_M≤1}=pℤ_p=M | Pass | none |
| (i) closed M ⇒ p_M lower semicontinuous, discrete value group | ℚ_3, M=ℤ_3, x=1, c=1/2 | \|a\|=1/3; y∉3ℤ_3 gives p_M(y)≥1=p_M(x)>1/2; 3ℤ_3 closed | Pass | none |
| (i) same, dense value group | ℂ_p, M=O, x=1, c=1/2 | pick \|a\|∈(1/2,1); y∉aO gives p_M(y)≥\|a\|>1/2 since bM⊆aM for \|b\|≤\|a\| | Pass | none |
| (i) M open ⇔ p_M continuous | M={\|x_n\|≤\|c\|^n} on finitely supported sequences | p_M(c^m e_n)=\|c\|^(m−n), unbounded on the ball of radius \|c\|^m; M not open | Pass | none |
| (i) {q≤1} is a closed lattice: ultrametric needed | q=Σ\|x_i\| on K² | q(e_1)=q(e_2)=1, q(e_1+e_2)=2: not a submodule | Pass (hypothesis used) | none |
| (i) "barrelled ⇔ lower semicontinuous ultrametric seminorms continuous" | both directions | ⇒: q≤1 on the open lattice {q≤1}; ⇐: p_M lower semicontinuous, continuous, so {p_M<1}⊆M open | Pass | none |
| (ii) `BarrelledSpace K E` ⇒ barrelled; Baire | c₀(ℕ,ℚ_p); Mathlib class field | class quantifies over all `Seminorm`; gauge is one; instance needs `BaireSpace`, nontrivially normed field | Pass | none |
| (iii) inductive limits; countable case | K^(ℕ)=lim K^n, p=Σ\|x_i\|, 2-adic | M_n with p∘j_n≤2^(−n); on ΣM_n, p≤Σ2^(−n)=2; preimage contains M_n, open | Pass | none |
| (iv) and Check 2: K^(I), I uncountable | lattice L, c_i e_i∈L, N+1 indices with \|c_i\|≥1/N | sum has p≥(N+1)/N>1; at x, \|y_i\|<\|x_i\| gives \|x_i+y_i\|=\|x_i\|, p(x+y)≥p(x) | Pass: barrelled, not `BarrelledSpace` | none |
| Check 1 (K, gauge of O_K) | x=p in ℚ_p | 1∈aM gives a^(−1)O_K⊆M; inf{\|a\|: p∈aℤ_p}=1/p=\|p\| | Pass | none |
| Check 3 (Banach, Baire) | E=ℚ_p, M=ℤ_p | E=⋃c^(−n)M; some c^(−n)M has interior, so M open | Pass | none |
| Check 4 (non-barrelled) | c=p, m=2 | p²e_n∈M iff n≤2; p²e_5 in the ball of radius p^(−2), not in M; M closed by coordinates | Pass | none |
| Banach–Steinhaus, lattice form | coordinate maps K^(I)→K; ι=∅; f_n=c^n on K | ⋂f_i^(−1)(O_K)={\|x_i\|≤1}: submodule, closed, absorbing; ∅ gives E; c^n gives O_K | Pass | none |
| Lattice bounded ⇔ `Bornology.IsVonNBounded` | S=ℤ_p and S=ℚ_p in ℚ_p | ℤ_p⊆aℤ_p for \|a\|≥1, bounded both ways; ℚ_p⊄aℤ_p, unbounded both ways | Pass | none |
| `PolynormableSpace.banach_steinhaus` as described | declaration at the pin | hypothesis `∀ x, IsVonNBounded (range …)`; conclusion `UniformEquicontinuous`; needs `BarrelledSpace` on the source | Matches | none |
| Banach–Steinhaus Checks 1–2 | c=p | \|p^n x\|≤\|x\|; \|p^(−n)\|→∞; f_n(e_3)=0 for n≠3; \|f_n(e_n)\|=p^n with ‖e_n‖=1 | Pass | none |
| Banach–Steinhaus Check 3 | K^(I) | every lattice open, so every ⋂f_i^(−1)(N) open | Pass | C01 |
| Exactness (a) | f=g=id; f=0; composition | id⊗̂id fixes x⊗y, so is id by density; 0⊗̂g=0; (f′f)⊗̂(g′g) agrees on pure tensors | Pass | none |
| Exactness (b), stage construction | B=K^(ℕ), B_n=K^n, A=Ke_1 | A_n=Ke_1=B_n∩A_(n+1); C_n=K^(n−1), injective finite-rank transitions; lim C_n=B/A | Pass | none |
| (b), kernel and injectivity via §R0.18 (b), (c) | f=q_n; f injective | ker(q_n⊗̂X)=A_n⊗̂X; ker f=0 gives ker(f⊗̂X)=0; f⊗̂g=(f⊗̂id)(id⊗̂g) injective | Pass | none |
| (b), limit step | NACvx cokernel | colimit of cokernels is (V⊗̂B)/im(id⊗̂i) with quotient topology; Hausdorff target, so the image is the closed kernel | Pass | none |
| Exactness Checks 1–4 | V=K; V=K^(ℕ) with K→K²→K; V=0; c₀₀⊂c₀ | original sequence; split sequence of K^(ℕ); zeros; algebraic quotient ≠0, separated quotient 0 | Pass | none |
| Consumer line under *Downstream consumers* | LocallyAnalyticRepresentationsOfLocalGroups on main | barrelled contract used in its §§0.2, 0.3, 0.5; tensor contract in §§0.9, 1.5 | Pass | none |
| Headlines of `Suggested.lean` (unchanged) | elaboration | four `sorry` warnings, exit 0 | Pass | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Exactness of the compact-type completed tensor* | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) (b), (c) | yes, on main, under "R0.18 supporting results"; the pull request does not change that folder | yes: for K complete, nontrivially valued, ker(f)⊗̂X→ker(f⊗̂X) is a topological isomorphism and f⊗̂X is strict when f is | stated with X on the right; the unit transports it by symmetry and says so |
| §0.0 (the *Needs:* lines of the units the new ones rest on: *Locally convex limits*, *Projective tensor and separated completion*, and the unit just before the new ones) | PadicLocalLanglandsForGL2Qp §0.1 | yes, on main, "0.1 Locally analytic functions, distributions and Banach duality"; this pull request adds two units elsewhere in that README and leaves §0.1 as it is on main | yes: for L complete and discretely valued over a finite F/ℚ_p it develops the locally convex inductive and projective limits, compact-type/nuclear duality and the completed projective tensor comparison | untouched text, unchanged from main; the new units cite §0.0's units by title and add no citation of this roadmap; the tensor-exactness unit works over finite K/ℚ_p, inside §0.1's domain |
| Exact supplier contracts, *From TauCetiRoadmap.AdicSpacesPartII* | same unit | yes | yes | the added sentence describes it accurately |

- Previous review (same head): no finding; its small correction and its format note are raised again as C01 and N01, the text being unchanged.
- Scope: 56 added lines and one line with a sentence appended, all in the folder's README; no heading or layer removed or renamed; `Suggested.lean` unchanged; every change outside the folder lies in a folder the pull request names as its own. The seeded sample falls outside the changed and affected passages.
- Library, at the pins: Mathlib `BarrelledSpace`, `BaireSpace.instBarrelledSpace`, `PolynormableSpace.banach_steinhaus` (`Mathlib/Analysis/LocallyConvex/Barrelled.lean`), `PolynormableSpace` (`Mathlib/Analysis/LocallyConvex/WithSeminorms.lean`), `Seminorm.continuous'` (`Mathlib/Analysis/Normed/Module/Seminorm/Basic.lean`); Tau Ceti `latticeGauge`, `latticeGaugeSeminorm`, `isNonarchimedean_latticeGauge`, `mem_of_latticeGauge_lt_one`, `latticeGauge_le_one` (`TauCeti/Analysis/LocallyConvex/LatticeGauge/Basic.lean`). No Tau Ceti file states lattice barrelledness.
- In-folder citations: the six §0.0 units the new *Needs:* lines name exist under those titles and state what is used (NACvx cokernels as algebraic quotients, open lattices of an inductive limit, compact-type regularity over finite K/ℚ_p, the limit description of the compact-type tensor).
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning. The 8 elaborated signatures are those of main (file unchanged). The downstream-use check belongs to a full review and was not run.
- The pull request's text: its table row for this folder, the sentence on the false equivalence asked for by the consumer, the "supplied only in part" sentence on the tensor and the sentence on PadicDifferentialEquationsAndRigidCohomology §RD.5.40(a) all agree with the head.
- Overlap check: read LocallyAnalyticRepresentationsOfLocalGroups (main), PadicDifferentialEquationsAndRigidCohomology (this head), CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries, and LocallyConvexDuality for barrelledness. Lattice barrelledness, its Banach–Steinhaus and compact-type tensor exactness: owner LocallyAnalyticDistributions. PadicDifferentialEquationsAndRigidCohomology §RD.5.40(a), later in the order, states the spherically complete discretely valued case in this roadmap's category and can cite the unit; LocallyConvexDuality's barrelled spaces are the archimedean notion; PadicFunctionalAnalysis's Banach–Steinhaus is for Tate rings. Nothing else shared. The head of the open pull request for LocallyAnalyticRepresentationsOfLocalGroups was not among the files given and was not read.
- Source independence: changed passages only; 5 passages compared with 1 source (Schneider's notes §6, printed pp. 39–40: the definition, Proposition 6.15, the three Examples), none shared beyond the forced definition "every closed lattice is open"; the changed passages add no locator, so the largest share is unchanged; no layer added, removed or reordered, contents not compared.
- Research link: the roadmap supplies the distribution and Fredholm analysis behind p-adic L-functions and eigenvarieties (Colmez; Coleman 1997; Buzzard), and its §0.0 the functional analysis of locally analytic representation theory (Schneider–Teitelbaum; Emerton 2017), which the new units serve; this rests on the README's summary, its downstream consumers and its references.

## Not verifiable

- none: the changed passages cite no source locator; Schneider's notes §6 were read in the author's lecture notes.

## Source issues

- none

## For the human reviewers

- none
