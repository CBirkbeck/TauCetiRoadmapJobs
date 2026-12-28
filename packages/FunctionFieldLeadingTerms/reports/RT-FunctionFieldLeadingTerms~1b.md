<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48368#issuecomment-8146233663 -->
Red team round 1 pass b (claude) of 5469cc1

Verdict: needs_changes

**Source independence:** 8 passages compared with 2 sources, none shared; largest share OAI26lib, 25 of 27 locator groups; contents compared with the folder structure of OAI26lib: independent.

**Research link:** Layers 4 and 5 give rationality (the cohomological Euler product, as DeligneWeightsAndPurity §1.10 states it) and the `ℓ`-adic leading-term reading of the incomplete L-function behind the Birch–Swinnerton-Dyer formula over function fields of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, Theorem 1.2 and Lemma 13.12; README Provenance and OAI26TCD pp. 2, 70.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the classes of rationality, cells and the twisted length test, carried by github.com/openai/math (lean/OAI, FunctionFieldBSD), not refereed. Field: arithmetic geometry. No author of a source matches the pull request's author. The lowest rung (1.1–1.4, 3.10) stands directly on the pins.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.25(d) rests on two statements that no section it cites provides: compact support on a curve as a fibre over the henselian local fields, and the passage from equal absolute Galois groups to equal étale cohomology.

   Section 2.25(d) is marked T1, which the Conventions define as complete from the cited sections with each step written out, and 2.7(d) (present), 2.7(f) (iii)–(v), 4.15(b) and 5.20 rest on it. An implementer who follows its `*Needs:*` line cannot close two of its steps.

   First, the route (README line 759) says that compact support on the open curve `𝕋_k̄` "is the fibre of the same restriction to the henselian local fields at the two missing points (excision, EtaleCohomologyFoundations §0.7, with §F.2.5)". I opened both sections on main. §0.7 gives the localisation triangles `i_*i^!K → K → Rj_*j^*K` and `j_!j^*K → K → i_*i^*K`, excision and their naturality; §F.2.5 defines `RΓc` and its computation on a compactification. Neither identifies `RΓ(Z, i^*Rj_*F)` with `⊕_v RΓ(Spec K^h_v, F)`: that needs the comparison of the stalk of `Rj_*F` at a closed point with the cohomology of the punctured henselian local scheme. The statement exists, with exactly that extra input: it is the section *Compact support on a curve as a fibre over the henselian local fields* that the AbelianDualityOnTori package adds at the end of EtaleCohomologyFoundations Layer EC.5 (stated for every field `k`, a proper `X`, closed points with discrete valuation rings and a sheaf with torsion stalks; its sketch cites SchemeAndStackFoundations §§2.11 and 2.15 beside §§0.7 and F.2.5). AbelianDualityOnTori §1.13, which 2.25 does cite, uses that section in its step 3, but states its own result over `𝔽_p` only, so over `k_p` the input has to be cited itself. The route of the bridge class in 2.7 (line 633) names this addition in prose, and the `*Needs:*` line of 2.7 does not list it either.

   Second, the route (line 763) passes from "the two have the same absolute Galois group" to "the étale cohomology of the torsion sheaf `B_v` … is that of the henselian local field". DefectOfValuedFields §4.1, the only section cited there, gives the Galois groups; the step to cohomology is SchemeAndStackFoundations §2.15 (`etale_galois_comparison`: étale cohomology of a field is continuous cohomology of its absolute Galois group), which step 4 of AbelianDualityOnTori §1.13 cites and 2.25 does not. The supplier paragraph for SchemeAndStackFoundations lists §§2.1 and 2.11 only.

   The smallest repair: in the route of 2.25(d) replace "(excision, EtaleCohomologyFoundations §0.7, with §F.2.5)" by a citation of EtaleCohomologyFoundations Layer EC.5 (its section on compact support on a curve as a fibre over the henselian local fields, which AbelianDualityOnTori adds), applied with `k = k_p`, `X = ℙ¹` and the two ends; cite SchemeAndStackFoundations §2.15 at the step from Galois groups to cohomology; and add both to the `*Needs:*` lines of 2.25 and 2.7, to the Dependencies paragraph of Layer 2 and to the two supplier paragraphs. I checked the instance: the added section's hypotheses (any field, `X` proper, the removed closed points have discrete valuation rings, torsion stalks) hold for `ℙ¹` over `k_p`, the points `0`, `∞` and `B_U` torsion, and §2.15 is stated for every field and every sheaf, so both cover the use over `k_p` with `E_v = L_p^g` or `k_p((X))`.

**Summary.** One finding (P2), on the citations of one route; two small corrections and one format note, none blocking. Every statement, Check and worked example I recomputed holds; the two theorems of `Suggested.lean` are true as typed; all 63 supplier citations of the `*Needs:*` lines resolve to sections that state what is used; the filed text is carried.

## C01 — The citations of NeronModelsAndHeights on the `*Needs:*` lines of 1.27, 1.5 and 2.25 are in a form the section check does not read, although that roadmap can now be read.

The Conventions (line 71) put the sections of six family roadmaps in parentheses after the name ("NeronModelsAndHeights (its section §1.1, clause (b))"). For five of them this is the only form that passes today. NeronModelsAndHeights, however, is now an open roadmap pull request (9780), and the section check passes over its three citations in silence: its first output line names only DivisorClassesOnSurfacesOverFiniteFieldsPartIII as read at an open head. On a copy with the three citations written `NeronModelsAndHeights §1.1` and `NeronModelsAndHeights §§1.1 and 2.2` (and one control id that does not exist), the check reads NeronModelsAndHeights at that head and reports the control alone. Nothing is wrong today: I resolved §1.1(a), (b) and §2.2(a) by hand, and the dependency check does take the edge from the Dependencies paragraphs (with the six family suppliers placed after this roadmap in a copy of the merge order, it prints a `moved:` line naming all six). Writing the three citations in the usual form lets the check follow that roadmap if it renumbers; the other five follow when their roadmaps are readable.

## C02 — Two entries of "Downstream consumers" do not match what the consumers' submitted designs say they use.

The design of FunctionFieldLeadingTermsPartIII lists, under its contract with this roadmap, §2.7(e) and §2.25 beside the items of the entry at README line 1581, which names neither. The design of FunctionFieldLeadingTermsPartIV lists §1.1(b), (c), §1.2, §1.3(a) and §1.5(b), while the entry at line 1587 also names 1.26, 2.7, 4.15 and 5.20 and omits 1.2. Both are submitted designs, not accepted text, so this is for the port: align the two entries with the consumers as they then stand.

## N01 — The Conventions call 1.3(b) a headline statement.

The bullet "Acceptance test" (line 133) says the Lean file states "the two headline statements" 3.22 and 1.3(b); the Summary's four headlines do not include 1.3(b), which is the last equality of the third (5.24(c)). The module docstring of `Suggested.lean` says it correctly; the bullet could say the same.

## Verified sound

Counts: 6 declarations of `Suggested.lean` read with their elaborated types; 26 numbered sections read in full, with the Conventions, Provenance, Scope and the supplier paragraphs (all 1864 lines); 62 Checks read, 57 recomputed and 5 compared with the suppliers' definitions only (the two of 1.27, the two of 4.12, the first of 5.18); 103 locators verified (100 declaration names in 34 files of OAI26lib by script against the cached files, with LFunctions/L.lean, Special.lean, Defs.lean, Padic.lean, LeadingCoefficient/Tests.lean and TwistTheory.lean read; three of OAI26TCD with their printed pages 2, 64 and 70); 63 supplier citations checked; 38 library names opened at the pins with their namespaces.

### Declarations of `Suggested.lean`

| declaration | context | compared with | instances and values | result |
|---|---|---|---|---|
| `Fraction` | `R` with `[CommRing R]`, no section variable | 1.1(a) | `(1, 1 − X)` over `ℚ`: both constant terms `1` | agrees |
| `Fraction.eval` | `K` with `[Field K]` | 1.1(a) | `(1, 1 − X)` at `1`: `1/0 = 0` in Lean, "read as `0`" in the README; at `2`: `−1` | agrees |
| `Fraction.IsLead` | `K` with `[Field K]` | 1.3(a) | `((1 − X)², 1 − 2X)`: `m = 2`, `n = 0`, `P = 1`, `Q(1) = −1`, lead `(2, −1)`; `(1, 1 − X)`: lead `(−1, 1)` | agrees |
| `Fraction.IsLead.valuation_eval_probe` | `[Fact ℓ.Prime]`, all binders in the signature | 1.3(b) | `(1 − 3X, 1)`, `ℓ = 2`: value `−2(1 + 3·2^(m−1))`, valuation `3` at `m = 1`, `1 = v₂(−2) + 0·m` for `m ≥ 2`; `(1 − X, 1)`: `v(−ℓ^m) = m = 0 + 1·m`; `r < 0`: `(1, 1 − X)` gives `−m` | true; "eventually" is needed |
| `ellLength` | no instance | Conventions | infinite `H`: `Nat.card = 0`, `padicValNat ℓ 0 = 0`; `S₃`: `1` at `ℓ = 2` and at `ℓ = 3` | agrees |
| `ellLength_twoTerm` | `[Fact ℓ.Prime]`, `Fintype`/`DecidableEq` on `ι`, `κ`; `m₀` before `d` | 3.22 | below | true; `m₀` depends on `F₁`, `F₂` only |

For `ellLength_twoTerm` I checked the statement independently of the README's route. With `φ = 1 − zF` on the complex `P = [P¹ → P²]` and `Q = P/φP` (termwise finite of lengths `v₁`, `v₂` once the determinants are nonzero), the long exact sequence of `φ` on `P/ℓ^n` gives `ker(φ | H¹_n) = H^(−1)` and `coker(φ | H²_n) = H^1` of `Q ⊗^L ℤ/ℓ^n`, which is `Q[1] ⊕ Q` as soon as `ℓ^n` kills `Q¹` and `Q²`; so the difference of lengths is `len ker(Q¹ → Q²) − len coker(Q¹ → Q²) = v₁ − v₂`. The condition on `n = m²` depends on `v_i ≤ C·m` only, hence on `F₁`, `F₂` and not on `d`. Instances: `d = 0`, sizes `(1, 0)`, `F₁ = (1)`: `m − 0 = m`. `d = id`, `F₁ = F₂`: `0 − 0 = 0`. `d = ℓ^j` of size one, `F₁ = F₂ = F`: kernel and cokernel are both `ℤ/ℓ^min(j, n)` with the same operator, `0 = 0`. `d = diag(ℓ^A, ℓ^N)`, `F₂ = 1 − [[0, 1], [0, 0]]`, `F₁ = d⁻¹F₂d` with `N − A ≥ n`, a `d` chosen after `m`: both kernels have length `min(A, m) + m` for `A ≤ m` and `2m` for `m < A ≤ n`, against `2m − 2m = 0`. Empty `ι`, `κ`: all terms `0`. The endomorphism `k` is determined by its intertwining hypothesis, the projection being onto.

No declaration is padding by the one-tactic test: neither theorem follows from one library lemma (the first needs the factorisation and a limit argument, the second the square argument of 3.10), and the three definitions are those the two statements need. No `lemma`, `set_option`, sorry'd data or `True` placeholder. The docstring's claims about the pins hold: Tau Ceti has extension by zero and sheaf cohomology on sites and compact supports only for topological spaces; Mathlib has `Scheme.EllAdicCohomology`; neither has compactly supported étale cohomology, Frobenius polynomials of fibres, or Euler products over closed points.

### Headline theorems

From the Summary: (1) rationality and independence of `ℓ` on every base (4.23); (2) the length of a twisted square (3.22); (3) the étale twisted length test (5.24); (4) the formal library's route (4.15(a), 5.20(b)). (2) is stated; (1), (3), (4) are named in the module docstring with the missing carriers, and I found none of them statable at the pins.

### Statements, with the values computed

| statement | instances tried | values on each side | result |
|---|---|---|---|
| 1.1(b), Newton's recurrence | `(1 + X, 1)`, `n = 1`; `(1, 1 − aX)` | `2s₂ = gh₁s₁ + gh₂s₀ = 1 − 1 = 0`; `gh_n = a^n`, and Tau Ceti's `signedLogDerivCoeff 1 = −a²` | holds; sign claim on Tau Ceti confirmed at its definition |
| 1.1(c), (d) | `(1 − X^p, 1)` over `𝔽_p` | all `gh_n = 0`, not cross-equal to `1` | hypothesis needed |
| 1.2 | swap matrix; `A = (a)`; nilpotent `2 × 2`; empty | `1 − X²`, `gh₂ = −2 = −tr(A²)`; `gh₁ = −a`; `1`, traces `0`; `1` | holds |
| 1.3(a)–(c) | the four Checks; `(c)` with `k = 0` | `(2, −1)` with value `2m`; `(0, −2)`; `a = −3`, valuation `1`; `(−1, 1)`; bound `v(R(c)) ≤ m` for large `m` | holds |
| 1.4 | `ℚ ⊂ ℚ₁₁`, roots of `X² − X − 1`; `𝔽_p ⊂ 𝔽_p(t)`, `(1 − tX^p, 1)` | `gh_n = −(α^n + β^n)`, `M = (1 − X − X², 1)`; all `gh_n = 0` and no `M` | holds; characteristic zero needed |
| 1.26 | `Spec 𝔽_p` with `E`; `Spec 𝔽_(p²)` | trace sum `α^(−n) + β^(−n)`, fraction `(1 − (a/p)X + X²/p)⁻¹`; `0` morphisms over `𝔽_p`, `2` over `𝔽_(p²)` | holds |
| 1.5 Check | `E × 𝕋_p`; `p = 2`, `y² + xy = x³ + x² + 1` | `gh_n = α^n + β^n − α^(−n) − β^(−n) = (p^n − 1)(α^n + β^n)/p^n`; values at `1`: `#E/p`, `#E`; two points, `a = 1`, `gh₁ = 1/2` | holds, lead `(0, 1/p)` |
| 2.6 Checks | `ℤ/4` at `n = 2`; `ℤ/4 ⊕ ℤ/2` at `n = 4`; `A ↦ A[ℓ]` on `0 → ℤ/ℓ → ℤ/ℓ² → ℤ/ℓ → 0` | `0`; `0`; image `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` with zero second map | holds |
| 2.7(d) (trace) | constant sheaf | `p^r − 1` points of trace `1`; `−1 + p^r` | sign holds |
| 2.7(g) chart condition | characteristic `3`, `R = ℤ/2`, disks `T ↦ X²` | orders `4` and `2` | holds |
| 2.8 | `p = 2`, `r = 1, 2` | `1` and `3` points on both sides | holds |
| 2.25(b), (c) | `Z = {1}`; `p = 2`, `Z = {1} ∪ {T² + T + 1 = 0}`; `Z = ∅`; `ℓ = p` | ranks `(1, 1)`, `d = 0`; ranks `(3, 3)`, `tr(φ | C₂) = 2`, `tr(φ² | C₂) = 12`, alternating trace `1`, `3`; `C₂ = 0` against `H²_c ≠ 0`; `C₁` infinite | holds; freeness argument `M[ℓ] = ℓ^(k−1)M` checked on `ℤ/ℓ ⊕ ℤ/ℓ²` (fails there, as it should) |
| 3.9 | `H_n = ℤ/ℓ` constant; `diag(1, 1 + ℓ^r)` | criterion fails (kernel `0`); traces `2`, `2 + ℓ^r` | holds |
| 3.10(a), (b) | `(ℓ)`; `(ℓ⁵)`, `n = 2`; the square `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id` | `1 = v(ℓ)`; `2 ≠ 5`, no cost `2`; `1 − 0 = 1 − 0` | holds; identity `u∘a = b∘v` rederived |
| 3.10(c) | `x ↦ x^p` on `𝔽_p⟦t⟧/t^n` | image contains `1`, not `t` | linearity needed |
| 3.22 | as for `ellLength_twoTerm` | as above | holds |
| 4.13 | `E × 𝕋_p`; `p = 2`, `a = 1`, `ℓ = 3` | `t = a/p`; `1/2 ≡ 2 mod 3` | geometric convention consistent with NeronModelsAndHeightsPartII §1.1 (trace `a/q`) |
| 4.14, 4.15 | `E × 𝕋_p`, `r = 1` | `(p − 1)a/p` on both sides; eigenvalues `α⁻¹, β⁻¹` on `H¹_c`, `β, α` on `H²_c` | holds |
| 4.23 | `Spec k`; `𝔸¹`; empty `X`; arithmetic convention | `(1 − (a/q)T + T²/q)⁻¹`; `(1 − aT + qT²)⁻¹`; `1`; `gh₁ = a ≠ a/q` | holds; variable `z = p^(1−s)` checked: `z^d/q_x = p^(−ds)` |
| 5.16 | `geo = ℤ` in degree `0`, then in degree `1` | value `m`, then `−m`; tame | holds |
| 5.17 | `ar = geo = ℤ`, `res = Φ = id` | `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0` | not good, as stated |
| 5.18(d) | `U = 0`, `L_v = D_v = ℤ` | `H¹(C) = ℤ²`, `tot` acyclic | `i ≥ 2` needed |
| 5.19 | `Y = ℚ_ℓ/ℤ_ℓ`; `Y = ℤ/ℓ^(2n)` | `H¹ = 0`; `H¹ = ℤ/ℓ^n` | holds |
| 5.20 | zero scheme; `(1 − X, 1)` | value `0`; value `m` | holds |
| 5.24 | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; `ℙ¹` | four points, `a = 0`; `1 + z²/3 = 4(1 + 2^(m−1) + 2^(2m−2))/3` and `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both of valuation `2` for `m ≥ 2`; value `0`; `H⁰_c ≠ 0` | holds; route step (4) (torsion-freeness of `P¹/im d⁰`) rederived |
| Conventions, `len_ℓ` | `A₃ → S₃ → C₂` | `0, 1, 1` at `2`; `1, 1, 0` at `3` | holds |

### Supplier citations of the `*Needs:*` lines

The six family suppliers were read as they are now: NeronModelsAndHeights on the board's main branch (its §1.1 agrees with its open roadmap pull request), and NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting and AbelianDualityOnTori at the heads of their open package submissions on the board; DivisorClassesOnSurfacesOverFiniteFieldsPartIII at the head of its open roadmap pull request; the others on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes | yes | the integral recurrence, every commutative ring |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26 | NeronModelsAndHeightsPartII (its section §1.1, clause (a)) | yes | yes | trace `a/q` for an elliptic curve |
| 1.26 | AbelianDualityAndLifting (its section §1.1, with the commutative groups and Cartesian arrows of its Conventions) | yes | yes | |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c), finitely many points in a finite local ring |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | windows, clause (c) |
| 1.27 | AbelianDualityAndLifting (its section §1.1, clauses (a3) and (b), with the Cartesian arrows of its Conventions) | yes | yes | dual pairs: the condition is on fibres |
| 1.27 | NeronModelsAndHeights (its sections §1.1, clause (b), and §2.2, clause (a)) | yes | yes | C01 |
| 1.5 | NeronModelsAndHeights (its section §1.1) | yes | yes | C01 |
| 1.5 | NeronModelsAndHeightsPartII (its section §1.1) | yes | yes | |
| 1.5 | AbelianDualityAndLifting (its section §1.1) | yes | yes | |
| 2.6 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes | yes | |
| 2.7 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes | yes | |
| 2.7 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | `φ = a⁻¹` |
| 2.7 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 1.13) | yes | yes | §1.13 over `𝔽_p`, as the route says |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes | yes | |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0 and F.3 | yes | yes | the added section of Layer EC.5 is named in the route only: R01 |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | clause (b), `d ≥ 1`, connected, affine |
| 2.7 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 2.7 | DefectOfValuedFields §4.1 | yes | yes | |
| 2.8 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | |
| 2.8 | EtaleCohomologyFoundations §F.10.1 | yes | yes | |
| 2.25 | NeronModelsAndHeights (its section §1.1, clause (b)) | yes | yes | C01 |
| 2.25 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | yes | yes | |
| 2.25 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (e)) | yes | yes | |
| 2.25 | AbelianDualityOnTori (its sections §§1.3 and 1.13) | yes | yes | |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6 and F.10.2 | yes | yes, except the henselian fibre | R01 |
| 2.25 | DefectOfValuedFields §4.1 | yes | yes, for the Galois groups | the step to cohomology: R01 |
| 3.9 | AbelianDualityOnTori (its section §1.2, clause (a)) | yes | yes | |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes | yes | remark |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes | yes | remark |
| 4.12 | AbelianDualityOnTori (its sections §§1.1, 1.3 and 2.7) | yes | yes | §1.3 (b)–(e), §2.7(b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (f)) | yes | yes | |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | |
| 4.13 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes | yes | (b)(iv) with `σ(x)^q = x`, and (d) |
| 4.13 | AbelianDualityAndLifting (its section §2.3, the clause on étale multiplication) | yes | yes | `n` invertible on the base |
| 4.13 | AbelianDualityOnTori (its sections §§1.3 and 2.7) | yes | yes | |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 4.14 | NeronModelsAndHeightsPartII (its section §1.6) | yes | yes | |
| 4.15 | FunctionFieldArithmetic §§5.1 and 5.7 | yes | yes | remark |
| 4.15 | NeronModelsAndHeightsPartII (its section §1.1) | yes | yes | |
| 4.15 | DeligneWeightsAndPurity §1.10 | yes | yes | the coefficient form and its descent |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5 and F.10.2b | yes | yes | remark |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10 and 1.10 | yes | yes | |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1 and F.10.2b | yes | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1 and A6.11 | yes | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ` |
| 4.23 | NeronModelsAndHeightsPartII (its sections §§1.1 and 1.6) | yes | yes | |
| 4.23 | AbelianDualityAndLifting (its section §1.1, clause (a3)) | yes | yes | |
| 5.16 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (a)) | yes | yes | |
| 5.17 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (a) and (c)) | yes | yes | the two cases of goodness |
| 5.18 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (c)–(i)) | yes | yes | |
| 5.19 | AbelianDualityOnTori (its section §2.7, clause (b)) | yes | yes | |
| 5.19 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | yes | yes | |
| 5.20 | AbelianDualityOnTori (its section §1.3) | yes | yes | clause (d) |
| 5.20 | NeronModelsAndHeightsPartII (its section §1.6) | yes | yes | |
| 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b and F.10.3 | yes | yes | |
| 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | |
| 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1 and A3.2 | yes | yes | |
| 5.24 | DeligneWeightsAndPurity §0.8 | yes | yes | |

### Library declarations

All 38 names I opened from the `*Needs:*` lines exist at the pins under the namespaces written: Mathlib `HasUniqueDiv`, `Matrix.charpolyRev`, `Matrix.eval_charpolyRev`, `RingHom.map_det`, `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`, `Padic.valuation_ratCast`, `AddCommGroup.zmodModule`, `CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints`, `CategoryTheory.GrothendieckTopology.Point.sheafFiber`, `AlgebraicGeometry.Scheme.pointSmallEtale`, `AlgebraicGeometry.Scheme.isConservativeFamilyOfPoints_pointSmallEtale'`, `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale`, `nonempty_sections_of_finite_inverse_system`, `surjective_of_mkQ_comp_surjective`, `Module.free_of_finite_type_torsion_free'`, `Module.finBasis`, `PadicInt.toZModPow`, `Submodule.smithNormalForm`, `Matrix.charpoly_inv` and the others; Tau Ceti `PowerSeries.xLogDeriv`, the four `PowerSeries.signedLogDerivCoeff_*`, `PowerSeries.eq_of_X_mul_derivative_eq_mul` (under `[HasUniqueDiv R]`, as 1.1(d) says), `Matrix.mul_coeff_charpolyRev_eq_neg_sum`, `Matrix.mk_trace_pow_succ_mul_charpolyRev`, `RingHom.fromSpecEquivOfRangeEq`, `AlgEquiv.fromSpecFixedFieldEquiv`, `TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow` (for `r ≠ 0`), `Matrix.length_quotient_span_range_eq_addVal_det`, the four `TauCeti.TateModule` names, `CategoryTheory.Sheaf.IsLocallyConstantIn` and `.exists_sheafFiber_iso`.

### Ownership and duplication

Searched the open roadmap pull requests and main for inversion cost, twisted length test, incomplete L-function, functors with an operator, `Fix(p, r)`, `IsL` and trace sums: no other owner. No open `Suggested.lean` declares a name in this namespace. The notions the filed text recalls from TransferToTheTorus (fractions, leads, trace sums, families over windows) are stated here as 1.1(a), 1.3(a), 1.26 and 1.27; TransferToTheTorus is a target on the board with no design, and the README lists it as a consumer.

### Dependency check

    depcheck: 161 roadmaps, 1052 edges, 0 problem(s)

No UPWARD or CYCLE line.

### Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864 at f01f9a3)
    sections: 0 finding(s) against 703fe0c9c547 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

### Policy

The pull request changes only this package's folder; `additions.json` is empty and no supplier gap is declared or left (no `gap:` token, no "must provide"). No pull-request number, process narrative, machine path or source line number in the README or the docstrings; every section has a locator and a `*Needs:*` line.

### Copyright, licences and scope

Wording: eight passages set beside their sources (the Provenance paragraph against OAI26TCD Theorem 1.2, Definition 13.5 and Lemma 13.12 with its proof, OAI26TCD lines 78–84, 3199–3203 and 3476–3500; 1.26(a), 1.5, 5.16 and 5.20(a) against the module docstrings and declarations of LFunctions/L.lean, Special.lean, LeadingCoefficient/Tests.lean and TwistTheory.lean). No shared run of words beyond formulas and names. Arrangement: the library's folders do not map onto the layers (IntegralCellularCohomology feeds Layers 2, 3, 4 and 5, LeadingCoefficient Layers 3 and 5, and Layer 1 joins LFunctions with DualAbelianFamily); the manuscript's sections play no part. Reuse: see the last section.

Source independence: 8 passages compared with 2 sources, none shared; largest share OAI26lib, 25 of 27 locator groups; contents compared with the folder structure of OAI26lib: independent.

Research link: Layers 4 and 5 give rationality (the cohomological Euler product, as DeligneWeightsAndPurity §1.10 states it) and the `ℓ`-adic leading-term reading of the incomplete L-function behind the Birch–Swinnerton-Dyer formula over function fields of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, Theorem 1.2 and Lemma 13.12; README Provenance and OAI26TCD pp. 2, 70.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for the classes of rationality, cells and the twisted length test, carried by github.com/openai/math (lean/OAI, FunctionFieldBSD), not refereed. Field: arithmetic geometry. No author of a source matches the pull request's author. The lowest rung (1.1–1.4, 3.10) stands directly on the pins.

Filed text: 21 sections compared, with the scope, statuses, owned-elsewhere and notation paragraphs; departures: none. The change of the route of the filed §7(e) (cells of a cut in 2.25 instead of EtaleCohomologyFoundations §F.10.4) is the row `corrected: F04` of the design's repair report, which I checked against that finding; the citations of TransferToTheTorus §1(a)–(c) are carried as sections of this roadmap, as the package's report records.

## Not verifiable

- The five family suppliers that are open package submissions on the board were read at their heads of today; a later repair of one of them can move a clause.
- The proofs of the formal library were not built; its statements were read as text.
- `Suggested.lean` was not elaborated in this pass; the elaborated types supplied with the package were compared with the README.
- The sense of "finite-model coefficient sheaf" in DeligneWeightsAndPurity §1.10 was read in that section only, which uses the word without defining it; 4.23(b) says which properties of `V_ℓA` it relies on.
- The refereed venues behind the suppliers' own sources (Deligne's Weil I for DeligneWeightsAndPurity §1.10) were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** `Fraction`, `Fraction.eval`, `Fraction.IsLead`, `IsLead.valuation_eval_probe` and `ellLength` in `Suggested.lean` agree in body and binder names with `PolyFrac`, `eval`, `IsLead` (LFunctions/Defs.lean), `IsLead.padic` (LFunctions/Padic.lean) and `len` (LeadingCoefficient/Length.lean) of github.com/openai/math, Apache-2.0.
- **Scope.** 3.22, 4.23 and 5.24 are general forms the package adds beside the library's statements; no refereed source is cited for 3.22 and 5.24, whose routes are written in full; 4.23 rests on DeligneWeightsAndPurity §1.10.
- **Order.** Five suppliers (NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting, AbelianDualityOnTori) exist only as board packages; the section check cannot read their citations until they reach the roadmap repository.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5469cc106ac3d6a6d2d1dcda4fa0d096bdb4e3f7", "job": "RT-FunctionFieldLeadingTerms~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
