# Review of PrincipalDiagonalHopfLiftings (pull request #6833 at 6ecfeb4)
**Verdict:** needs changes

**Summary.** Changes are needed: one finding (P2). The four findings of the previous review are repaired, but §1.1 plans again the distinguished pre-Nichols algebra that its supplier already defines, and treats it as the last pre-Nichols quotient `B_ℓ`, which it is not when a Cartan vertex has `q_ii^(1−a_ij)=1` (type A₂ at `q=−1`), so the freeness route of §1.3 has nothing to act on there. There are five small corrections and three format notes; one licence question (a link to a third-party scan) is left for a human.

## R01 (P2) — §1.1 builds the distinguished pre-Nichols algebra a second time and identifies it with `B_ℓ`, which fails when a Serre relation is hidden by a Cartan root power

§1.1 (line 47) asks to "Build the distinguished pre-Nichols algebra and its Cartan-root-power subalgebra", and the contract paragraph (line 195) says "This roadmap adds the distinguished pre-Nichols/Cartan-power subalgebra". DiagonalNicholsAlgebrasAndPointedGeneration §2.2, which §1.1 already cites, defines that algebra as `U⁺(χ)`: the quotient by every relation except the Cartan-orbit root powers, together with the Serre relations at pairs with `q_ii^(a_ij)=q_ij q_ji=q_ii`, and proves it is a braided Hopf pre-Nichols algebra. So the object has two owners.

The second copy is also not the same object. §1.1 takes `G` to be the minimal relation set and `B_ℓ=T(V)/⟨G₀,…,G_ℓ₋₁⟩` with `G_ℓ` the Cartan root-vector powers. For Cartan type A₂ with `q₁₁=q₂₂=q₁₂q₂₁=−1` the minimal set is `{x₁², x₂², x₁₂²}`, all Cartan root powers, so `B_ℓ=T(V)`; there `x₁²x₂ − q₁₂²x₂x₁² = (ad x₁)²x₂ ≠ 0`, so the powers do not q-commute with `T(V)` and generate no normal q-polynomial subalgebra. The distinguished pre-Nichols algebra is `T(V)/⟨(ad x₁)²x₂, (ad x₂)²x₁⟩` (Angiono, *Distinguished pre-Nichols algebras*, Definition 3.1, p. 11 of arXiv:1405.6681v1, adds exactly these Serre relations), and Proposition 4.1 and Theorems 4.3, 4.10, 4.13 are proved for it. §1.3's step "Prove the final Cartan-root-power quotient remains nonzero using the normal q-polynomial subalgebra and its freeness" therefore cannot be carried out on `B_ℓ` in these cases; the main source treats type A at `N=2` separately for this reason (its §A.3.1, p. 23, defers to the type-A paper).

Smallest change: in §1.1 and line 195, take the distinguished pre-Nichols algebra from DiagonalNicholsAlgebrasAndPointedGeneration §2.2 and own only its Cartan-root-power subalgebra; and say how `B_ℓ` relates to it. Two ways would do. Either adjoin the Serre relations `(ad xᵢ)^(1−a_ij)xⱼ` at pairs with `q_ii^(a_ij)=q_ij q_ji=q_ii` to a stratum before the last (they are primitive in `T(V)`, and `χ_r=ε` would force `q_jj=1`, so their parameters vanish in `R`), so that `B_ℓ=U⁺(χ)`; or keep the minimal set and say that in these cases the last step of §1.3 runs along the primitive refinement of §1.1 with the combining lemma, not through the freeness theorem.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | DiagonalNicholsAlgebrasAndPointedGeneration §0.1 | yes (open head) | yes | finite-abelian weight and character decomposition |
| 0.1, 1.1, 3.1, 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes | `YD(K)` for any Hopf algebra K, biproduct, Radford's isomorphism |
| 0.2, 0.3, 3.3 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | cocycle twist `H_σ` |
| 0.2, 0.3, 4.3 | NonsymmetricTannakaReconstruction §§7.1–7.2 | yes | yes | bi-Galois objects; cotensor monoidal equivalence |
| 1.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§1.1–1.4, 2.1–2.2, 3.1 | yes | yes, and more | §2.2 already defines the distinguished pre-Nichols algebra (R01) |
| 1.3, 2.2–2.4 | DiagonalNicholsAlgebrasAndPointedGeneration §§2.1–2.2, 3.1–3.3 | yes | §§2.1–2.2, 3.1 yes | §§3.2–3.3 are not used there (N01) |
| 3.1, 3.2 | CoalgebraFiltrationsAndChevalley §§0.2, 2.2, 3.1 | yes (open head) | yes | filtration; `gr` when the coradical is a Hopf subalgebra; B(V) in `YD(H)` |
| 3.1 | DiagonalNicholsAlgebrasAndPointedGeneration §§3.2–3.3 | yes | yes | §3.3 is stated for pointed H; it applies to `R#kΓ` (C05) |
| 3.3, 3.4 | CoalgebraFiltrationsAndChevalley §1.2 | yes | yes | first-layer injectivity, no finiteness assumed |
| 3.4 | DiagonalNicholsAlgebrasAndPointedGeneration §§3.1–3.3 | yes | partly | only the presentation is used (N01) |
| 4.3 | HopfBraidingAndDoubles §§3.1–3.2 | yes (main) | yes | `Rep(D(H)) ≃ Z(Rep H)` and the Yetter–Drinfeld model, H finite-dimensional |

## C01 — Two page numbers are off by one

In the source line of §0.1 (line 23), equation (2.1) of the main source is on printed p. 4, not p. 5 (p. 5 is where §2.1 begins). In the source line of §1.1 (line 49), equation (2.3) is on printed p. 8, not p. 7.

## C02 — The isolated-vertex relations of §2.1 do not say `i≠j`

In §2.1 (line 79) the relations "yᵢyⱼ=qᵢⱼyⱼyᵢ" and the condition "qᵢⱼqⱼᵢ=1" are written for all i, j. Read with `i=j` they give `(1−qᵢᵢ)yᵢ²=0`, which destroys the claimed basis as soon as `qᵢᵢ≠1` and `Nᵢ>2`. The lemma cited (Lemma 5.16 of *Lifting via cocycle deformation*) has `ωᵢᵢ=1`. Write "for i<j" (or "for i≠j") in both places; with that the basis claim holds under the stated guards (the overlaps `yᵢ^Nᵢ·yⱼ` resolve exactly when `μᵢ(1−qᵢⱼ^Nᵢ)=0`).

## C03 — The lifting map of §3.1 has no locator

§3.1 (line 123) ends with "the marked lifting map T(V)#H→L", but neither source cited there constructs it: the proof of Theorem 3.5 of the type-A paper begins from a given lifting map. Its definition, with the H-bimodule coalgebra projection it needs, is condition (2.2) of the main source, pp. 4–5, which refers to Andruskiewitsch–Vay for the construction. Add that locator.

## C04 — The Bergman entry links to a copy on a third party's course page

The reference entry (line 267) links "original article scan" to a PDF on a personal course site that is neither the publisher's nor the author's. The DOI and the author's corrections page, both already there, suffice; drop the scan link. The description of the pull request carries the same link.

## C05 — The contract says the hypotheses of the supplier's §3.3 are retained; pointedness is not

Line 195: "The hypotheses of those last two sections are retained in §3.1 here". DiagonalNicholsAlgebrasAndPointedGeneration §3.3 is stated for a finite-dimensional pointed Hopf algebra with abelian group of grouplikes, and §3.1 here treats non-pointed L. What makes the citation valid is that, once S is generated by S₁, both S and R lie in `YD(kΓ)` and `R#kΓ` is pointed with grouplikes Γ, so §3.3 applies to it. Say that in place of "retained".

## N01 — Some *Needs* lines list sections the statement does not use

§§1.3, 2.2, 2.3, 2.4 and 3.4 list DiagonalNicholsAlgebrasAndPointedGeneration §§3.2–3.3 (rigidity and the graded dual), which nonzeroness and linking do not use; an implementer is held behind them. The contract paragraph on HopfologicalAlgebra §7.3 (line 199) corresponds to no *Needs* line.

## N02 — Form of `Suggested.lean`

The file has no import line, and its docstring opens "These are suggested forms, not an exhaustive checklist" although it states none; the usual opening is "<title>: target signatures" followed by the statement that the roadmap is the README.

## N03 — Sentences that answer an earlier discussion

"without an unsupported arbitrary-section linearity claim" (§1.2), "is not obtained by merely replacing the original Nichols presentation by an alias" and "prevents using this roadmap as a blanket proof" (worked checks) read as replies to a past exchange; a timeless text would state only the hypothesis or the example.

## Verified sound

Earlier findings at this head: R01 (last stratum primitive) repaired, §1.1 "For j<ℓ require G_j to span … primitives" with the refinement, and §3.2 "extract r̃ along the successive primitive refinement"; R02 (certificate procedure) repaired, §2.1 now states Bergman's theorem, the quotient-map criterion and the two bases; R03 (bosonization over general H) repaired, NonsymmetricTannakaReconstruction §5.4 and CoalgebraFiltrationsAndChevalley §§0.2, 2.2, 3.1 cited; R04 (rigidity citation) repaired, §3.1 cites §§3.2–3.3, §1.1 cites §1.4, §§3.3–3.4 cite §1.2. C01–C06, N01–N02 of that review: all addressed.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 principal data | h grouplike in the compatibility equation; index convention | `χᵢ(h)gᵢ=χᵢ(h)hgᵢh⁻¹`, so gᵢ central in G(H); README `qᵢⱼ=χⱼ(gᵢ)`, source `χᵢ(gⱼ)=qⱼᵢ` | agree (§2.1.3, p. 9) | C01 (page) |
| 0.1 negative control | `(C₅)³⋊C₃`, `aⱼ·xᵢ=ζ^(δᵢⱼ)xᵢ`, c rotates | `c aⱼ c⁻¹=aⱼ₊₁` acts on `c xᵢ` by `ζ^(δᵢⱼ)`: a representation; dim 5³=125, order 375; degrees distinct, c moves lines | true, no principal basis | none |
| 0.3 `L(A,K)≅K_σ` | A=K with identity section | L=K, σ trivial; source: L ≃ H_σ (type-A paper §2.4.1, p. 12) | agree | none |
| 1.1 stratification | A₂ at order 3; A₂ at `q=−1` | order 3: powers of length-2 root not primitive, refinement by length ((5.15), p. 48). `q=−1`: G=`{x₁²,x₂²,x₁₂²}`, `B_ℓ=T(V)`, `(ad x₁)²x₂=x₁²x₂−q₁₂²x₂x₁²≠0` | refinement right; `B_ℓ` ≠ distinguished pre-Nichols | R01 |
| 1.2 parameters and E_j | Taft N=5; `χ_r≠ε`, `λ_r≠0` | R={0}, `k[x]/(x⁵−1)` has the point x=1; `(χ_r(h)−1)λ_r` in the ideal forces E=0 | Check true; matches Lemma 3.1, Prop. 3.3(b) | none |
| 1.3 recursion | Lemma 3.4 at k≤ℓ; Lemma 3.6 map ρ | `ϱ(γ(r))=γ(r)⊗1+1⊗r` needs r primitive; ρ uses `g_k` on earlier tensor factors, kills `y_kℓ` since `q_ℓk q_kℓ=1` | agree with pp. 12–13 | R01 (last step) |
| 2.1 isolated vertices | overlaps `yᵢ^N yⱼ`, `i=j`, `Nᵢ=1` | resolvable iff `μᵢ(1−qᵢⱼ^Nᵢ)=0`; `i=j` reading gives `(1−qᵢᵢ)yᵢ²=0`; N=1 gives `μᵢ(1−qᵢⱼ)yⱼ=0`, guard covers it | true for i≠j | C02 |
| 2.2 edge cutting | Lemmas A.2, A.3, A.4 | each assumes the relations through the cut are undeformed; A.2 needs no common neighbour and uses the classification lists for two components | README keeps both guards | none |
| 2.3 / 2.4 families | count of appendix sections and pages | 7+2=9; 6+2+12+2+13=35; 44 rows, each printed page equal to the source's | agree | none |
| 2.5 nonzeroness | λ∈R only | Theorem 3.2 one direction, Corollary 3.3, p. 11 | agree | none |
| 3.1 R=B(V) | H=kℤ, rank one, R the divided-power algebra | infinite-dimensional, coradically graded, `Prim=R₁`, R≠B(V): finite dimension needed and present; S generated by S₁ lies in `YD(kΓ)` | sound | C03, C05 |
| 3.2 relations | rank one over `C_(N²)`, N=2 and general | `g x g⁻¹=qx`, `g_r=g^N≠1`, `χ_r=χ^N=ε`; dim N²·N=N³ (8 for N=2); coaction formula equals (1.3)/(3.6) | agree | none |
| 3.3 exhaustion | Theorem 3.10; proof of Theorem 3.5 | λ_r=0 chosen when `g_r=1` (p. 16); injectivity on the first layer (p. 17) | agree | none |
| 3.4 linking | i≁j | `ad(xᵢ)(xⱼ)=λᵢⱼ(1−gᵢgⱼ)`, zero unless `χᵢχⱼ=ε`, `gᵢgⱼ≠1` | agrees with (4.2), p. 15 | none |
| 4.1 isomorphism data | (5.3) and the group L | `φ(gⱼ)=g′_σ(j)`, `χ′_σ(j)∘φ=χⱼ`; `sᵢⱼ=0` unless j∈I(i) | identical conventions | none |
| 4.2 gluing | two generators with equal (g,χ), `χ(g)=−1` | `q̃₁₂=1`, two components, yet every element of GL₂ is a Yetter–Drinfeld automorphism: components mix | README's restriction is needed (source's Lemma 5.5 is too strong) | Source issues |
| 4.3 comodule equivalence | source p. 1; supplier §7.2 | cocycle deformation ⇔ tensor-equivalent comodule categories; extends to Yetter–Drinfeld categories in finite dimension | agree | none |
| Headline: every finite-dimensional L is `u(λ)` and a cocycle deformation | Theorem 1.1 with dim L<∞ | pointed abelian case: every module over a finite abelian group is principal | agree | none |

- Source locators checked against the text: 41 in arXiv:1605.03113v4 and the 44 inventory rows; 9 in arXiv:1509.01622v2; 5 in arXiv:1212.5279v2; 4 in arXiv:1405.6681v1. Two wrong pages (C01).
- Library at the pins: no Nichols, Yetter–Drinfeld, coradical or cleft declaration in the pinned Mathlib or Tau Ceti; the four headlines are not statable, as the docstring says headline by headline.
- Cross-roadmap citations resolved: 11 rows above, against main and the open heads of the two unmerged suppliers.
- Dependency check: `depcheck: 106 roadmaps, 480 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 693f400a329f`, the two unmerged suppliers read at their open heads.
- Elaboration of `Suggested.lean`: no error and no warning; it declares nothing, so there was no signature to compare and no one-tactic probe to run. Nothing outside the folder is changed; `metadata.toml` has `core = true`.
- Downstream use: "a finite-dimensional L with coradical H and principal infinitesimal braiding V is `u(λ)`, a cocycle deformation of `B(V)#H`" (Summary; consumers ArithmeticNicholsRigidity and HopfBiGaloisFoldings cite §§0.2–0.3, 1.2, 3.2–3.3), 7 clauses: H cosemisimple → Conventions; principal realization → §0.1; B(V) → CoalgebraFiltrationsAndChevalley §3.1; `B(V)#H` → NonsymmetricTannakaReconstruction §5.4; λ∈R → §1.2; `u(λ)` → §3.2, resting on §§1.1, 1.3 (R01); `L≅(B(V)#H)_σ` → §3.3 with NonsymmetricTannakaReconstruction §4.2.
- Downstream use: "finite comodules of `u(λ)` and `B(V)#H` are tensor equivalent", 3 clauses: bicleft object → §§0.3, 2.5; equivalence → NonsymmetricTannakaReconstruction §7.2; Yetter–Drinfeld extension → HopfBraidingAndDoubles §§3.1–3.2. In Lean: not statable at the pins.
- Filed text: none found.

Overlap check: read DiagonalNicholsAlgebrasAndPointedGeneration, ArithmeticNicholsRigidity, HopfBiGaloisFoldings, CoalgebraFiltrationsAndChevalley, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles; shared objects: the distinguished pre-Nichols algebra (owner DiagonalNicholsAlgebrasAndPointedGeneration §2.2, R01); bosonization over a Hopf algebra (owner NonsymmetricTannakaReconstruction §5.4, cited); cotensor equivalence (owner NonsymmetricTannakaReconstruction §7.2, cited); cleft objects, the Cartan-power subalgebra, the diamond lemma for free algebras and the liftings are owned here alone.

Source independence: 20 passages compared with 4 sources, none shared; largest share arXiv:1605.03113, the large majority of the layer locators and all 44 inventory rows; contents compared with arXiv:1605.03113: independent (the appendix material is moved before the construction of `u(λ)` and the source's §3 is split, as the *Needs* lines of §§2.5 and 3.2 force), except that the inventory table lists the appendix's 44 headings in the appendix's order, as a locator index.

Research link: The headline targets are Theorems 1.1, 3.10 and 5.3 of Angiono–García Iglesias (2019), completing the Andruskiewitsch–Schneider classification of finite-dimensional pointed Hopf algebras with abelian coradical; rests on the source's introduction and reference list.

Scope: mainstream mathematics — Angiono–García Iglesias, Liftings of Nichols algebras of diagonal type II, Selecta Math. (Springer) 25, 2019, venue from the DOI resolving at the publisher; companion papers IMRN 2017(9), J. Pure Appl. Algebra 218 (2014), Transform. Groups 21 (2016) per the sources' reference lists. Pull request author matches no cited author.

## Filed text

Filed text: none found.

## Not verifiable

- Bergman's Theorem 1.2 and its pages 181–182: the article is behind the publisher's paywall and the only other copy linked is on a third party's site, which was not opened. The statement in §2.1 is the standard one.
- Schauenburg's Theorem 5.5: not readable; cited as the supplier's §7.2 cites it.
- The 44 case proofs of the appendix and the computer logs they rest on were not checked, only their headings, pages and the tools of §A.2.
- Andruskiewitsch–Vay (the construction of the lifting map) and arXiv:2411.02304 were not opened; neither carries a target here.

## Source issues

- **Gap** in arXiv:1605.03113 at Remark 2.2, p. 8, and Lemma 3.5, p. 12: the source says the quotient by all relations except Cartan root powers is the distinguished pre-Nichols algebra and applies its power-subalgebra theorem; it should be: that quotient with the Serre relations of Angiono's Definition 3.1 added (type A₂ at −1 differs); affects the proof.
- **Error** in arXiv:1605.03113 at Lemma 5.5, p. 17: the source says every isomorphism maps each component to a component; it should be: true up to re-choosing one-dimensional components with equal weights and all entries −1, which mix (its Remark 5.4(b)); affects a stated result.
- **Error** in arXiv:1605.03113 at Theorem 3.2, p. 11: the source says the final algebra is nonzero if and only if λ lies in R; it should be: nonzero for every λ in R (rank one with `g^N=1` gives a nonzero algebra outside R); affects nothing.
- **Gap** in arXiv:1605.03113 at Theorem 1.1, p. 2: the source does not assume L finite-dimensional, yet applies a generation theorem for finite-dimensional algebras; it should be: L finite-dimensional (over kℤ the divided-power algebra is a counterexample); affects a stated result.
- **Error** in arXiv:1605.03113 at §1.1, p. 3: the source says every stratum consists of primitive elements of the corresponding quotient; it should be: every stratum but the last, which is refined as in arXiv:1509.01622, (3.2)–(3.3) and the proof of Proposition 3.3(a); affects nothing.
- **Misprint** in arXiv:1605.03113 at the proof of Lemma 3.1, p. 11: the source refers to Lemma 2.6; it should be Lemma 2.3, whose condition (2.6) is meant; affects nothing.

## For the human reviewers

- Licence: the Bergman reference entry of the README (line 267) and the pull request's description link to a scan of the 1978 article hosted on a personal course site, not the publisher's or the author's page (C04).
