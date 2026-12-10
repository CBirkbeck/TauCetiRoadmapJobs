# Review of ReductiveGroupsPartIII (pull request #4856 at 0eb9d1b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 294 changed lines since `cc01c42`. The change adds seven units (§§2.6–2.9, 3.9, 5.10, 5.11), *In Tau Ceti:* lines on seven completed items, a PadicHodgeTheory supplier contract, and removes one proved statement from `Suggested.lean`; each new statement was computed on degenerate instances, read against its source at the locator and against the supplier sections it cites, and no finding arises, so the folder is accepted. There are five small corrections (a layer guide the new §5.11 contradicts, two theorems named without a locator in their primary source, a hypothesis `p>2` that one case of §5.10 does not need, local copies of library predicates in `Suggested.lean`, and a new supplier the description does not name) and four format notes, none blocking. One point is left as a question to the author (the group for which Noot's theorem is stated); nothing is left for a human to decide.

## C01 — The guide says Layer 5 needs Layers 0–2, but the new §5.11 needs §3.5

In "How to read the build" (line 69) the sentence "Layer 5 needs Layers 0–2" was true on `main`, where no unit of Layer 5 cited Layers 3 or 4. The new §5.11 lists §3.5 on its *Needs:* line (neatness of `γ^m`), and the Layer 5 Dependencies paragraph now says so as well. An implementer planning from the guide would start Layer 5 without Layer 3. The smallest change: "Layer 5 needs Layers 0–2 and, for §5.11, §3.5".

## C02 — Two new targets rest on theorems that are named but have no locator in their primary source

In §5.11 the citation reads "KMPS22, proof of Corollary 2.1.9, p.24, from the theorems of Noot09 cited there". That proof takes the whole statement from Noot's Theorems 1.8 and 4.2 (KMPS22 p.24), while the reference entry for Noot09 lists only §1.5, Theorem 2.4, Lemmas 2.5–2.6 and §3; a reader cannot tell which theorem of Noot is the target. Name them in §5.11 and add them to the Noot09 entry.

In §2.9 the route says "(a) is the theorem of Borel and Tits on compact homogeneous quotients", and the only locator is K17 Corollary 2.1.7, whose proof (p.31) cites Borel–Tits, Proposition 9.3, for this step. The reference list has no entry for Borel–Tits. Add the entry (A. Borel, J. Tits, *Groupes réductifs*, Publ. Math. IHÉS 27 (1965), Proposition 9.3) and cite it at (a).

## C03 — In §5.10 the case `K̃=K` does not need `p>2`

§5.10 assumes `p>2` throughout and then says that for `K̃=K` the statement is the scheme form of the fixer equality of §5.3a. For `K̃=K` the closed immersion `𝒢_x→𝒢′_{x′}` is KZ25 Proposition 2.4.8 (p.15), which has no condition on `p`: only the step through `Res_{O_K̃/O_K}`, Proposition 2.4.10, uses `p>2`, for the root subgroups. As written the roadmap states the case `K̃=K` more narrowly than its source and than §5.3a, which holds for every `p`. One clause repairs it: "for `K̃=K` the hypothesis `p>2` is not needed (KZ25 Proposition 2.4.8)".

## C04 — `Suggested.lean` still defines copies of five predicates that the README now says Tau Ceti has

The new *In Tau Ceti:* lines of §§0.1 and 3.2–3.5 name `TauCeti.HopfAlgebra.classFunctions`, `IsPrimeUnit`, `TauCeti.IsPrimeWeilNumber`, `IsPrimeWeilPoint` and `IsNeatPoint`, while `Suggested.lean` keeps its own definitions of the same five and states the headlines of §§0.6, 3.6 and 3.7 on them. The local `classFunctions` has the same body as the library's (`AlgHom.equalizer conjugationAlgHom includeRight`; the library's is over a commutative semiring). An implementer who proves the headlines on the local copies must then prove each copy equivalent to the library's predicate. Stating `finite_classFunctions_map`, `isPrimeWeilPoint_iff_isPrimeUnit` and `exists_pow_isNeatPoint_dense` on the library's predicates and dropping the copies would avoid that; this is offered, and `IsSerreTorus`, which has no library counterpart, stays.

## C05 — The description does not say that PadicHodgeTheory becomes a supplier of this roadmap

On `main` this README does not mention PadicHodgeTheory. The head adds a supplier contract "From TauCetiRoadmap.PadicHodgeTheory" and cites its §§5.5, 8.3 and 8.4 from §5.11 (§8.4 is itself a new unit of this pull request). The description's table lists §5.11 among the new units but no sentence names the new supplier. A sentence would do: "ReductiveGroupsPartIII gains PadicHodgeTheory as a supplier: §5.11 cites its §§5.5, 8.3 and the new §8.4."

## N01 — The Downstream consumers section still does not say what uses §3.9

The sentence added there names §§2.6–2.9, 5.10 and 5.11 as used by ShimuraVarietiesPartII but not §3.9, which that roadmap cites together with §3.5 for the stable centralizers of Frobenius powers.

## N02 — Layer 2 is titled and introduced as global tori, and four of its units are now local

§§2.6–2.8 are about tori and group schemes over a finite extension of `ℚ_p` and §2.9 about a local field; the layer title, its opening paragraph and the guide ("Layer 2 is the global theory of tori") do not mention them. A clause in the guide ("and, in §§2.6–2.9, the local integral statements on R-smooth tori and compact quotients that ShimuraVarietiesPartII uses") would let a reader find them.

## N03 — §5.11 does not say which isocrystal `D` is

"The isocrystal of `A_v`" can be read as the covariant or the contravariant one. The frame `V^∨⊗ℚ_{q^m}≅D⊗ℚ_{q^m}` and the Check's value `T²−(2/5)T+1/5` fix it as `H¹_cris(A_v/W(F_q))[1/p]`, on which the linear Frobenius of `y²=x³+x` over `F₅` has characteristic polynomial `T²−2T+5`; saying so at the definition would spare the reader the computation.

## N04 — Untouched text: about 60 source locators give line numbers of a text extraction

Locators such as "KZ25 lines 2091–2096" name places in a file a reader does not hold; the section and printed page beside each already suffice. This text is on `main` and is not part of this change; the new units carry no such locator.

## Questions for the author

- §5.11 states the rationality and equality of the Frobenius classes in `Conj′(G)` for `G` the stabilizer of a family of absolute Hodge tensors, which contains the Mumford–Tate group and may be larger. KMPS22 (proof of Corollary 2.1.9) uses Noot's theorems in exactly this form, for the group of a Hodge-type datum. Are Noot's Theorems 1.8 and 4.2 stated for such a `G`, or for the Mumford–Tate group `M` only? In the second case the passage from `Conj′(M)` to `Conj′(G)` needs an argument, since `Out′(M)` need not act through `Aut′(G)`. I could not read Noot's paper (it is cited by locator only), so this is a question and not a remark.

## Previous findings

The previous review, of `cb1d41f`, had no finding. Its remarks at this head:

- C01 (the rational descent of §1.2(a) is proved in the pinned Tau Ceti): repaired. §1.1 and §1.2 carry *In Tau Ceti:* lines naming `Subgroup.conjugatesOfSet_eq_univ_iff`, `TauCeti.finrank_eq_one_of_embeddings_padic` and `AlgHom.exists_ofId_comp_eq_of_padic`; the `sorry` statement and its docstring bullet are gone from `Suggested.lean`, and the docstring says why.
- C02 (five definitions have library counterparts the README does not name): repaired in the README, by *In Tau Ceti:* lines after §§0.1, 3.2, 3.3, 3.4 and 3.5; the offered restatement of the headlines on the library's predicates was not taken (C04 above).
- N01 (Downstream consumers and §3.9): not repaired; N01 above.
- N02 (line numbers of an extraction, untouched text): not repaired; N04 above.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §2.6 R-smooth tori, (1) and (2) | `G_m`, `F̃=F`; norm-one torus of ramified quadratic `K/ℚ_p`, `p` odd; trivial torus | `G_m`: `𝒯^c=𝒯`, component group `ℤ`. Norm-one: `X_*=ℤ`, inertia acts by `−1`, coinvariants `ℤ/2`; `−1=√p/σ(√p)` in the non-identity component; tame, so (1) with one factor. Trivial: `Spec O` | true; KZ25 Prop. 2.4.6 p.14 | none |
| §2.6 definition of an R-smooth group | `G` a torus; `G=GL₂` | torus: centralizer of a maximal `F̆`-split torus is `G`, so the two notions agree. `GL₂`: diagonal torus, split | consistent; KPZ §2.1.4 p.10 | none |
| §2.7 R-smooth centralizers | `GL₂/ℚ_p`; `G` a torus; `SL₂` | `GL₂`: `1→G_m→T→T/G_m→1`, all split. Torus: sequence `1→G→G→1→1`. `SL₂`: `Z=μ₂` is not a torus, hypothesis fails, nothing claimed | true; KPZ Lemma 7.2.11 pp.80–81 | none |
| §2.8 central quotient of the fixer scheme | `GL₂`, hyperspecial vertex; `GL₂`, edge midpoint; `G` a torus | vertex: `GL_{2,ℤ_p}/G_m=PGL_{2,ℤ_p}`. Midpoint: fixer in `GL₂(ℚ_p)¹` is Iwahori (`det [[0,1],[p,0]]=−p`, valuation 1, excluded); quotient connected; fixer of `x_ad` has two components. Torus: `𝒵=𝒯^ft`, quotient trivial | true; closure of `Z_G` in `𝒢_x` is `𝒵^ft` by KZ25 Lemma 2.4.4(2) | none |
| §2.9 compact quotients (seeded sample) | `H=G_m`, `I=1`; `H=GL₂`, `I=B`; `H=I`; anisotropic `H` | `F^×` not compact, `1` contains no Borel of `G_m`. `ℙ¹(F)` compact, `B°=B` not reductive, `I≠H`. `H=I`: point. Anisotropic `H`, `I=1`: quotient compact but no Borel in `1`; excluded by "split" | true; K17 Cor. 2.1.7 and proof, p.31 | C02 |
| §3.9 centralizers of powers | `−1∈G_m`; `diag(2,−2)`; image of `diag(1,−1)` in `PGL₂`; `diag(2,4)`; order `m`; unipotent | eigenvalue group `Λ≅ℤ^r×ℤ/e`, `Λⁿ` torsion free iff `e∣n`. `diag(2,−2)`: relations `(−2k,2k)`, `S={(s,t):(t/s)²=1}`, `e=2`; `γ²=4·1` central. `PGL₂`: `Z(γ)=N(T)`, two components. `diag(2,4)`: `Λ=⟨2⟩`, `e=1` | true in both directions of "`S_n=S°` iff `e∣n`" | none |
| §5.10 stabilizer schemes | `SL₂⊂GL₂`, `K̃=K`; `G=G′=G_m`, `K̃/K` totally ramified of degree `e`; `G=1⊂T′`; `K̃=K`, `p=2` | `SL_{2,O}⊂GL_{2,O}` closed. `G_m→Res G_m`: special fibre units of `k[t]/(t^e)`, dimension `e`, constants closed. `1→𝒯′^ft`: unit section closed. `K̃=K`: KZ25 Prop. 2.4.8 has no condition on `p` | true; KPZ Prop. 2.1.5(3) p.10; narrower than the source for `K̃=K` | C03 |
| §5.11 Frobenius classes in `Conj′` | `y²=x³+x` over `F₅`, `G=GL(V)`, `m=1`; CM elliptic curve, `G` a torus | points `x=0,2,3` and `∞`: 4, `a=2`, `π`: `T²−2T+5`; `π⁻¹`: `T²−(2/5)T+1/5`. Dual of `g` on `V^∨` is `(g⁻¹)ᵗ`, so `γ_{p,m}=π^{−m}=γ^m`. `(1+2i)/(1−2i)=(−3+4i)/5`, not a root of unity: `π⁻¹` neat | consistent with §5.1 and PadicHodgeTheory §8.3; KMPS22 p.24 | C02, N03, question |
| §1.2(a), *In Tau Ceti:* line | `K=ℚ`; `K=ℚ(i)` | `ℚ`: degree 1. `ℚ(i)` embeds in `ℚ_ℓ` iff `ℓ≡1 mod 4`; fails at `ℓ=3,7,11,…`, no finite `S`. Pinned theorem: `[FiniteDimensional ℚ K]`, same hypothesis and conclusion | proved at the pin; statement kept | none |
| §§3.2–3.5, *In Tau Ceti:* lines | pinned definitions read | `IsPrimeUnit`: over `ℚ`, compact closure of `zpowers` at every prime `v≠l`. `IsPrimeWeilNumber`: any field with `Algebra ℚ`, weight in `ℤ`. `IsNeatPoint`: any field over the base; `isNeatPoint_pow_of_isFaithful` takes `hA : torsion killed by m` | each line says what the declaration states, and what is not among them | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | IntegralHeckeAndGaloisDeterminants §0.7 | yes | yes | the invariant coordinate algebra `C_n` under simultaneous conjugation over every commutative algebra; §0.1 uses arity one |
| §1.2 | Chebotarev Layer 10 | yes (completed roadmap) | yes | Dirichlet-density Chebotarev over every number field; `NumberField.Chebotarev.infinite_frobeniusPrimeSet` is in the pinned Tau Ceti (`TauCeti/NumberTheory/Chebotarev/Density/Chebotarev.lean`) |
| §3.2 | ReductiveGroups Layers 1 and 4 | yes | yes | representations as comodules; diagonalizable groups and tori |
| §3.3 | DeligneWeightsAndPurity §§0.1–0.2 | yes | yes | Weil `q`-numbers of integer weight for real `q>1`; products, inverses, powers; the weight is determined by the minimal polynomial |
| §3.4 | AdelicAlgebraicGroups §4.3 | yes | yes | eigenvalues of `σ(g)` lie in the group generated by those of `ρ(g)`, `ρ` a closed immersion, characteristic 0 |
| §3.4 | ReductiveGroups Layer 1 | yes | yes | representations as comodules |
| §3.5 | AdelicAlgebraicGroups §4.3 | yes | yes | `Neat.IsNeatAut` (torsion-free eigenvalue group) and neatness through one faithful representation |
| §3.5 | ReductiveGroups Layer 4 | yes | yes | diagonalizable groups `D(M)` |
| §2.6 | ReductiveGroupsPartII §RG2.3.2 (*neron-lft-model-of-torus*, *neron-finite-type-and-connected-models*, *quasi-tame-group*) | yes | yes | lft, finite-type and connected Néron models over a DVR; quasi-tame groups |
| §2.6 | ReductiveGroupsPartII §RG2.1 (*steinberg-quasi-split*) | yes, RG2.1.1 | yes | `H¹(L,H)=1` for `L` complete or henselian with algebraically closed residue field |
| §2.6 | ReductiveGroupsPartII §RG2.0a.2 | yes | yes | integral Weil restriction and Edixhoven's tame fixed-point theorem, the input of the tame case |
| §2.6 | ReductiveGroups Layer 4 | yes | yes | tori |
| §2.7 | ReductiveGroupsPartII §RG2.3.2 (*quasi-tame-group*) | yes | yes | |
| §2.7 | ReductiveGroupsPartII §RG2.1 (*rational-maximal-unramified-split-torus*) | yes, RG2.1.1 | yes | an `E`-torus whose base change is maximal `Ĕ`-split, with centralizer a maximal torus |
| §2.7 | ReductiveGroups Layers 4 and 6 | yes | yes | |
| §2.8 | ReductiveGroupsPartII §RG2.3.2 (*neron-finite-type-and-connected-models*) | yes | yes | |
| §2.8 | ReductiveGroupsPartII §RG2.3.3 (*bruhat-tits-group-scheme*, *parahoric-group-scheme*) | yes | yes | |
| §2.8 | ReductiveGroupsPartII §RG2.3.4 (*central-extensions-of-parahorics*) | yes | yes | the tame case; §2.8 extends it to an R-smooth kernel, which that roadmap's scope leaves outside |
| §2.8 | ReductiveGroupsPartII §RG2.3.1 (*quotients-over-a-dvr*) | yes | yes | quotient by a flat closed subgroup is a smooth group scheme |
| §2.9 | ReductiveGroups Layers 3, 6 and 7 | yes | yes | quotients, reductive groups, Borel subgroups |
| §2.9 | ReductiveGroupsPartII §RG2.0.2 | yes | yes | topology on points over a local field |
| §3.9 | ReductiveGroups Layers 3, 4 and 7 | yes | yes | closed subgroups and components, `D(M)`, maximal tori, roots, `Z_G(λ)` |
| §5.10 | ReductiveGroupsPartII §RG2.2.3 (*building-field-extension-embedding*) | yes | yes | `B(G,K)→B(G,K′)` for `K′/K` finite |
| §5.10 | ReductiveGroupsPartII §RG2.3.1 (*schematic-closure*, *big-cell-criteria*) | yes | yes | |
| §5.10 | ReductiveGroupsPartII §RG2.3.2, §RG2.3.3 | yes | yes | |
| §5.10 | ReductiveGroupsPartII §RG2.0a.2 (*integral-weil-restriction*) | yes | yes | `Res` of integral models and their points |
| §5.11 | ShimuraVarieties §7.0i | yes | yes | absolute Hodge tensors on abelian varieties |
| §5.11 | AbelianSchemesAndArithmeticModuli §§A4.1, A6.21 | yes | yes | Tate module; Frobenius semisimplicity |
| §5.11 | PadicHodgeTheory §§8.3–8.4 | yes (§8.4 new in this pull request) | yes | crystalline comparison for good reduction; `t_p↦` Frobenius-invariant tensor of `D_cris` |
| §5.11 | PadicHodgeTheory §5.5 | yes | yes | tensor-isomorphism torsor and its Galois class |
| §5.11 | ReductiveGroupsPartII §RG2.1 (*steinberg-quasi-split*) | yes | yes | triviality of the frame torsor over the maximal unramified extension |

- Source locators checked against the text: 14. KZ25 §§2.4.1–2.4.3, Lemma 2.4.4, Props. 2.4.6, 2.4.8, 2.4.10, 2.4.13 (printed pp.13–18; KZ25 lines 550–815); KPZ §2.1.4, Prop. 2.1.5 (p.10), §7.1.12 (p.75), Lemma 7.2.11 (pp.80–81), read in the published text; KP Lemma 4.6.2(2) (p.198); K17 Cor. (2.1.7) and proof (p.31); KMPS22 §2.1.5 (pp.22–23), §2.1.8 and proof of Cor. 2.1.9 (p.24; KMPS22 lines 1011–1110).
- Library declarations opened at the pin: 45 names of the *In Tau Ceti:* lines and the §3.9 contract, all found under the names and namespaces the README gives (`TauCeti/Algebra/AlgebraicGroup/Hopf/ClassFunction/Basic.lean` and `BaseChange.lean`, `PrimeUnit.lean`, `Representation/PrimeWeilPoint.lean`, `Representation/NeatPoint.lean`, `Smooth/CharZero.lean`, `DiagonalizableGroup/Centralizer/Smooth.lean` and `Tangent.lean`, `Dynamic/Levi/Centralizer.lean`, `TauCeti/NumberTheory/WeilNumber/Prime.lean`, `TauCeti/NumberTheory/Chebotarev/PadicEmbedding.lean`, `TauCeti/GroupTheory/Subgroup/ConjugatesOfSet.lean`).
- Cross-roadmap citations resolved: 31 rows above, all at this head; ShimuraVarietiesPartII cites §§2.6–2.9, 3.9, 5.10 and 5.11 of this README and all exist. `Neat.IsNeatAut` of §3.5 (untouched) is a proposed name of AdelicAlgebraicGroups §4.3, where it stands.
- Record: against the README at `cc01c42` no heading, layer or item is removed or retitled; §1.2(a) keeps its statement and loses only the backticked name that `Suggested.lean` no longer declares.
- Dependency check: `depcheck: 30 roadmaps, 152 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartIII/Suggested.lean`: five `sorry` warnings (lines 98, 115, 133, 215, 227), nothing else. The change to the file is the removal of one theorem and its section comment; the eleven remaining signatures are those already compared with the README and none lost a binder. The one-tactic probe was not repeated on the five unchanged theorems.
- Pull request text: the description's paragraph on this roadmap (Jordan's lemma, both parts of §1.2, §0.1, §§3.2–3.5, the dropped `finrank_eq_one_of_embeddings_padic`, definitions and §§3.6–3.7 unchanged) agrees with the head. Its table of new units, as the body now stands, lists §§2.6–2.9, §3.9, §5.10 and §5.11, which agrees with the head; an earlier state of the body listed §3.9 only. Changes outside the folder lie in the roadmap folders the pull request owns.
- Automatic checks: all passed on this head; one note on `import Mathlib`, not raised.
- Downstream use: not repeated (a review of the change); the consumer of the new units, ShimuraVarietiesPartII, cites each by section.

Overlap check: read ShimuraVarietiesPartII, ReductiveGroupsPartII, BunGAndNewtonStrata; R-smooth tori, the exact sequence for an R-smooth kernel and the fixer immersions (§§2.6–2.8, 5.10) are owned here, and ReductiveGroupsPartII's scope names all three as outside it; ShimuraVarietiesPartII restates the definition of R-smoothness in its conventions and consumes the rest; BunGAndNewtonStrata shares nothing. GeometricSatakeAndFusionPartII still declares a contract on ReductiveGroupsPartII for the R-smooth fixer immersions that §§2.7 and 5.10 here now state.

Source independence: changed passages only; 7 passages compared with 5 sources (KZ25, KPZ, KP, K17, KMPS22), none shared beyond statements the mathematics forces (longest run about ten words, "an extension of an R-smooth torus by an R-smooth torus"); of the new locators KZ25 has the largest share, 5 of 14; contents not compared, since no layer is added, removed or reordered. Noot09 and Borel–Tits were not read.

Research link: §§2.6–2.8 and 5.10 are the R-smoothness results of Kisin–Zhou (2025, §2.4) that Kisin–Pappas–Zhou (2026) use for integral models of Shimura varieties of abelian type; §5.11 is Noot's (2009) independence of ℓ as used by Kisin–Madapusi Pera–Shin (2022). Rests on the README and the sources read.

## Not verifiable

- Noot09 (cited by locator only): the theorems behind §5.11 were read only as KMPS22 quotes them in the proof of Corollary 2.1.9; see the question above.
- Borel–Tits, Proposition 9.3: not in the reference list and not read; §2.9(a) was checked as K17 uses it.
- The date "27 August 2016" of the K17 manuscript could not be read from the text; the corollary number and page were.

## Source issues

- none

## For the human reviewers

- none
