# Review of KhovanovArcAlgebras (pull request #3776 at edc333d)

**Verdict:** accepted

**Summary.** Accepted: every finding of the previous review is repaired, and a full recomputation of the statements, Checks and conventions (circle counts for `n ≤ 5`, the dual-number and `H²` Hochschild computations, the `K_{Λ(1,1)}` examples, the web-algebra degrees and shifts of Layer 7) found no false or unsupported statement. There are six small corrections and two format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — `circleCount_comm` holds by unfolding the definitions

In `Suggested.lean`, `circleCount_comm` closes with the single tactic `simp only [circleCount, circleGraph, or_comm]` (elaborated on a copy of the file), because the defining relation `a i = j ∨ b i = j` is symmetric in `a` and `b` up to `or_comm`. As a target it asks an implementer for nothing. The other six circle-count statements and the five Hochschild statements do not close with `simp`, `omega` or `infer_instance`. If it is kept as a sanity check on the definition, its docstring could say so; otherwise the README bullet of §1.1 already carries it.

## C02 — The shifted additive envelopes `Mat(b)` are constructed in EquivariantGlNLinkHomology §1.5, not in GlNLinkHomologyFunctoriality §1.1

§7.5 (line 1155), the "Owned elsewhere" paragraph (line 1246) and the supplier table (line 1318) give GlNLinkHomologyFunctoriality §§1.1–1.2 as the home of `Mat(b)` and of complexes over the disk categories. At its head, §1.1 of that roadmap says these are "all as constructed in EquivariantGlNLinkHomology §1.5", and its §1.2 is the strict DG model `Kom(b)`, which §7.5 does not use: the complex `⟦T⟧` it applies `Y` to is the cochain complex of EquivariantGlNLinkHomology §2.3 over `Mat(b)`. A reader following the citation is sent one roadmap too far downstream. Cite EquivariantGlNLinkHomology §1.5 for `Mat(b)` and its complexes (adding §1.5 to that supplier's row), and keep GlNLinkHomologyFunctoriality for §§7.1–7.2.

## C03 — The overview attributes the statements over `Λ_N` and the Morita invariance to Mackaay and Mackaay–Pan–Tubbenhauer

The overview (lines 46–48) closes its sentence on finite freeness, the graded symmetric Frobenius structure over `Λ_N` and Morita invariance under change of generating webs with "(Mackaay; Mackaay–Pan–Tubbenhauer)". Mackaay, Proposition 5.4, and Mackaay–Pan–Tubbenhauer, Theorem 3.9, prove the symmetric Frobenius property over `ℂ` for their specific families of webs; the Morita equivalences in both papers are with cyclotomic KLR algebras, not between web algebras for different generating families. §7.2 already says this correctly ("Over `ℂ` this is …") and gives its own route through Foams §2.8 for `Λ_N`. In the overview, either drop the parenthesis or write "over `ℂ`, for their families of webs, the Frobenius statement is due to …".

## C04 — The description's sentence on Keller's theorem drops three hypotheses

The description says "Keller's theorem that a graded algebra of finite global dimension with separable degree-zero part has Hochschild homology only in bidegree `(0,0)`". As written this fails for `k[x]` with `deg x = −2`: global dimension `1`, degree-zero part `k`, and `HH_1 = k[x] dx ≠ 0`. §6.5 and the summary block above it state the theorem with its hypotheses. The sentence should read "a finite-dimensional nonpositively graded algebra over a field, of finite global dimension and with separable degree-zero part, has Hochschild homology only in bidegree `(0,0)`".

## C05 — The cobordism graph of §2.2 has no vertices for the intermediate circles its saddles act on

§2.2 (lines 288–289) defines the cobordism graph with "vertices are the initial and final circles, and the saddles join them". In the Check of the same section (a split followed by the merge of the two new circles) both saddles involve the two intermediate circles, which are neither initial nor final, so the definition does not say what is joined and the numbers `p`, `q`, `s` of "a connected component" are not determined by it. The normal form theorem is unaffected. One wording that determines the object: the vertices are the circles of every stage, each saddle joins the circles it consumes to the circles it produces, each untouched circle is joined to its copy at the next stage, and `p`, `q`, `s` count the initial circles, final circles and saddles of a component.

## C06 — Khovanov's Proposition 2 and Lemma 1 are stated over `ℤ`; §2.5 states them only over a field

§2.5 (lines 408–411) cites Khovanov, Proposition 2 and Lemma 1, for graded rings whose degree-zero part is a finite product of copies of a field `k`. The source's Lemma 1 is for `R₀ ≅ ℤ^j`, and its Proposition 2 is for `Hⁿ` over `ℤ` (the same holds for Proposition 20, used in §5.5). The field statement is true by the same argument, so nothing is wrong, but a reader at the locator finds a different base ring, and the integral case the source proves is not a target. The statement could cover both (degree-zero part a finite product of copies of `ℤ` or of a field), or say that the field case is the source's argument with `ℤ` replaced by `k`.

## N01 — Loday is cited without a section or theorem number

§6.2 (line 820) and §6.5 (line 924) cite Loday's *Cyclic homology* for the relative normalized complex over a separable subalgebra and for Morita invariance by topic only; the References say so. A section or theorem number would let a reader find the two statements.

## N02 — The overview's sentence on infinite global dimension omits the field

Line 24, "For `n > 0`, `Hⁿ` itself has infinite global dimension", is stated in §2.5 over a field; the overview sentence could say "over a field".

## Earlier findings

- R01 (order-reversing involution, §1.3): repaired. Lines 188–190 now state rotation as order-preserving and `λ ↦ λ*` as order-reversing; the Check on `Λ(1,1)` records it.
- R02 (Gram matrix, §3.3): repaired. Lines 534–539 state the matrix unit at `(λ, λ)` with the degree argument; the Check gives `diag(0, 1)`.
- R03 (filtration shift, §3.4): repaired. Line 564 reads `V(μ){−cw(λ̲μ)}`.
- R04 (two definitions of `H_Λ`, §3.1): repaired. Lines 466–469 define `Λ°` by maximal defect; the Check on `Λ(2,1)` separates the two readings; the overview (line 22) agrees.
- R05 (indecomposability of `F(t)`, §5.1): repaired. Line 702 adds the hypothesis on idempotents, with the `ℤ × ℤ` Check.
- R06 (components of the circle graph, §1.1): repaired. Lines 121–123.
- R07 (graded base, §2.4): repaired. Lines 365–371 restrict the nonpositivity, degree-zero and parity clauses to bases in even nonpositive degrees; the Check gives `ℤ[h, h⁻¹]`.
- C01: partly. The rank declarations are gone; `circleCount_comm` remains (C01 above). C02–C05 and N01–N05: repaired.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §1.1–1.2 circle count; Lean `circleCount_*`, `exists_parity` | all pairs and triples, n = 0…5 (1, 1, 2, 5, 14, 42 matchings) | symmetric; c(a,a)=n; c=n iff a=b; triangle and parity hold (triples n≤4); c=n−1 iff flip; n=0: c=0=n | ✓ |
| §1.3 Bruhat order, involutions | Λ(1,1), Λ(2,2), Λ(2,1) | rotation fixes ∨∧, ∧∨; `*` swaps them; Λ(2,2): 6 weights, 2 closed; Λ°(2,1)={∨∨∧, ∨∧∨} | ✓ |
| §1.4 clockwise count | small circle; λ=∧∨, ∨∧ | cw 0 and 2 = r∓1 at r=1; cw=n−c+2x; #{μ ⊃ λ}=2^def: 1 and 2 | ✓ |
| §2.1 `A_{h,t}` (sampled) | basis 1, X | pairing [[0,1],[1,h]], det −1; dual basis X−h, 1; Δ(1)=1⊗X+X⊗1−h; Δ(X)=X⊗X+t; handle 2X−h; F₅, Prop. 5 read | ✓ |
| §2.2 normal form (sampled) | split then merge | χ=−s gives g=(2+2−1−1)/2=1; value 1↦2X, X↦0; graph definition unclear (C05) | ✓ |
| §2.3 `Hⁿ(A)` (sampled) | n=0…5; Y=X−a; twist u=v² | ranks 1, 2, 12, 104, 1092, 12908; (h−2a, t+ha−a²); exponent c(a,c)−n−2s = c(a,b)+c(b,c)−2n | ✓ |
| §2.4 grading | H²; A=R[u,v]/(u²,v²) | rank 2+2q⁻¹+4q⁻²+2q⁻³+2q⁻⁴; deg ε=2, deg Δ=−2, u in degree 2 | ✓ |
| §2.5 τ, projectives | n=1; a≠b | pairing [[0,1],[1,0]]; ε(m(l,l′))=1 iff {l,l′}={1,X}; source over ℤ (C06) | ✓ |
| §2.6 centre (sampled) | n=1, 2 | admissible sets: 2 and 6 = binomial(2n,n); ζ(X₀)=−X, ζ(X₁)=X; ζ(e₁)=0 by parity; Thms 1, 3, 4, Cor. 1, Lemma 9 read | ✓ |
| §3.1 `K_Λ`, `H_Λ` (sampled) | Λ(1,1), Λ(2,1) | rank 2+1+1+1=5; cl adds p ∨ and m ∧, prefix condition holds; (4.1), (6.7)–(6.8), Lemma 4.1 read | ✓ |
| §3.2 triangularity (sampled) | K_{Λ(1,1)} | uv=(∨∧ ∧∨ ∨∧), vu=0; Thm 4.4(i)–(iii), Thm 6.1, (6.1)–(6.2) read | ✓ |
| §3.3 cells | n=2; Λ(1,1) | Σ|M(λ)|²=12; Gram of ∧∨ = diag(0,1); a·e_{∨∧} leaves cell ∨∧ upward | ✓ |
| §3.4 D, C (sampled) | Λ(1,1) | D=[[1,q⁻¹],[0,1]]; DDᵀ=[[1+q⁻²,q⁻¹],[q⁻¹,1]]; BS shift ⟨deg(μλ̄)⟩ = {−cw(λ̲μ)}; Thms 5.1–5.2 read | ✓ |
| §3.5, §4.3 | K_{Λ(1,1)} | resolutions of length 1 and 2; C^rev(−q)⁻¹=[[1,q],[q,1+q²]]=PᵀP | ✓ |
| §4.1 composition | BS II Thm 3.6 | their R has 1, x in degrees −1, 1, so R^{⊗n}⟨Σcaps−caps(u)⟩ = V^{⊗r}{caps(v)−caps(u)−caps(t)} | ✓ |
| §5.1–5.3 (5.3 sampled) | a as (n,0)-tangle; saddle in B² | F(a)=P_a{n}; F(W(b)a)=V^{⊗c}; χ(closed)=χ(Σ)−m−n; disc: 1−2−0=−1; Prop. 9 on ETL read | ✓ |
| §6.2 relative chains (sampled) | k[X]/(X²) | C̄_n free on 1⊗X^{⊗n}, X⊗X^{⊗n}, degrees −2n, −2n−2; C̄_n=0 above −nd | ✓ |
| §6.3 dual numbers (sampled); four Lean statements | any R; ℤ; char 2 | b(1⊗X^n)=(1+(−1)^n)X⊗X^{n−1}; odd n: R⊕R/2; even n≥2: R[2]⊕R; n=0: R²; δf₁=(1+(−1)^{n+1})f_X | ✓ |
| §6.4 arc algebras (sampled) | n=2, 3, 4 | f=1, 6, 28; ranks (2,6,4), (12,27,15), (56,112,56); n=2: HH₀=R³, HH₁=R³, HH₂=0 | ✓ |
| §6.5 weight vanishing, corners (sampled); Lean ungraded form | K_{Λ(1,1)}, q=−2; H¹; zero algebra | ranks 1, 3, 2, exact, unimodular; e₁⊗x=b(e₂⊗v⊗u−e₁⊗u⊗v); Keller §2.5 read; A=0: both sides trivial | ✓ |
| §7.1 Bar-Natan (sampled) | n=1 | δ=½c·2n=−n at c=−1; A{1}^{⊗c}{−n}=A^{⊗c}{c−n}; End(cup)=A | ✓ |
| §7.2 web algebras (sampled) | arc of label a; vertex k,l,k+l; Mackaay; MPT | ½Σ_ends−vertex term=0 so g=2w_N; trace degree −2δ=−g; N²ℓ−Σk_i²=2d(k); 2ℓ(S) | ✓ |
| §7.3 matching webs | m=1, 2 | pairing [[0,σ],[σ,σe₁]], inverse [[−σ⁻¹e₁,σ⁻¹],[σ⁻¹,0]]; Δ(1)=σ⁻¹(x₁+x₂−e₁); shift {m−c}, rev {c−m} | ✓ |
| §7.4 `x² = T` (sampled) | e₁↦0, e₂↦−T | x²=T; degrees c−m−2j ≤ 0; degree zero: c=m, j=0, S₀=R | ✓ |
| §7.5 representable functor | n=m=1; m=0, n=1 | degrees 1,3 → −1,−3 → 0,−2; general: rev A^{⊗k}{k−n}=V^{⊗k}{−n}=F(t) | ✓ |

- Downstream use: AnnularKhovanovHomology §7.3, `HH(Hⁿ, 𝒦(T))` bigraded, 6 clauses: `Hⁿ` → §2.3; its grading → §2.4, `TauCeti.InternalGrading`; `𝒦(T)` → §5.4 with KhovanovHomology §3.6; bimodule carrier → `TauCeti.GradedBimoduleCat`; bigraded HH with coefficients → §6.1; HH of complexes → AnnularKhovanovHomology §5.4. Not statable at the pins (no arc-algebra carrier); the docstring says so.
- Downstream use: Khovanov's centre theorem, 6 clauses: `Hⁿ` over ℤ → §2.3; centre → `Subalgebra.center`; polynomial ring and `e_k` → `MvPolynomial`, `MvPolynomial.esymm`; ideal → `Ideal.span`; ζ → §2.6 with §§1.1, 2.3; rank → `Module.finrank`. Not statable (same carrier); the docstring says so.
- Downstream use: TensorProductAlgebrasAndKnotHomology §9.2, Koszul dual of `rev K_{Λ(m,m)}`, 3 clauses: `Λ(m,m)` → §1.3; `K_Λ` → §3.1; Koszulity and dual → §4.3 with DGAInfinity §11.2.
- Source locators checked against the text: 41 (Brundan–Stroppel I 22, Brundan–Stroppel II 7, Khovanov 2002 6, Khovanov 2004 5, Khovanov 2006 2, Mackaay 4, Mackaay–Pan–Tubbenhauer 2, Keller 1; Keller read from the author's page).
- Library declarations opened at the pins: `TauCeti.PlanarMatching` with `rotate`, `reflect` (Combinatorics/PlanarMatching/Basic.lean), `card_planarMatching`, `dyckWordEquiv` (DyckWord.lean), `normalizedHochschildChains`, `chainComplex` (RingTheory/CyclicCohomology/Normalized/Chains.lean), `globalDimension : WithBot ℕ∞`, a supremum over `ModuleCat.{v}` (RingTheory/GlobalDimension.lean); 24 further named declarations located by file.
- Cross-roadmap citations resolved at main or at the open heads: Foams §§0.8, 0.10, 1.2–1.4, 2.8–2.12, 4.1–4.2, 7.2; KhovanovHomology §§1.8, 2.2, 2.5–2.8, 3.6–3.7, 4.1, 4.4; EquivariantKhovanovHomology Conventions 4–5, §§1.1–1.5, 1.7, 2.1, 3.1; EquivariantGlNLinkHomology §§1.5, 2.3, 3.2; GlNLinkHomologyFunctoriality §§1.1–1.2, 7.1–7.2; StratifiedAlgebras Layer 2; HochschildHomologyAndHKR §§1.1–1.3, 2.1–2.2, 4.5, 6.3, Layer 5; DGAInfinity Layers 6, 8, §11.2; RefinedTraceMethods §1.6; GrothendieckEulerForms §§2.6, 3.7, 4.5; TemperleyLieb Layers 1, 3, §§2.1, 5.1.
- Dependency check: `depcheck: 50 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder; no machine paths; no pull-request numbers in the files.
- Automatic checks: all passed, the targeted build included. Elaboration of `Suggested.lean`: twelve `sorry` warnings and nothing else. One-tactic probe on a copy: only `circleCount_comm` closes. The two `DualNumber` instances are needed: without them `IsScalarTower K (DualNumber K) (DualNumber K)` is not found. Elaborated signatures compared with the README: no binder lost.
- Ownership against open pull requests: searched the open heads and main for arc algebras, web algebras and Brundan–Stroppel algebras; every hit cites this roadmap as owner.
- Overlap check: read EquivariantKhovanovHomology, GlNLinkHomologyFunctoriality, EquivariantGlNLinkHomology, AnnularKhovanovHomology, TensorProductAlgebrasAndKnotHomology, Foams, KhovanovHomology, TemperleyLieb (the third list is empty). Shared objects and owners: rank-two extensions and circle tensors (EquivariantKhovanovHomology, cited); Frobenius normal form on formal surfaces (KhovanovHomology §3.7, cited; the saddle-sequence form is here); `Mat(b)` (EquivariantGlNLinkHomology §1.5; cited through GlNLinkHomologyFunctoriality, C02); planar matchings (TemperleyLieb, cited). Arc algebras, `K_Λ`, tangle bimodules and web algebras are owned here only.

Source independence: 11 passages compared with 7 sources (Brundan–Stroppel I Theorems 4.4, 5.1 and (6.1)–(6.2); Brundan–Stroppel II Theorem 3.6; Khovanov 2002 Propositions 2 and 9; Khovanov 2004 admissible sets; Khovanov 2006 Proposition 5; Mackaay Proposition 5.4; Mackaay–Pan–Tubbenhauer Theorem 3.9; Keller §2.5 proof), none shared beyond formulas and statements of a dozen words; largest share Brundan–Stroppel I, 26 of about 60 locators; contents compared with Brundan–Stroppel I §§2–6: independent (Layer 3 merges its §§3–6 and places the generalized surgery of §6 before cellularity; Layers 2 and 5–7 rest on other sources). Loday's text was not read.

Research link: Layers 2–5 are Khovanov's arc algebras, centre and tangle invariant (Khovanov 2002, 2004) and the Brundan–Stroppel covers with their Koszulity (2010, 2011); Layer 6 applies Keller (1998) and feeds Rozansky's `S¹ × S²` homology in AnnularKhovanovHomology; Layer 7 follows Mackaay (2014) and Mackaay–Pan–Tubbenhauer (2014). Rests on the README and the texts read.

## Not verifiable

- J.-L. Loday, *Cyclic homology* (§§6.2, 6.5): no legal open copy, and no section number is given; not read.
- K. Igusa, *Notes on the no loops conjecture*, Corollary 5.7 (§6.5): paywalled; only Keller's citation of it at §2.5 was read.
- Ágoston–Dlab–Lukács, Theorem 1 (§4.3): paywalled; only its use in Brundan–Stroppel II, proof of Theorem 5.6, was read.
- Keller's §2.5 was read in the version on the author's page (dated 1996), not in the journal.

## Source issues

- **Gap** in khovanov-tangles at Proposition 8, printed page 689: the source says the indecomposability of the flat-tangle bimodules is left to the reader; it should give the argument (degree-zero bimodule endomorphisms are scalars); affects the proof.

## For the human reviewers

- none
