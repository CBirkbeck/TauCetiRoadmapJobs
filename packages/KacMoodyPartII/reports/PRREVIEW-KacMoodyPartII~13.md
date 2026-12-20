# Review of KacMoodyPartII (pull request #7243 at 97a7d62)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 234 changed lines since `66e1f20`. The changed passages (overview, Conventions, 5.2, 5.5, 5.6, 6.3, Downstream consumers, Provenance, Scope, References) and the new Lean declaration were checked against Kashiwara 1991 at every locator the new route of 5.5 cites, by computation in `A₂` and rank one, and by elaboration; both findings and the small corrections of the previous review are repaired. No finding remains: accepted, with two small corrections (one in untouched text) and two format notes, none blocking. Two coordination points with roadmaps on `main` are left for the human reviewers.

## C01 — The description says `Suggested.lean` adds `laurentZ`, but `main` already declares it

The description reads "`Suggested.lean` adds `laurentZ` and `exists_integralBasis_irreducible`". At this head the only new declaration is `exists_integralBasis_irreducible`: `laurentZ` is on `main` with the same body (`Subring.closure {v, v⁻¹}`), declared for the based modules of Layer 7, and this change moves it up beside `laurentQ` and rewords its docstring. The accurate sentence is "`Suggested.lean` adds `exists_integralBasis_irreducible` and moves `laurentZ` before its first use".

## C02 — Untouched text: `README.md`, the Needs lines of 5.2 and 6.3 and the Dependencies of Layers 5 and 6 list QuantumEnvelopingAlgebras sections without a section sign

The Needs line of 5.2 (line 718) reads "QuantumEnvelopingAlgebras 0.3, 3.1", that of 6.3 (line 1007) "QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2", and the Dependencies paragraphs of Layers 5 and 6 (lines 876 and 1043) are written the same way. This roadmap has sections 2.2, 3.1 and 3.2 of its own, so a tool that reads these lines section by section takes the unsigned `3.1` and `2.2` for this roadmap's and loses the supplier's. The form that cannot be misread is `QuantumEnvelopingAlgebras §§0.3 and 3.1`, `QuantumEnvelopingAlgebras §§1.2–1.3, 2.2 and 3.1–3.2`, and likewise in the two Dependencies paragraphs. The change did not write these lines; this is for a separate pull request.

## N01 — "both in review" in the new consumers paragraph dates the text, and is already untrue of one of the two

The paragraph "Comparison with canonical bases" (line 1422) says GeometricKLRAlgebras and CyclotomicHeckeAlgebras are "both in review". GeometricKLRAlgebras is on `main` (its §3.6 and Layer 6 cite KacMoodyPartII §§5.5–5.6). Dropping the three words keeps the sentence true whatever the state of either roadmap.

## N02 — 5.5 calls (G_l.1)–(G_l.3) "the isomorphisms", but (G_l.3) is not one

In the route of the integrality item (line 794), "The isomorphisms are the statements (G_l.1)–(G_l.3) of §7.2". In Kashiwara 1991, §7.2, only (G_l.1) and (G_l.2) are isomorphisms; (G_l.3) says that `G(b)` lies in `fᵢⁿU⁻` for `b ∈ f̃ᵢⁿB(∞)`, which is what the kernel sentence two lines below uses. Would it read "the isomorphisms are (G_l.1)–(G_l.2) of §7.2, proved together with (G_l.3) by induction on the height"?

## Verified sound

Earlier findings, against this head:

- R01 (5.5 attributed the induction to `ℚ[q, q⁻¹]` with no locator for the integral step): repaired. 5.5 now reads "Kashiwara 1991 works over `ℤ[q, q⁻¹]` throughout §§6–7" and cites (6.1.3), (6.1.6)–(6.1.7), Proposition 6.1.1(i), (6.1.9)–(6.1.11), the remark after (6.1.17), §7.2 and Theorem 7; the References entry and the docstring agree.
- R02 (`exists_integralBasis_irreducible` did not pin the global basis): repaired. The last clause now carries "`∃ w : List ι, G k - (w.map fT).prod (highestVector D lam) ∈ (Ideal.span {vA₀} : Ideal A₀) • crystalLattice D lam fT`".
- C01 (stale pointer in the negative control of 5.6): repaired, "the characterization above".
- C02 (5.5–5.6 bullet under KLRAlgebras): repaired, a paragraph of its own names the two consumers (N01 on its wording).
- C03 (`hwGlobalAt` overstated): repaired, "`hwGlobalAt` for root data with fundamental weights".
- C04 (description on what Kashiwara proves): repaired in the description.
- C05 (order with the other open change to this roadmap): settled; that change is on `main` and merged into this branch, and a trial merge of this head with `main` is clean.
- The question on the kernel over `A`: 5.5 now states `Σᵢ Σ_(n>⟨λ,hᵢ⟩) f_A θᵢ^(n)` for every datum, from Theorem 7(i) with (6.1.5).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.5 `{G(b)}` an `A`-basis of `f_A` | rank one; `A₂`, degree `2α₁+α₂` | `G(θ^(n)) = θ^(n)`; Serre gives `f_(A,ν) = Aθ₁^(2)θ₂ ⊕ Aθ₂θ₁^(2)`, the two `G(b)` of 5.3's Check | holds | none |
| 5.5 image of `𝓛_ℤ(∞)` is `ℤB(∞)` | `A₂`, `α₁+α₂`, `(θ₁θ₂+θ₂θ₁)/2` | lies in `f_(A_ℚ) ∩ L ∩ L̄`, class `(b₁+b₂)/2 ∉ ℤB(∞)`, not in `f_A` | holds; separates `A` from `A_ℚ` | none |
| 5.5 `Σ_(k≥n) θᵢ^(k) f_A = ⊕_(εᵢ(b)≥n) A G(b)` | `A₂`, `i = 1`, `n = 1`, `α₁+α₂` | left `Aθ₁θ₂`; `e'₁(θ₂θ₁ − qθ₁θ₂) = qθ₂ − qθ₂ = 0`, so `ε₁(θ₂θ₁) = 0`, `ε₁(θ₁θ₂) = 1`; right `Aθ₁θ₂` | holds; Theorem 7(i), (6.1.5) | none |
| 5.5 kernel `= Σᵢ Σ_(n>⟨λ,hᵢ⟩) f_A θᵢ^(n)` | `A₂`, `λ = ω₁`, `α₁+α₂`; `sl₂`, `λ = nω` | `f_Aθ₂ + f_Aθ₁^(2)` in that degree `= Aθ₁θ₂`; `κ(θ₁θ₂)u = 0`, `κ(θ₂θ₁)u ≠ 0`; `sl₂`: span of `θ^(m)`, `m > n` | holds, agrees with 5.5's Checks | none |
| 5.5 kernel is the `A`-span, "by the third item" | general | `κ(G(b))u_λ ∈ {G_λ(π_λ b), 0}`, the nonzero images independent over `A`, so the kernel is spanned by the `G(b)` with image `0` | holds | none |
| 5.5 route as attributed | Kashiwara 1991 §6.1, §§7.1–7.5, Theorem 7 | `U_ℤ⁻` over `ℤ[q,q⁻¹]`; Prop. 6.1.1(i) free `ℤ`-module on `B(∞)`; (G_l.1)–(G_l.2) isomorphisms, (G_l.3) membership | locators hold | N02 |
| 5.6 Lusztig's characterization | `A₂`, `α₁+α₂`: `(v+v⁻¹)θ₁θ₂`, `θ₁θ₂ − θ₂θ₁`, `θ₁θ₂` | leading coefficients: `v²`-coefficient `1 ≠ 0`; constant term `2`; `1 + v⁻¹ℤ[[v⁻¹]]` | only `±G(b)` pass | none |
| 5.6 leading-coefficient route | `x = Σ a_b G(b)`, top degree `N` | off-diagonal terms have degree `≤ 2N − 1`; `v^(2N)`-coefficient `Σ c_b² ≥ 1`, so `N = 0`, `Σ a_b² = 1` | holds | none |
| 5.6 negative control | `(3θ₁θ₂+4θ₂θ₁)/5` | `(9+16)/25 = 1` modulo `v⁻¹`, coefficients `3/5, 4/5 ∉ A` | holds; pointer now right | none |
| 5.2 freeness over `A` from 5.5 | `(2, v+1) ⊂ ℤ[v,v⁻¹]` | torsion-free, not free, so torsion-freeness alone does not give it; 5.5's basis does | holds; no cycle (5.5 needs 5.2, not conversely) | none |
| 6.3 PBW route, second proof | `A₂`, `121`, `α₁+α₂` | `x^(0,1,0)‾ = x^(0,1,0) + (v−v⁻¹)x^(1,0,1)`; bar-invariant element `θ₂θ₁` | holds, agrees with 5.5 | none |
| `exists_integralBasis_irreducible` | `λ = 0`; `A₂`, `λ = ω₁+ω₂`, weight 0, family `{G₁+G₂, G₂}`; a vector with zero class | `λ = 0`: `G = u`, span `Au`; `G₁+G₂ ≡ b₁+b₂`, no single word, excluded; zero class forces `G k = 0`, excluded by independence | pins the nonzero `G_λ(b)` | none |
| `laurentZ` | `v + v⁻¹`, `1/2` | in; not in | `ℤ[v, v⁻¹]`, same body as on `main` | C01 (description) |
| Needs lines of 5.2, 6.3 (untouched) | ids `3.1`, `2.2`, `3.2` | each is also a section of this roadmap | misreadable | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | QuantumEnvelopingAlgebras 0.3, 3.1 | yes (main) | yes: Laurent Gaussian binomials; the integral form and its torus | line unchanged; C02 on its form |
| 5.5 | KacMoody §2.1 | yes (main) | yes: simple reflections and the Weyl group, for the extremal vectors | |
| 5.6 | QuantumEnvelopingAlgebras 1.0 | yes (main) | yes: the algebra `f` with `r` and the form | |
| 6.3 | QuantumEnvelopingAlgebras 1.2–1.3, 2.2, 3.1–3.2 | yes (main) | yes: counit, triangular decomposition, root vectors, `U_A`, integral PBW basis | line unchanged; C02 on its form |

- Source locators checked against the text: Kashiwara 1991, 19 (Theorem 7 at Kashiwara1991 lines 89–95, printed p. 467; (6.1.1)–(6.1.7) lines 1337–1353; (6.1.9)–(6.1.11) and Prop. 6.1.1 lines 1358–1369; remark after (6.1.17) lines 1392–1393; (G_l.1)–(G_l.3) lines 1528–1539; Lemma 7.3.1 with (7.3.2), (7.3.4) lines 1542–1550; Lemma 7.3.4 line 1557; Cor. 7.4.2 line 1605; Lemma 7.5.1 line 1625; (7.5.5)–(7.5.6) lines 1639–1642; Lemma 7.5.2 line 1648; Lemmas 7.1.1, 7.1.2 lines 1444, 1491).
- Seeded sample: 5.2 and 6.3 fall in changed text and were checked as above; 6.3's changed bullets keep their earlier locators. The other sampled targets lie outside the change and are not affected by it.
- Record against the merge base: no layer or heading removed or retitled. 6.3's bullets "The PBW route to integrality", "Weyl lattices" and "The canonical basis" keep their statements or point to 5.5–5.6, which state them for every datum.
- Lean: `lake env lean` on `Suggested.lean` gives `sorry` as the only warning (14 theorems). The elaborated type of `exists_integralBasis_irreducible` was compared with 5.5 and carries every binder; the two dropped-binder leads are unused instance binders on untouched declarations. By reading, no one-tactic proof closes the new theorem (an existential over a basis with three independent clauses).
- Cross-roadmap citations resolved on `main`: QuantumEnvelopingAlgebras §§0.3, 1.0, 1.2, 1.3, 2.2, 3.1, 3.2; KacMoody §2.1; GeometricKLRAlgebras §3.6 and Layer 6; KLRAlgebras Scope and §6.2; QuantumGroupsAtRootsOfUnity contracts. CyclotomicHeckeAlgebras at its open head cites KacMoodyPartII §5.5.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 66e1f2072b0b (CYCLE, UNRESOLVED and HELD block)`. Nothing changed outside the folder; `metadata.toml` has `core = true`.
- Headline theorems: unchanged from the previous round, plus 5.5 for `V_A(λ)` now stated in full; the statements for `f` (5.5–5.6) are named in the docstring as not statable, with the missing carriers (`B(∞)`, `f_A`, the bar involution and Lusztig's form on `f`).

Downstream use: QuantumGroupsAtRootsOfUnity (G1), 5 clauses: `𝐁 ⊂ U⁻_A` → 5.5 (`G(b) ∈ f_A`) with 0.1; `ψ`-invariance → 5.5 and the Conventions; `A`-basis → 5.5; contains `Fᵢ^(n)` → 5.3 (`G(θᵢ^(n)) = θᵢ^(n)`); `𝐁 ∪ −𝐁` characterization → 5.6 with QuantumEnvelopingAlgebras 1.0.

Overlap check: read QuantumEnvelopingAlgebras, KacMoody, QuantumGroupsAtRootsOfUnity, KLRAlgebras, GeometricKLRAlgebras (main) and CyclotomicHeckeAlgebras (open). Shared objects and owners: the freeness of `f_A` and `V_A(λ)` over `A` and the integrality of `G(b)` for every datum, KacMoodyPartII 5.5 (the earlier roadmap), with KLRAlgebras and GeometricKLRAlgebras §3.6 giving independent proofs (see the human reviewers' section); nothing else shared.

Source independence: changed passages only. 8 passages compared with 2 sources (Kashiwara 1991: 5.5's integrality item against §6.1, §7.2 and §7.5, 5.6's route against the proof of Proposition 6.1.1(ii), the overview against the statements of Theorems 6–7, the docstring; Tingley: 6.3's PBW-route sentence against Theorem 5.3 as read in the previous round), none shared beyond forced formulas; largest share Banff, about 69 of 150 locator mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5's integrality and characterization are Kashiwara 1991, Theorem 7 and Proposition 6.1.1, and Lusztig's canonical basis (Lusztig 1993); the README's Downstream consumers send them to QuantumGroupsAtRootsOfUnity and to the comparison of indecomposable projectives of KLR algebras with canonical bases. Rests on the README and Kashiwara1991.

Scope: mainstream mathematics — the added targets are Kashiwara 1991, Theorem 7 and Proposition 6.1.1 (Duke Math. J. 63, no. 2, 1991; venue read on the scan's first page); the surrounding theory is Kashiwara 1993 (Duke Math. J. 69) and Lusztig 1993 (Birkhäuser, Progress in Mathematics 110, not opened).

## Not verifiable

- Lusztig 1993 (Lemma 24.2.1; Theorem 14.2.3): no legal copy; the characterization of 5.6 was checked by its own route instead.
- The description's claim that `negGlobalAt`, `hwGlobalAt` and `integralCanonicalBasis` of `lie-lean` build with only the three standard axioms: the repository was not built.
- Kashiwara 1991 was read through OCR of an image-only scan; the displays of Theorem 7(i) and (G_l.1) are partly garbled and were read together with (6.1.4)–(6.1.5), (7.5.5) and (7.5.6).

## Source issues

- none

## For the human reviewers

- KLRAlgebras (main), Scope and its §6.2, says it owns the freeness of `_𝒜f` and `V_𝒜(Λ)` for every symmetrizable datum, "which KacMoodyPartII proves in finite type". After this change KacMoodyPartII 5.5 states it for every datum.
- GeometricKLRAlgebras (main) §3.6 says "KacMoodyPartII §6.3 proves this in finite type only" and attributes the leading-coefficient argument to §6.3; that argument is now in KacMoodyPartII 5.6. QuantumGroupsAtRootsOfUnity cites 6.3 for (G1) and (W), which 6.3 now refers to 5.6.
- Kashiwara 1991 was read from the scan on Kashiwara's own page on the RIMS server; this review classed it as the author's own page.
