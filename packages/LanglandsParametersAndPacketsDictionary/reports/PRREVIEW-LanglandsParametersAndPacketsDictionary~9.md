# Review of LanglandsParametersAndPacketsDictionary (pull request #7668 at 0a7a197)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 231 changed lines since `8c9484b`. Accepted, with no finding. I recomputed every statement, proof route and Check of the new §§3.1a, 3.1b and 3.3a (the Weyl-orbit of the exponents, the real relation, `α_φ² = 1`, the independence of `i`, of `j` and of the representative, the independence of the embedding at a real place, and the `GL₁`, `GL₂`, `GL₃`, `U(1)` and norm-one-torus values), read Buzzard–Gee §2.3 at every locator, and resolved every supplier citation on `main`; all agree. There are three small corrections (the open #7670 adds the same involution to this README as a §3.4 and the description states no order; §3.3a re-derives complex conjugation at a real place without citing ArithmeticGaloisRepresentations §4.1; one remark on untouched text) and two format notes, none blocking. One question is left for the human reviewers: which of #7668 and #7670 keeps the definition.

## C01 — The open #7670 adds a §3.4 to this README that defines the objects of §§3.1a–3.1b again, and the description states no order between the two pull requests

If both merge as they stand, the README defines L-algebraicity of a real parameter and the involution twice. At the head of #7670, §3.4 ("The Buzzard–Gee involution for a real parameter") calls a real parameter L-algebraic when an algebraic `A : S_ℂ → Ĝ_ℂ` gives `r(z) = (A(z, z̄), 1)`, which is the Λ of the fourth bullet of §3.1a, and defines `α = A(i,i) J` with `J = r(j)`; since `A(i,i) = λ_σ^φ(i) λ_τ^φ(i)`, this is the `α_φ` of §3.1b. The new roadmap of #7670, GaloisParametersForLAlgebraicRepresentations, cites "LanglandsParametersAndPacketsDictionary §3.4" in its §§4.1–4.2, builds the restriction to a real place with its change-of-embedding formula in its §1.2 (the `loc_ε` of §3.3a), and in its §4.2 asks that `ρ_v(c)` be conjugate to `ι(α_φ)` (the predicate of §3.3a). The two heads conflict in this README. The description names #7667 and #7669 but not #7670.

The smallest repair is in the description: name #7670 and say which pull request is rebased on the other. Whichever merges second keeps one definition and turns the other into a citation: if this one merges first, #7670's §3.4 becomes a pointer to §§3.1a–3.1b and its §4.2 cites §3.3a.

## C02 — §3.3a re-derives complex conjugation at a real place, which ArithmeticGaloisRepresentations §4.1 on main states, without citing it

In the bullet "At a real place" of §3.3a (lines 925–927) the README proves that "there is a unique `c_ε ∈ Γ_K` with `ε ∘ c_ε = c ∘ ε` … of order 2", and the next bullet (line 933) that `c_{ε∘γ} = γ⁻¹ c_ε γ`. ArithmeticGaloisRepresentations §4.1 defines `GaloisRep.IsComplexConjugation v c` by `ι ∘ c = conj ∘ ι` for an embedding ι above v, and states that at a real place such elements have order 2, form one conjugacy class, and satisfy `c_{ι∘σ} = σ⁻¹ c_ι σ`. The two agree, so no statement changes; a reader is only left with two sources of the same fact. Cite ArithmeticGaloisRepresentations §4.1 at that sentence, on the *Needs:* line of §3.3a and in the supplier contracts. That roadmap is on main, earlier in the merge order, and cites nothing of this one, so the edge creates no cycle.

## C03 — Untouched text: §6.2 defines conjugate self-duality of sign b by the same law as AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 and does not cite it

In `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/README.md`, §6.2 (lines 1244–1247) defines the sign for representations of `L_E × SL₂(ℂ)` by `B(v, u) = b·B(u, ρ(s²)v)`; §AL.4.2.5, on main, defines it for Weil–Deligne representations of E by `B(y, x) = b·B(x, s²y)`. These are one notion in the two forms that §3.2 identifies, and this README nowhere names §AL.4.2.5. A sentence in §6.2 saying that §AL.4.2.5 states the Weil–Deligne form would leave one definition and a comparison. For a separate pull request.

## N01 — The `U(1)` Check of §3.1a uses `j² = −1` ("`a θ(a) = 1 = φ̂(−1)`", line 779), while the *Needs:* line of §3.1a (lines 755–760) names only `j_mul_includeComplex_mul_inv_j`; add `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq`, or mark it as used by the Check only.

## N02 — The layer guide of the overview (line 35) still describes Layer 3 as L-parameters "in both forms and the coefficient-general parameters"; it could name the exponents, the two algebraicity conditions and the complex-conjugation class. In §3.3a, Λ is "a commutative ring" while the Galois parameter of the real-place bullet needs the topological ring of §3.3; a clause would say so.

## Previous findings

The previous review read this same head and raised no finding; its three small corrections and two format notes stand unrepaired, as nothing has changed, and are restated above (C01–C03, N01–N02) after checking each again.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §3.1a `φ̂(ℂˣ)` in a maximal torus; unique pair | `GL₂`, `D₃(0)` | closure of commuting semisimple connected image is a torus; characters `r^{p+q}e^{i(p−q)t}` unique `(p,q)`; pair `((1,−1),(−1,1))` | holds |
| §3.1a Weyl-orbit independence | `g, g'`, `h = g'g⁻¹` | `T̂`, `h⁻¹T̂h` maximal tori of `Z(S)`; `m` conjugates; `hm T̂ (hm)⁻¹ = T̂`; `m` fixes S | holds; B–G p. 11 same orbit |
| §3.1a both conditions well defined; coincide iff δ integral | `GL₂`: `(1,0)`, `(½,−½)` | `δ=(½,−½)`; `(1,0)−δ=(½,½)` not integral; `(½,−½)−δ=0` | L only; C only |
| §3.1a real relation | `U(1)`: `θ=−1`, `W=1` | `φ(j)φ(z)φ(j)⁻¹=(aθ(φ̂(z))a⁻¹, z̄)`; forces `λ_τ=−λ_σ`; without θ, `λ_σ=λ_τ` | holds; B–G p. 11 equivalent form |
| §3.1a L-algebraic ⇔ algebraic Λ, unique | `GL₁`, `s=1`, `s=½` | `s=1`: `Λ(x,y)=xy`; `s=½`: `|z|` not Laurent in `(z,z̄)`; `(z,z̄)` dense | holds |
| §3.1a functoriality; C not functorial | `GL₂→GL₃`, `diag(g,1)` | exponent `(½,−½,0)`; `δ₃=(1,0,−1)`; difference `(−½,−½,1)` | neither L nor C |
| §3.1a `GLₙ` comparison | `D_k(0)`, trivial, `|det|^{½}` | `m=(k−1)/2`: integral iff k odd; `ρ_i=(n+1)/2−i` gives `(n−1)/2` at `i=1`; §5.1 there: same parities | agrees |
| §3.1a `GL₁`, `U(1)` Checks | `|·|^s sgn^ε`; `z/|z|` | `z↦(zz̄)^s`, `j↦(−1)^ε`; `φ̂(−1)=(−1)^{2λ}`; `z/|z|`: `φ̂(−1)=−1≠1=aθ(a)` | holds |
| §3.1b `α_φ` over c, `α_φ²=1` | general; `GL₂` k=2, 3 | `(ba,c)²=(b·Ad(a)θ(b)·aθ(a),1)`; `=λ_σ(−1)²λ_τ(−1)²=1`; `[[0,−i],[i,0]]²=I` | holds |
| §3.1b conjugation by `t=λ_σ(s)λ_τ(r)` | `(−1,1)`, `(i,1)`, `(1,i)` | `λ_σ(sir⁻¹)λ_τ(ris⁻¹)`: `(−i,−i)`; `(−1,1)`; `(1,−1)` | holds |
| §3.1b independence of j | `uj` | `(uj)²=−uū`; `u=w/w̄`: `wjw⁻¹=ww̄⁻¹j`; `φ̂(w)` commutes with b | holds |
| §3.1b `GL₁`, `GL₂` Checks | norm; k odd, even | `i^{2s}(−1)^ε`: norm gives −1; `j²⊗v=χ(−1)v=(−1)^{k−1}v`; twist exponents `(k/2,1−k/2)`, product `iI` | holds |
| §3.1b `U(1)` Check | `(a,c)` | `(a,c)²=(aa⁻¹,1)`; `t(a,c)t⁻¹=(t²a,c)`; squares fill `ℂˣ` | one class |
| §3.3a predicate, invariance | `f:Λ→Λ'`; `Λ=0` | conjugacy pushes forward; zero ring: only `(1,c)`, harmless | holds |
| §3.3a independence of ε | `ρ(γ)=(h,γ)` | `c_{εγ}=γ⁻¹c_εγ`; `(1,γ)ρ(γ)⁻¹=(h⁻¹,1)`; `ρ(γ)(1,γ)⁻¹=(h,1)` | conjugate by `loc_ε(h)` |
| §3.3a `GL₂` Check | `u=ι(i)` | `[[0,−u],[u,0]](1,u)ᵀ=(−u²,u)=(1,u)`; `(1,−u)↦(−1,u)`; char 0 so `1≠−1` | eigenvalues 1, −1 |
| §3.3a norm-one tori Check | imaginary, real `K'` | inversion: `(a,c)²=1` all a, squares fill `Λˣ`; trivial: `(a²,1)`, `a=±1`, `a=(−1)^{s+η}` | holds |
| C01: #7670 §3.4 `α=A(i,i)J` | `A=Λ` | `A(i,i)=λ_σ^φ(i)λ_τ^φ(i)`, `J=φ̄(j)` | same object |
| C03: §6.2 against §AL.4.2.5 | symmetry law | `B(v,u)=b·B(u,ρ(s²)v)` against `B(y,x)=b·B(x,s²y)` | same notion |
| Fingerprints (5 editorial) | §§3.1, 3.2, 3.3, the labelled item, Layer 3 | bodies unchanged in the diff; only the Dependencies paragraph gained suppliers of the new sections | editorial correct |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1a | AutomorphicFormsOnReductiveGroups §2.4 | on main | yes: `IrrAdmissible(G)` | |
| 3.1a | AutomorphicFormsOnReductiveGroups §2.5 | on main | yes: `z^p zbar^q` in polar coordinates, `p−q∈ℤ`; `recGL` semisimple continuous; `(p_i)` infinitesimal character, `(q_i)` | |
| 3.1a | AutomorphicFormsOnReductiveGroups §5.1 | on main | yes: `IsLAlgebraic` (`μ∈X*`), `IsCAlgebraic` (`μ−ρ∈X*`), both embeddings for complex groups | |
| 3.1a | ReductiveGroupsPartII §RG2.5.1 | on main | yes: the three labelled paragraphs exist | |
| 3.1a | ReductiveGroups §§4.1, 4.2, 4.3 | on main | yes: Jordan decomposition, diagonalizable groups, tori | |
| 3.1a | ReductiveGroups §7.1 | on main | yes: maximal tori of a finite-type affine group conjugate over an algebraically closed field | covers the centralizer |
| 3.1a | ReductiveGroups §7.2 | on main | yes: `N_G(T)/T` acts as the Weyl group | |
| 3.3a | ReductiveGroupsPartII §RG2.5.2 | on main | yes: `^LG(R)` for every commutative R, finite and Galois forms, `mapCoeff`; *l-group-change-of-pinning* | |
| 3.3a | ReductiveGroups §7.2 | on main | yes: absolute root datum with Galois action, compatible with field extension | |

- Source locators checked against the text: Buzzard–Gee (arXiv 1009.0785v3) §2.3, p. 11 (buzzard-gee lines 486–518); Definition 2.3.1, p. 12 (line 578); Lemma 2.3.2 and proof, pp. 12–13 (lines 591–603); Definition 2.3.3, p. 13 (lines 618–627): 4 of 4 hold. Of the seeded sample, §§3.1a and 3.1b fall in the change and were checked; the others are untouched.
- Library declarations opened at the pin: `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` (`j ^ 2 = includeComplex (-1)`) and `TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j`, both in `TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Basic.lean`.
- Cross-roadmap citations resolved on main: the nine rows above, ArithmeticGaloisRepresentations §4.1 (C02), AutomorphicLFunctionsAndLocalFactors §AL.4.2.5 (C03); and, at the head of #7670, its §3.4 of this README and GaloisParametersForLAlgebraicRepresentations §§1.2, 4.2.
- Automatic checks run again at this head: every text check 0; `depcheck: 66 roadmaps, 243 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; nothing changes outside the folder but the pull request's own fingerprint record.
- Lean: `Suggested.lean` is unchanged and declares nothing; it elaborates with no error and no warning. No declaration to probe and no signature to compare. The new sections need Ĝ, which the pins lack, and are not headline theorems.
- Record: 8 layers at the merge base, 8 at the head, none removed or retitled; 3 headings added, none removed; `core = true` present.
- Downstream use: the real-place clause of the Buzzard–Gee reciprocity statement (`ρ(c_v)` conjugate to `ι(α_v)`), 7 clauses: Galois parameter → §3.3; complex conjugation at v → §3.3a (also ArithmeticGaloisRepresentations §4.1); ι → §3.3a; parameter of `π_v` → §5.2 assignment as data, `recGL` for `GLₙ`; L-algebraicity → §3.1a; `α_v` → §3.1b; localization and conjugacy → §3.3a.
- Filed text: none found.

Overlap check: read LocalLanglandsCorrespondenceForG2, GanGrossPrasadUnitaryGroups and EndoscopicTransferAndUnitaryTraceComparison on main, and #7670 (its revision of this README and GaloisParametersForLAlgebraicRepresentations); the three on main share nothing with the change; with #7670, real L-algebraicity and the involution (§§3.1a–3.1b here, its §3.4 of the same README) and the real-place localization and predicate (§3.3a here, its §§1.2 and 4.2) have no settled owner yet (C01); complex conjugation at a real place is owned by ArithmeticGaloisRepresentations §4.1 (C02); algebraicity of representations stays with AutomorphicFormsOnReductiveGroups §5.1.

Source independence: changed passages only; 7 passages compared with 1 source (Buzzard–Gee pp. 11–13: the exponents, the Weyl-orbit remark, the real relation, the two definitions with their well-definedness argument, Lemma 2.3.2 and its proof), none shared beyond formulae; largest share of the folder's locators kaletha-rigid, unchanged by this pull request; contents not compared, since the diff adds, removes and reorders no layer.

Research link: the new sections are the archimedean algebraicity notions and the complex-conjugation involution of Buzzard–Gee (2014), Definitions 2.3.1, 2.3.3 and Lemma 2.3.2, which their reciprocity conjectures use at real places; the rest is the vocabulary of Kaletha (2016, 2018), Kottwitz (2014), Gan–Gross–Prasad (2012), Arthur (2013), Mok (2015). Rests on the README and the source as read.

Scope: mainstream mathematics — the added sections state Buzzard–Gee's L-/C-algebraicity of archimedean parameters and their complex-conjugation involution (Definitions 2.3.1, 2.3.3, Lemma 2.3.2), published in *Automorphic Forms and Galois Representations*, Cambridge University Press, 2014 (publisher's page, verified); the pull request's author is not an author of the source.

## Filed text

Filed text: none found.

## Not verifiable

- The Cambridge University Press printing of Buzzard–Gee was not read; the README cites arXiv 1009.0785v3, whose numbering and printed pages were checked.
- The `Scope:` line is the previous report's, written again as the rule for an unchanged head allows; the venue was not looked up a second time.
- Borel, *Automorphic L-functions*, and the locators into Arthur's outline: untouched by this change and not read.

## Source issues

- none

## For the human reviewers

- #7670 (another author) adds §3.4 to this README with the same real L-algebraicity and involution as §§3.1a–3.1b, and its GaloisParametersForLAlgebraicRepresentations §§1.2, 4.2 builds what §3.3a defines. Which text keeps each definition is a decision between the two pull requests.
