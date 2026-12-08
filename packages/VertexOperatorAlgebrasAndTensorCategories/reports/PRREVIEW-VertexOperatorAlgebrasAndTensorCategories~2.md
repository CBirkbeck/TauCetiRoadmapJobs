# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #4691 at 731f47a)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired: Layer 5 now states Zhu's theorem with its hypotheses and its family of modules, and rigidity in 10.1 now rests on two new targets (genus-one traces of products of intertwining operators, then the Verlinde formula and the nonzero fusing coefficients), whose statements agree with Huang's papers at the cited theorems. There are five small corrections and two format notes, none blocking; they concern locators (7.2, 9.3, 10.3), an undefined term (modular tensor category) and one vague target (4.2b). Three points are left to the human reviewers: the relation to the Lean_VOA repository, the authorship statement, and Zhu's paper, which could not be read.

## C01 — The locators of 7.2 point at a definition and a corollary that do not construct the tensor product, and 9.3 has no locator

In 7.2 (lines 428–429) the source is "Huang, 0712.4109, Definition 2.5 and Corollary 3.9". Definition 2.5 is the definition of positive energy, and Corollary 3.9 says that a finitely generated lower-truncated generalized module is quasi-finite-dimensional. A reader who opens them finds neither the maximal compatible module nor the closure of the category under the product. Those are Theorem 4.5 and Corollary 4.6 of the same paper; the convergence and expansion conditions and the braided tensor category that 9.3 asks for are its Theorems 4.10 and 4.11. All of them assume positive energy (Proposition 4.1), so the nonnegatively graded generality stated in 7.2 and 9.3 rests on McRae, §2.3 with his Lemma 2.10, which the README cites only in 4.1.

The text would be right as: in 7.2, "Source: Huang, 0712.4109, Theorem 4.5 and Corollary 4.6 (positive energy); McRae, §2.3 and Lemma 2.10 for nonnegative grading"; in 9.3, "Source: Huang, 0712.4109, Theorems 4.10–4.11; McRae, §2.3".

## C02 — "§2 display s-form-3" in 10.3 is not a locator a reader can find, and the identity it names is proved in another paper

In 10.3 (line 537) the source for `S_ab = S_00 H_ab` is "Huang, math/0502533v2, §2 display s-form-3". No display of the paper carries that name; the identity is equation (2.2) there, and the paper quotes it without proof as a consequence of the Verlinde paper. Its derivation is equation (5.15) of math/0406291v3, inside the proof of Theorem 5.6, from (5.7), (5.11) and (5.14). The list of 10.0b (Proposition 5.1, Theorem 5.2, Corollary 5.4, Theorem 5.5) stops before it.

Write "equation (2.2)" in 10.3, and add "equation (5.15)" to the source line of 10.0b or of 10.3, so that the comparison of the analytic and the categorical S has a provider.

## C03 — "Modular tensor category" is used as the name of the end theorem and defined nowhere

The Summary and 10.3 ask for "the intrinsic modular tensor category" and "categorical nondegeneracy", but neither the README nor a supplier says which notion is meant. The pinned Tau Ceti has `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`) and no modular category; PivotalSpherical defines none; QuantumGroupsAtRootsOfUnity lists modular data among what it excludes. An implementer must choose between invertibility of the Hopf-link matrix and triviality of the symmetric centre, which agree for these categories but are different statements to formalise.

One sentence in 10.3 settles it, in the form the source uses (Huang, math/0502533v2, §4, the paragraph before Theorem 4.1): a semisimple ribbon category with finitely many simple objects up to isomorphism whose matrix of traces of the double braiding on pairs of simple objects is invertible. This roadmap would then own that definition until a categorical roadmap does.

## C04 — Target 4.2b does not say what is to be proved

"Prove the complete-reducibility/rationality comparisons actually used and the higher-Zhu semisimple characterization with all n conditions" (lines 307–308) names no hypothesis and no conclusion, while 5.2 relies on it for the semisimplicity of `A(V)`. The two statements at the cited locators are: if every admissible V-module is completely reducible, then every `A_n(V)` is a finite-dimensional semisimple algebra (Dong–Li–Mason, Theorem 4.10(a)); and if every `A_n(V)` is finite-dimensional and semisimple, then every admissible V-module is completely reducible (Theorem 4.11). Stating these two, and saying that "ℕ-gradable weak module" in 5.2 and the headline is the admissible module of 1.1, makes the step in 5.2 checkable.

## C05 — Many targets still carry no locator, and several entries of the References are attached to no claim

The previous review's point on locators is repaired for 1.5, 2.4, 3.4, 4.1, 4.2b, 5.2–5.4, 6.2, 8.2, 9.1–9.2 and 10.0–10.3. Still without a locator: 2.1–2.3 and 3.1–3.3 (Zhu's algebra, its action on the bottom level and the correspondence), 1.3 and 1.6 (contragredients and intertwining operators of Frenkel–Huang–Lepowsky), 4.0, 4.2a, 4.3, 5.1, 7.3, 8.3 and 10.2. For 10.2 the statement is Huang, math/0502533v2, Theorem 4.1 (the twist `e^(2πiL(0))` makes the rigid braided category ribbon). Conversely the References give locators that no layer uses: Gaberdiel–Neitzke Proposition 8 and Theorem 11, HLZ II Definition 3.10, HLZ VII §11, McRae Definition 2.4, Miyamoto Lemma 2.4 and Theorems 2.5/2.7, Barron–Vander Werf–Yang Proposition 3.9, Huang's Theorem 1.1. Placing each at the claim it supports (for instance Definition 3.10 in 1.6, Lemma 2.4 and Theorem 2.7 in 4.1) would close both lists.

## N01 — The Check of 5.3 names no instance

"C₂-cofiniteness without semisimplicity does not imply that ordinary traces span an SL₂(ℤ)-stable space" would test something if it named a vertex operator algebra and the function that leaves the span, with a locator.

## N02 — The module docstring of `Suggested.lean` says it "records its headline acceptance targets" while the file states none

A sentence saying plainly that no headline theorem is statable at the pins, before the list of what each layer lacks, would match the file.

## Previous findings

- R01 (Layer 5 without hypotheses): repaired. 5.2 now reads "Let V be nonnegatively graded and C₂-cofinite, and assume every ℕ-gradable weak V-module is completely reducible", names the finite family of irreducible ordinary modules, and 5.3 states stability of the span under the weight-k slash action for `v ∈ V_[k]`; a negative-control Check follows.
- R02 (rigidity before Verlinde): repaired. 10.0a and 10.0b are new targets with locators, and 10.1 says "Use the nonzero fusing coefficients proved in 10.0b".
- C01 (locators): partly repaired, see C05. C02 (Miyamoto's theorem numbers): repaired, "Theorem 5.8, Proposition 5.9 and Corollary 5.10". C03 (2.4 restricted to nonnegative grading): repaired, "general integer-graded conformal VOAs of 0.1". C04 (Heisenberg level): repaired, "all-level rank-one Heisenberg". C05 (8.2 hypotheses): repaired, the two cases of HLZ VIII Remark 12.3 are stated. C06 (docstring on the supplier's carrier): repaired.
- N01 (namespaces): repaired. N02 (time-bound wording): repaired. N03 (Check for the Zhu products): added after 2.1.
- The question on the symmetric finite algebra: answered in 5.4 ("A_n(V) itself is not assumed symmetric"; Miyamoto's Theorem 3.10 needs only a symmetric linear function).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Check of 2.1 (sampled) | v = 1, u homogeneous | `Y(u,z)1 = Σ_(k≥0) u_(−k−1)1 z^k`; `u*1` = constant term = u; `u∘1` = z¹-term = `u_(−2)1 + wt(u)u`; exponent `wt−1` gives `L(−1)u + (wt−1)u` | true, and separates the two wrong variants | none |
| Check of 4.0 (sampled) | commutative B, T = 0 | `a_(−1)b = ab`, other modes 0; `C₂ = 0`; quotient B; bracket `a_(0)b = 0` | true | none |
| Check of 5.3 (sampled) | against Miyamoto §1, Theorem 5.8 | Zhu needs `A(V)` semisimple; ordinary characters stable only "if there is no logarithmic module" | true as a non-implication; no instance named | N01 |
| 5.2–5.3 Zhu modularity | hypotheses against Miyamoto §1 | Zhu: `A(V)` semisimple and C₂-cofinite; README: rational and C₂-cofinite, with DLM 4.10(a) giving semisimplicity | hypotheses sufficient | C04 |
| 5.4 symmetric functional | Miyamoto Prop 4.4, Lemma 5.7 | Prop 4.4: `S(v,τ) ∈ q^(n+1)ℂ[[q]]` on `O_n(V)`, so the n-th coefficient kills `O_n`; Lemma 5.7 prints `O_(n+1)` | README's `O_n` is the right one | source issue |
| 10.0a intertwiner traces | math/0303049v4 Thms 4.1, 7.2, 7.3 | region `1 > |q_z1| > … > |q_τ| > 0`; hypotheses of 7.2: `V_(n)=0` for n<0, `V_(0)=ℂ1`, rational, C₂-cofinite | agree | none |
| 10.0b Verlinde formula | math/0406291v3 (5.5), (5.6), Prop 5.1 | Huang: `N = Σ S S S′/S_e` with `(S⁻¹) = S′`; README: `Σ_d S_ad S_bd (S⁻¹)_dc / S_0d`; `S_e^a ≠ 0`; `F ≠ 0` | agree | none |
| 10.1 rigidity | math/0502533v2 Thm 3.8, Prop 3.7 | `e_a = F_a⁻¹ ê_a`, needs `F_a ≠ 0`; four triangle composites are identities | agree | none |
| 10.3 `S_ab = S_00 H_ab` | math/0502533v2 Thm 4.5, (2.2) | trace of double braiding = `(B^(−1))²/(F_a F_b) = S_ab/S_ee` | agree; locator not printed | C02 |
| Headline: Huang's theorem | math/0502533v2 Thm 4.6; math/0406291v3 §1 | simple; `V_(n)=0` n<0, `V_(0)=ℂ1`, `V′ ≅ V`; ℕ-gradable weak modules completely reducible; C₂-cofinite | hypotheses agree with the Summary | C03 |
| Headline: HLZ theorem (9.1–9.2) | HLZ VIII Assumptions 12.1–12.2, Thm 12.15 | `V ∈ C`; expansion condition; triple product convergent with regular singular points | agree | none |
| Headline: C₂ category (7.2, 9.3) | 0712.4109 Prop 4.1, Thms 4.5, 4.10, 4.11; McRae §2.3 | Huang: positive energy and C₂; McRae: ℕ-graded via `C₂⁰`-cofiniteness | supported; locators misplaced | C01 |
| 8.2 two convergence cases | HLZ VIII Remark 12.3; HLZ VII Thm 11.8 | case 1: C₁-cofinite and quasi-finite-dimensional; case 2: in `M_sg`, semisimple, finitely many irreducibles, C₁-cofinite | agree, no third condition | none |
| 1.5 local-system vertex algebra | Li Thm 3.2.10, Cor 3.2.11 | module axioms hold "except the existence of d"; ⟨S⟩ generated by S and the identity field | agree with "no extra translation on M" | none |
| 2.4, 4.2b higher Zhu | DLM (2.1), (2.2), Thms 2.3, 4.10, 4.11 | exponent `wt u + n`, `z^(2n+2)`, `z^(n+m+1)`; 4.10(a) rational ⇒ `A_n` semisimple; 4.11 converse | agree; 4.2b unstated | C04 |
| Worked example, `V = ℂ1` | n arbitrary | `1∘_n 1` = coefficient of `z^(2n+1)` in `(1+z)^n` = 0; `(L(−1)+L(0))1 = 0`; `1*_n 1 = 1`; `A_n = ℂ` | true | none |
| 4.1 equivalence | McRae Prop 2.11, Def 2.4 | ℕ-graded, C₂-cofinite; grading restriction per coset `h + ℤ` | agree with 1.1 | none |
| Conventions, genus one | Mathlib at the pin | `normalizedDerivOfComplex F z = (2πi)⁻¹ · deriv`; `serreDerivative k F = D F − k/12·E₂·F` | agree | none |

- Downstream use: Huang's modular tensor category of ordinary modules, 8 clauses: hypotheses → Summary; finite semisimple category → 4.1, 4.2a, 4.3; product → 6.2–6.3; associativity and braiding → 8.2–8.3, 9.2 with K = 1; real weights → 5.5; rigidity → 10.0a, 10.0b, 10.1; ribbon → 10.2 and Tau Ceti `RibbonCategory`; modular → 10.3, the term itself undefined (C03).
- Downstream use: braided tensor category of grading-restricted generalized modules of an ℕ-graded C₂-cofinite V, 5 clauses: category and finite generation → 4.1; product → 1.7, 7.2; closure → 7.3; convergence and expansion → 8.2 first case; real weights and coherence → 5.5, 9.2–9.3.
- In Lean: no headline is statable at the pins (Mathlib has `HVertexOperator` and `VertexOperator`; Tau Ceti adds `VertexOperator.IsLocalOfOrder` and `VertexOperator.derivative`; neither has a vertex algebra, a conformal vector or a module carrier), so the docstring's reasons hold. The file has no declaration: the signature comparison and the one-tactic probe have nothing to act on.
- Source locators checked against the text: 52 in 16 texts (Li 2; DLM 6; Barron–Vander Werf–Yang 5; Miyamoto 10; McRae 3; Huang 2002: 7; 2003: 7; 2004: 4; 2005: 6; 2007: 2; HLZ II, III, VII, VIII: 9).
- Library declarations opened: `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative` (`Mathlib/NumberTheory/ModularForms/Derivative.lean`), `RibbonCategory` (`TauCeti/CategoryTheory/Monoidal/Braided/Ribbon.lean`), the declarations of `TauCeti/Algebra/Vertex/`.
- Cross-roadmap citations resolved on main: AffineLieAlgebras A6.1, A6.2, A8.1 (A8.1 states its mode functor for nonnegatively graded vertex algebras, as 3.0 says) and its `FormalVertexAxioms`; RepresentationTheory; PivotalSpherical; ModularFormsPartII.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`. Elaboration of `Suggested.lean`: no message. No file outside the folder is changed.
- Pull request text: title and description read against the head; no sentence is contradicted, and the description states that the pull request adds the roadmap.
- Overlap check: read AffineLieAlgebras, PivotalSpherical, QuantumGroupsAtRootsOfUnity, TannakianCategories (the three closest-roadmap lists are empty); formal vertex algebras, Fock and affine vacuum algebras are owned by AffineLieAlgebras and cited; QuantumGroupsAtRootsOfUnity excludes modular data and the comparison with affine Lie algebras; nothing shared.

Source independence: 11 passages compared with 11 sources, none shared beyond hypothesis lists and formulas; largest share Miyamoto math/0209101v2, 10 of about 57 locators; contents compared with Miyamoto: independent (its sections 3–5 enter only 5.4–5.5). Zhu's paper and the Lean_VOA repository were not read.

Research link: Layer 10 is Huang's theorem (2005) that modules of a rational C₂-cofinite VOA form a modular tensor category, through his Verlinde paper (2004); Layers 7–9 are Huang–Lepowsky–Zhang (2010–11) and Huang (2007), used by McRae (2021). Rests on the README's references and the texts read.

## Not verifiable

- Zhu, JAMS 9 (1996), §5: no legal copy could be read (the publisher's page refused the request); its hypotheses are taken from Miyamoto's account in his §1.
- Frenkel–Huang–Lepowsky, Mem. AMS 104; Anderson–Moore Proposition 3; Dong–Li–Mason (2000) Theorem 11.3: not read; the last two are known only through Miyamoto's use of them before his Corollary 5.10.
- Carnahan–Miyamoto, Lemma 3.3: known only through McRae §2.3.
- Ownership against open pull requests was checked by searching their READMEs for the objects (Zhu algebra, vertex operator algebra, intertwining operator, modular tensor category, C₂-cofinite, Verlinde).

## Source issues

- **Misprint** in Miyamoto math/0209101v2 at Lemma 5.7, p. 31: the source says the coefficient functional `C_(0,n)` vanishes on `O_(n+1)(V)`; it should be `O_n(V)`, as Proposition 4.4 gives and a function on `A_n(V)` needs; affects nothing.
- **Misprint** in Miyamoto math/0209101v2 at the statement of Corollaries 5.10 and 5.11 in §1, p. 5: the source says the effective central charge is `c − h_min`; it should be `c − 24h_min`, as in §5 before Corollary 5.11; affects nothing.

## For the human reviewers

- Licence: the README (Secondary provenance) and the description say the plan is based on the Popov–Rastelli Lean_VOA repository (Apache 2.0, pinned commit) and list its module names; the repository was not read, so the layers were not compared with its layout.
- Not tested: `Suggested.lean` has no declaration, so nothing could be compared with that repository's Lean statements.
- The description says the text was written by an AI model at the contributor's direction and that no human or expert mathematical review is claimed.
- Not tested: Zhu's paper, the source of 2.1–2.3, 3.1–3.3 and 5.2–5.3, could not be read; those statements were checked against Dong–Li–Mason and Miyamoto only.
