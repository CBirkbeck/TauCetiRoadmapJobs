# Review of ModularDataClassificationCertificates (pull request #5448 at 2d6fa2a)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 410 changed lines since `fc31f4c`. Changes are needed, for one reason: five of the "independent" suppliers that the new text of §3.3.2 sets as targets to prove here (count-to-coverage, the count of irreducibles by conjugacy classes, irreducibility and classification of external tensor products, the prime-power decomposition of `SL₂(ℤ/N)`, surjectivity of reduction) are theorems of the pinned Tau Ceti, and are to be cited, not planned again. The mathematics of the added text was otherwise checked against Nobs Part I, Nobs–Wolfart Part II and Ng–Wang–Wilson v1 at every new locator and by computation, and no false statement was found. There is one small correction (an equation number) and two format notes; two points are left for the human reviewers.

## R01 (P2) — Five suppliers that §3.3.2 plans to prove are already theorems of the pinned Tau Ceti

An implementer who follows the new paragraphs would rebuild, behind "Own the … adapters" and "Prove that generic supplier", results the library has, and the roadmap would own a second copy of them. I opened each at the pin:

- "An independent count-to-coverage target" (line 731) is `TauCeti.ClassFunction.exists_nonempty_equiv` in `TauCeti/RepresentationTheory/CharacterTable/Completeness.lean`: for `k` algebraically closed with `|G|` invertible, a family of pairwise inequivalent irreducibles indexed by as many indices as `G` has conjugacy classes contains every irreducible up to equivalence. `TauCeti.SimpleFDRepClasses.bijective_of_injective_of_card_conjClasses_le` (`CharacterTable/SimpleModuleCount.lean`) is the same step for `FDRep k G`.
- "Independent irreducible-count supplier" (lines 808–833, and "also supply the independent finite-group theorem", line 764) is `TauCeti.ClassFunction.exists_basis_ofCharacter` with `basisOfIrreducibleCharacters` and `exists_equiv_nonempty_equiv` in the same file: the irreducible characters are a basis of the class functions and any two complete families are relabellings of each other.
- The product-group supplier of "CRT tensor factors" (lines 621–632) is `Representation.isIrreducible_externalTensor` (`TauCeti/RepresentationTheory/Tensor/External.lean`), `Representation.exists_isIrreducible_nonempty_equiv_externalTensor` and `Representation.nonempty_equiv_externalTensor_iff` (`TauCeti/RepresentationTheory/Irreducible/ExternalTensor.lean`); the conjugacy-class bijection is `ConjClasses.prodEquiv` in `TauCeti/Algebra/Group/Conj/Prod.lean`, and the multiplicativity of the character pairing is `TauCeti.ClassFunction.characterPairing_externalProduct`.
- "Compose the specified prime-power CRT and prove projection/reduction compatibility" (lines 639–640) is `Matrix.SpecialLinearGroup.zmodEquivPi` with `zmodEquivPi_apply` in `TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/ZMod/Basic.lean`.
- Surjectivity of `G_λ → G_μ` and of `SL₂(ℤ) → G_λ` (lines 876–882, obtained there from a generation argument) is `Matrix.SpecialLinearGroup.map_zmod_castHom_surjective` (same file) and `Matrix.SpecialLinearGroup.map_intCast_zmod_surjective` (`TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Basic.lean`).

The smallest change: in each of these five places name the declaration as the supplier and drop the sentences that set its proof as a target of this roadmap (the regular-module and central-element route, the norm-one criterion for products, the generation words as a route to surjectivity). What the library does not give stays a target as written: the bridge from these statements to the roadmap's same-carrier representations, the finite product over more than two prime powers, the kernel and maximum-exponent identity, inflation and descent, and the generation and presentation statements of Nobs Part I, Satz 1 if they are wanted for the Weil construction itself.

## C01 — The Weil generator formulas are equation (3.2) of Ng–Wang–Wilson v1, not (3.1)

In §2.1 (line 241) the text says "Use NWW equation(3.1)'s actual source generator representatives". In arXiv:2203.15701v1, to which §2.1 says its locators refer, there is no equation (3.1): 3.1 is the number of the definition of a quadratic form, and the action of `s` and `t` with the Gauss-sum coefficient `γ_Q/|M|` is equation (3.2) on p. 6 (which §4.4 of the source also cites as (3.2)). Write "equation (3.2)".

## N01 — Nobs Part I is used before it is identified, and is missing from the reference list

"PartI Sätze3–4 (printed474–475)" (line 664) precedes the full citation of A. Nobs, Part I, which first appears at line 748, and the list under "Ownership, references and credits" has only Part II. An entry for Part I there would let a reader resolve the earlier locators.

## N02 — Two of the new labelled blocks stand after the *Needs:* paragraph of §3.3.2 and none of the three has a needs line

"Independent irreducible-count supplier and exact-level partition" and "Finite SL₂ generation, reduction and actual linear Weil construction" follow the section's *Needs:* paragraph, so a reader cannot tell what they rest on; and several library names in the new text are written without code font or namespace (`castHom_surjective`, `SpecialLinearGroup.mapEquiv`). A needs line for each block, and full names, would help.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.1 real Gram–Schmidt keeps Φ-fixed t-eigenvectors | Φ = conjugation on ℂ²; u=(1,0), v=(1,1); control v=(1,i) | ⟨u,v⟩=1 real, v−u=(0,1) fixed; control: Φv≠v, ⟨u,v⟩ still 1 but v not admissible | holds | none |
| §2.1 old embedding E, level p^(λ−2) → p^λ | p=3, λ=2 (n=1) | Eδ₀=3^(−1/2)(δ₀+δ₃+δ₆), norm 1; t on δ_(3a): e(9ra²/9)=1 | isometry, t-intertwiner | none |
| §2.1 Γ_λ=pΓ_(λ−2), abs(Γ_λ)²=p^λ; s_λE=Es_(λ−2) | p=3, r=1, λ=0,1,2 | Γ₀=1; Γ₁=1+2e(1/3)=i√3; Γ₂=3+2(e(1/9)+e(4/9)+e(7/9))=3; both sides of sE=Es have coefficient Γ_λ/p^(λ−1)=Γ_(λ−2)/p^(λ−2) | holds | none |
| §2.1 unary norms and counts | general odd p; p=3, λ=2 | interior: (1/p)·2p·2=4; boundary h₀: (16/p)(p/2)=8, so h₀/√2 has 4; counts 3+0+1=4=(9−1)/2 | holds; the source's "orthonormal" is off by 2 | none (source issue) |
| §3.3.2 starred models | rows of Nobs–Wolfart pp. 522–525 | (exp, degree, count): (2,3,1),(3,6,1),(4,6,2),(4,12,2),(5,12,4),(6,12,8); sum 18; level 64: 16 = 8 starred + 8 not | agrees with Hauptsatz 2 | none |
| §3.3.2 constrained characters | N₃, R₄⁰(1,7), R₄²(r,3), R₅²(r,1) | ord ζ=6, ord α=2^(3−2)=2: 2 choices; ord α=2^(4−3)=2: ψ unique; group {±1}: 1; ord α=2^(5−4)=2: χ₁, χ_α | counts 2, 2, 4 | none |
| §3.3.2 necessary level set for degree ≤ 12 | odd p λ=1,2,3; p=2 λ=6,7 | (p−1)/2≤12 gives p≤23; (p²−1)/2: 4 (p=3), 12 (p=5), 24 (p=7); 3³: 12; 3⁴: 36; 2⁶: 3·4=12; 2⁷: 24 | set as stated; agrees with C of §3.3.1 | none |
| CRT tensor factors and kernel | SL₂(ℤ/6); S₃×C₂ | classes 3·7=21; Σ abs(χ)² for sign⊠χ = 6·24=144=order; W(g)⊗id=id forces W(g)=id by a functional of value 1 | holds | cite the pin (R01) |
| Binary quadratic normal forms | p=2, λ=1: xy and x²+xy+y² on (ℤ/2)² | S_Q(1)=(1+1+1−1)/2=1; (1−3)/2=−1=(−1)^λ | agrees with Part I (13) | none |
| Weil constants, condition (5) | Q=x²/3 on ℤ/3; Q=x²/4 on ℤ/2 | S_Q(1)=−i, S_Q(2)=i, Λ(2)=−1=(2/3); 2-adic: Λ(9)≠Λ(3)², Hilbert symbol (3,3)₂=−1 | (5) holds, resp. fails | none |
| Isotropic quotient, equation (20) | M=ℤ/9, Q=x²/9, H=3ℤ/9 | H^⊥=H, M₁=0, 9=3²·1; S_Q(1)=3/3=1=S_Q₁(1) | holds | none |
| Count-to-coverage | S₃ with family {trivial, sign} | 2 members, 3 classes: the 2-dimensional irreducible is missed | count hypothesis is needed | cite the pin (R01) |
| Class counts (Part I, Satz 5) and differences | p=3 λ=1,2; p=2 λ=1..6 | 7, 25; 3, 10, 30, 76, 168, 352; differences 2, 7, 20, 46, 92, 184; table sums at levels 2–5: 7, 20, 46, 92 | agrees | none |
| Central element z_f | trace on V_i | Σ_g f(g⁻¹)χ_i(g)=Σ_g f(g)χ_i(g⁻¹)=order·B(f,χ_i) | holds | cite the pin (R01) |
| Six relations and generation words | w=[[0,1],[−1,0]] | wu(a)w=[[−1,0],[a,−1]]=u(−a⁻¹)wu(−a)h(−a); u(ac⁻¹)h(−c⁻¹)wu(dc⁻¹)=[[a,(ad−1)/c],[c,d]]; u(a)l(−a⁻¹)u(a)=[[0,a],[−a⁻¹,0]]=h(a)w | hold | none |
| Gauss modulus; unbounded Q | general; Q(1)=1/4 on ℤ/2 | abs(G_Q(a))²=Σ_z e(−aQ(z))·order·[z=0]=order; lifts a=1,3 give e(−1/4), e(−3/4) | holds; example is a true control | none |
| §2.1 lift relations on the cited presentation | s=[[0,−1],[1,0]], t=[[1,1],[0,1]] | (st)³=−I=s², s⁴=I | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | BraidedFusionAndModularData §3.2 (main) | yes, "3.2 Projective modular action" | yes: the presentation of `SL₂(ℤ)` that the lift relations instantiate | untouched *Needs:* of a changed section; the added text cites no roadmap |

- Source locators read against the text: 24. Nobs Part I (Nobs1976): Satz 1 (line 104, p. 466), Satz 2 with (2)–(5′) (pp. 467–468), Definition 2 and the kernel of the projection (lines 200–212, p. 470), Lemma 2 (p. 473), Sätze 3–4 with the parameter quotient (pp. 474–475), (15)–(18) (pp. 477–478), tensor remark (p. 480), §3 and Lemma 3 with (20) (pp. 480–481), Lemmas 6 and 9, Tables 1–3, Satz 5 (line 857, p. 488). Nobs–Wolfart Part II (NobsWolfart1976): Hauptsatz 2 (p. 493), §2 items 1–5 (pp. 494–496), (13)–(16) (p. 513), Satz 6 (pp. 513–514), p. 515, the tables of pp. 521–525. NWW2022: Lemma 2.9 (line 233), (3.2) (line 296), §4.4 (lines 562–606). All agree except C01.
- Library declarations opened at the pins: 14 in Mathlib (`FDRep.simple_iff_char_is_norm_one`, `Representation.char_conj`, `Representation.char_orthonormal`, the three Gram–Schmidt statements, `ZMod.chineseRemainder`, `ZMod.castHom_surjective`, `ZMod.castHom_comp`, `Matrix.SpecialLinearGroup.map`, `map_comp_map`, `mapEquiv`, `prodEquiv`, `piEquiv`, `SL2.transvection_induction`): all exist as named; 11 in Tau Ceti (R01).
- Record: no heading, layer, item, Check or Lean declaration removed, renumbered or retitled; `Suggested.lean` is identical to `main` (its nine `sorry` warnings at lines 69–190 are the only output of the elaboration).
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the one note of form (a bare `import Mathlib`) is not a remark.
- Nothing changed outside the folder. The two other open pull requests that change this folder (#5417, #5442) merge cleanly with this head.
- Description: "Suggested.lean and metadata.toml are unchanged" agrees with the head; the description's list of what "remain proof obligations" follows R01 and needs no separate remark.
- Downstream-use check: not repeated (a review of a change; the headline statements and `Suggested.lean` are unchanged).

Overlap check: read QuantumGroupModularData (open), HopfBraidingAndDoubles (open), BraidedFusionAndModularData (main); the third list is empty. BraidedFusionAndModularData owns the trace S-matrix, Verlinde, Gauss sums and the `SL₂(ℤ)` presentation, cited here; QuantumGroupModularData consumes this roadmap's §2.1; none of them states Weil representations of `SL₂(ℤ/p^λ)` or the irreducible counts. The shared objects are with the pinned Tau Ceti (R01).

Source independence: changed passages only: 12 passages compared with 3 sources (Nobs Part I, Nobs–Wolfart Part II, Ng–Wang–Wilson v1), none shared (the two German sources are restated, not translated clause by clause; the two tables regroup the sources' lists); largest share of the changed passages' locators Nobs Part I, 11 of 22; no layer added, removed or reordered, so the arrangement was not compared.

Research link: §2.1 and §3.3.2 state the Weil-representation classification of the irreducibles of `SL₂(ℤ/p^λ)` (Nobs 1976; Nobs–Wolfart 1976) that Ng–Wang–Wilson (2023) use for symmetrizability and Ng–Rowell–Wen (2023) for the rank ≤ 12 lists of Layer 3. Rests on the README and the three texts read.

## Not verifiable

- The targets of the seeded sample in untouched text (1.1–1.3, 2.2, 3.1, 3.2, and 3.3 outside §3.3.2) were not reread; of the sample, 2.1 and 3.3 fall in changed text and were checked there.
- Ng–Rowell–Wen v2: not read; the change adds no locator into it.

## Source issues

- **Misprint** in NWW2022 at §4.4, p. 12: the source says the vectors `h_{y,k,ε,η}` and `h_{0,k,ε,ε}/√2` join the `f_{x,ε}` in an orthonormal basis; it should be that each of them has norm 2, so the prefactor `1/√p` is to be `1/(2√p)`; affects nothing.

## For the human reviewers

- Licence: the two tables added to §3.3.2 (binary quadratic normal forms; the 18 starred models) regroup the lists of Nobs Part I, Sätze 3–4 and of Nobs–Wolfart pp. 522–525; the texts were read on E-Periodica, whose terms leave rights with the publisher.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the README's locators overall, was not reread; the changed passages add no locator into it.
