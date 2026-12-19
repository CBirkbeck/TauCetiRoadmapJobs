# Review of PositivityOfUniversalPairings (pull request #7249 at 5b8c08e)
**Verdict:** needs changes

**Summary.** Changes are needed, for five findings. On the mathematics: the proof plan of Theorem A has no statement for pairs in which exactly one side is `T² × I` or `K̃`, and the route of §14.2 contains a false identification of 4-manifolds. The Lean file states its two manifold headlines through `sorry`'d copies of another roadmap's bordism category, which that roadmap no longer declares. The other two findings are a supplier the project does not accept (HomotopySpheres) and one copied sentence of the main source. There are ten small corrections and two format notes. The human reviewers are left to weigh how far Theorem A's plan rests on proofs that no refereed source contains.

## R01 (P1) — The two manifold headlines of `Suggested.lean` are stated through `sorry`'d copies of another roadmap's bordism category, so they assert nothing

As stated, an implementer can neither prove nor refute `isPositive_bordGluingData_of_le_two` or `not_isPositive_bordGluingData_four`. The `Category` and `MonoidalCategory` instances on `Bord n` (lines 173 and 176) and `dagger` (line 179) all have body `sorry`. So the types `𝟙_ (Bord n) ⟶ S` and `𝟙_ (Bord n) ⟶ 𝟙_ (Bord n)` that `bordGluingData` (line 187) takes as its bounded and closed objects, and its `glue`, are opaque `sorryAx` terms. The file says the block at lines 130–179 is copied verbatim from TopologicalQuantumFieldTheories' `Suggested.lean`. That file, at the head of its open pull request, no longer declares `BordObj`, `Bordism`, `Bord` or `dagger`. Its module docstring now lists `Bord_n^O` and `Bord_n^SO` as not statable at the pins, because neither smooth collars nor smooth gluing is in Mathlib or Tau Ceti. The README's supplier contract (line 1762) and this file's docstring (lines 15–26) both describe the old file.

The smallest change has three parts:
- delete lines 130–208 (the copied block, `bordGluingData` and the two theorems);
- in the module docstring, name §3.1, §12.3 and §14.4 as not statable at the pins, for the reason the supplier gives;
- drop the last sentence of the TopologicalQuantumFieldTheories contract (line 1762).

The Layer 1 statements are unaffected.

## R02 (P2) — No section proves the `c_S♯` alternative when exactly one of `A`, `B` is `T² × I` or `K̃` with all of its boundary in `S`, which `(PC)` and so Theorem A need

`(PC)` (§7.2, proved in §12.2) is claimed for all distinct connected irreducible pairs with incompressible `S` and no sphere components, and step 1 of §7.2 applies it to arbitrary paired fat half-vertex labels. §§8.4–8.5 exclude every pair in which either side is `T² × I` or `K̃` with all of its boundary in `S` (line 786, "neither of them …", sending these to §8.3). But §8.3 treats only `A = B = T² × [0, 1]` (line 749) and `A = B = K̃` (line 756), with identifications differing by `φ`. Take `A = T² × I` with `S` its two ends, and `B` a cusped hyperbolic manifold with the same two boundary tori. This pair meets the hypotheses of `(PC)`; here `AA = T³`, `BB` is the double of `B`, and `AB` is `B̄` glued to itself. Yet §8.5 is not available for it, and neither are §9.2's Lemma Schema and §12.2's route, which assume pairs "as in §8.4". On this example `c_S♯` does decide (`t_HH` is `1` on `AB` against `0` and `2`), but nothing states or proves the alternative in general.

The smallest change is to add the mixed pairs to §8.3. A proof could use that `T³` and `M(−2, 0; )` have `Σ −χ° = t_HH = t_SH = 0`, `Σ eg = 2` and `n = 1`. Alternatively, narrow the exclusion at line 786 to pairs with both sides of this kind, and check that §8.4's Lemma and §8.5 cover the rest.

## R03 (P2) — §14.2 says `#_r (ℂP² # ℂP²‾)` "after one stabilization is" `#_{r−1} (ℂP² # ℂP²‾) # (S² × S²)`, which is false

The second Betti numbers differ (lines 1595–1596). One stabilization (`# S² × S²`) gives `b₂ = 2r + 2`, while `#_{r−1} (ℂP² # ℂP²‾) # (S² × S²)` has `b₂ = 2r`. What the route needs holds without stabilization when `r ≥ 2`. Since `(S² × S²) # ℂP² ≅ 2ℂP² # ℂP²‾`, we get `#_r (ℂP² # ℂP²‾) ≅ #_{r−1} (ℂP² # ℂP²‾) # (S² × S²)`; equivalently, slide one twisted 2-handle of `H` over another. The realization step can then be run on that manifold, as the route intends. For `r = 1` the two sides have odd and even forms.

The smallest change: write "which for `r ≥ 2` is diffeomorphic to …, by sliding one twisted 2-handle over another", and say how `r = 1` is brought to this case.

## R04 (P2) — §14.2 takes handle cancellation and handle slides from HomotopySpheres, which the project does not accept as a supplier

HomotopySpheres is on the project's list of roadmaps that may not be cited as suppliers, so this supplier edge cannot stand. It appears in the route (lines 1602 and 1616), in the *Needs:* line (1622) and in the contract at line 1856. The facts used are ordered handle decompositions, cancelling a pair whose spheres meet in one point, and handle slides. CerfTheory §3.2a on main states all three, and the section is still there at the head of the open revision of CerfTheory. The smallest change: cite CerfTheory §3.2a in these places, and replace the `From TauCetiRoadmap.HomotopySpheres` contract with a `From TauCetiRoadmap.CerfTheory` one.

## R05 (P2) — §12.1 reproduces a 21-word sentence of Calegari–Freedman–Walker's proof of Lemma 6.25

Lines 1396–1397 quote, in quotation marks, CFW's sentence (proof of Lemma 6.25, p. 68; CFW line 3163) that a vertical JSJ torus has a vertically fibred piece on at most one side in `AA`, and so also in `AB`. That is 21 consecutive words of the source. The smallest change is to put the point in the roadmap's own words, for instance: "two vertically fibred pieces never meet along a vertical JSJ torus of `AA`, hence of `AB` (Calegari–Freedman–Walker, proof of Lemma 6.25)".

## C01 — §2.1 locates the pair pairing and the tangle pairing at FKNSWW "equation (1) and §2"

In FKNSWW, equation (1) is the bilinear pairing of manifolds and §2 is Theorem 2.1. The pair pairing and the tangle pairing are equations (4) and (5), both in §1 (line 248). The fix is to write "(FKNSWW, §1, equations (4) and (5))".

## C02 — §14.5 puts quotation marks around wording that FKNSWW's Theorem 4.2 does not use

Line 1691 gives the published statement as "smoothly s-cobordant closed oriented 4-manifolds". FKNSWW's Theorem 4.2 reads "smoothly s-cobordant 4-manifolds", and the orientation assumption is in the first sentence of its proof. Either quote the theorem as printed or drop the quotation marks.

## C03 — §12.1 attributes to Calegari–Freedman–Walker an omitted solution that their computation does not omit

Line 1408 says CFW's "statement of the solutions omits" the case `kn = −1`. Their computation in the proof of Lemma 6.25 takes `P` in `R_h` only, because they have just shown that at most one side of the torus is vertically fibred, and there `n = 0` is indeed the only solution. The `kn = −1` case lives only in the two-sided vertical setting that the same paragraph of the README excludes. Say that, and drop "omits".

## C04 — §9.1 cites the wrong items of GeometricConvergenceOfHyperbolicManifolds §5.3

Line 1127 cites "items 3 and 6" for the asymptotic or ultraparallel dichotomy and the unique strictly shortest orthogeodesic. In that section, item 2 gives orthogeodesic classes and the strictly shortest arc, item 5 the cusp-crossing arcs, and item 6 the decomposition of closed geodesics; item 3 is doubling. Cite items 2, 5 and 6.

## C05 — §11.1 asks for fibre slips and Lemma 6.16 to be defined and proved here, although SeifertFiberedSpaces §5.4 states both and this README's Scope leaves them there

Lines 1298–1303 say "Define *fibre slips*" and "Prove (… Lemma 6.16, in the form of SeifertFiberedSpaces §5.4)". SeifertFiberedSpaces owns "fibre slips with … Lemma 6.16 in local and global form", and its §5.4 already includes the application to JSJ decompositions. Write "By SeifertFiberedSpaces §5.4, …", and keep fish equivalence and the statement about `T² × I` pieces as this section's targets.

## C06 — The Downstream consumers paragraph misreports what TopologicalQuantumFieldTheories hands to this roadmap

Line 1705 says that roadmap sends here "every statement about universal pairings in dimensions at most four". Its Scope says this roadmap owns "their positivity in every dimension". Meanwhile, this README's Scope says Kreck–Teichner's dimensions at least five have no owner. Correct the sentence, and align the boundary in one of the two roadmaps.

## C07 — The Mathlib contract names `inner_mul_le_norm_mul_norm`, which does not exist at the pin

Line 1747 cites this name. At the pinned Mathlib, Cauchy–Schwarz is `norm_inner_le_norm` (Mathlib/Analysis/InnerProductSpace/Defs.lean), or `real_inner_le_norm` in the real case.

## C08 — §12.1 uses a conclusion of §8.5 that §8.5's statement does not contain

Line 1404 takes from §8.5 that every JSJ torus crossing `S` meets it in two circles. §8.5 derives this in its route (the `t_SH` step) but does not state it among its conclusions (lines 913–920). Add it there.

## C09 — The module docstring of `Suggested.lean` names only Theorem A and theorem 7.1 among the headlines it does not state

The headlines of §§3.2 (knots and spheres), 4.3–4.4 (graphs), 9.1 (hyperbolic gluing rigidity), 14.3 and 14.5 are absent, and the docstring does not say what each one lacks. Candidates: labelled graphs with cut points and their gluing; knot types and the oriented bordism category; hyperbolic structures with totally geodesic boundary and the real length spectrum; unitary TQFTs on `Bord_4`. Name each with its missing carrier.

## C10 — The description of the pull request describes an earlier treatment of the Seifert fibred complexity

The description says Theorem 4.17 and Lemma 4.22 "omit the Hantzsche–Wendt manifold" and that "the complexity `c_S` needs the Euler genus, the orientability of the base and a pinned fibering of `M(−2, 0; )`". It also lists only a complex value and a missing equality branch against Theorem 3.20. At this head, the first Check of §8.5 shows that CFW's Lemma 4.22, and with it their Theorem 3.20 for `(c_S, c_h, c_a)`, fail for `c_S`, and §8.2 replaces `c_S` by `c_S♯`. A correct line would be: "Calegari–Freedman–Walker's Lemma 4.22, and with it Theorem 3.20, fail for their `c_S` (counterexample in §8.5); the roadmap replaces `c_S` by `c_S♯`, which counts JSJ tori by the types of their adjacent pieces, and proves its Lemma Schema."

## N01 — Pull-request numbers appear in the roadmap

They appear in §14.3 (line 1648), in twelve `### From …` headings of the supplier contracts, and in the docstrings of `Suggested.lean` (lines 16–17 and 133). Cite roadmaps by name only.

## N02 — No declaration of `Suggested.lean` is named in the README

Names such as `GluingData`, `IsDiagonallyDominant` and `isPositive_multisetGluingData` do not appear in the README, so a reader cannot match a prose statement to its formal one. The docstring also mentions `bordGluingDataSO`, which is declared nowhere. Naming the declarations in the corresponding items would fix the first point.

## Questions for the author

- §10.2 asserts that every reflection preserving the fibre induces the same identification `r_*(b_i) ≡ −b_{r(i)}` modulo `f`. What is the argument or source? I could not derive it from SeifertFiberedSpaces §§5.3–5.5.
- In the last Check of §8.5 ("`I`-bundles with hyperbolic base"), how do you get `n − t_SS = 1` on `AB` and the comparison `4` against `2` at `−t_SS`? I could not reconstruct the JSJ decomposition of `AB` from the description.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 pairing, Check | `X = {a, b}`, `glue(a,a)=glue(b,b)=y₀`, `glue(a,b)=y₁` | `⟨a−b,a−b⟩ = y₀+y₀−y₁−y₁ = 2y₀−2y₁`; Lean `pairing` puts `conj(v_a)w_b` at `glue b a`, as Conventions 3 | holds | none |
| 1.2 diagonal dominance ⇒ positive | partial order, `v` with support `{a,b}` | a maximal value among support gluings is a double; its coefficient is `Σ ‖v_a‖² > 0` | true in Lean form | none |
| 1.3 comparison lemma | `a=(5,1)`, `b=(1,5)`, `c=(4,4)`; `J=∅`, `R_A={2}`, `R_B={1}` | `(4,4) < (5,1)`; `(2,1) < max((2,2),(1,1))`; weak alternative: `(5,5)` above `(5,1)` and `(3,10)` | true | none |
| 1.4 monoid with involution | `P={p,q}` swapped, `v=p−q`; `P={p}`, `v=p−1` | `2pq−p²−q²`, `pq` at `(2,0)`, squares at `(2,−2)`; `p²−2p+1`; FKNSWW Lemma 3.2 uses (sum, smaller exponent) | true | none |
| 2.1 manifold pairings | ℂP², ℂP²‾ | signatures `1`, `−1`; FKNSWW defines pairs at (4), tangles at (5), not (1)/§2 | locator off | C01 |
| 3.1 dims 1, 2 | punctured torus vs punctured Klein bottle; two discs vs annulus | `−χ = 2` on all three; `o`: `(2,1)` vs `(2,0)`; components `1` vs `2` | true | none |
| 3.2 knots, spheres | `k` spheres in a block; trefoil, figure-eight | `Â_p # B̂_p‾ # (k−1)S¹×S²`; ρ-orbit sizes `2`, `1` | true | none |
| 4.2 Sylvester estimate | `I+E`, off-diagonal entries below `1/n!` in absolute value; `[[1,2],[2,1]]` | `abs(det − 1) ≤ (k!−1)/(n!)² < 1/2`; `det = −3` | true | none |
| 4.4 graphs along `H` | CFW Thm 6.9, (6.2.1), (6.2.2); theta/barbell at `dim V = 2` | `a²+3b²+3c²+d²` vs `(a+c)²+(b+d)²`, differ generically, equal at `dim 1` | true | none |
| 5.2 `c₁` Check | `F = ℤ/2`; solid tori, meridians μ, λ | `Z(S¹×S²)=2/2=1`, `Z(S³)=1/2`, `AB=S³` | true | none |
| 6.1 `c₂` | CFW Lemma 3.18 counts; genus-`g` handlebodies | `r(AA)=2a₁+b₁`, `r(AB)=a₁+a₂+b'`; `c₂'(#_g S¹×S²)=(0,g)` | true | none |
| 7.1 counterexample to CFW Thm 3.27 | `P=L(7,1)`, `R=L(5,1)`, `S=∅` | divisors all `{P,P̄,R,R,R̄,R̄}`; `c_κ(AB)=((2,−2),(1,−1),(1,−1))`, `c_κ(AA)=((2,0),(2,0))`; `1≢−1` mod 5, 7 | true | none |
| 7.2 CFW Claim subcase | `R_A={3}`, `R_B={2}`, `(10,10,10)`, `(0,1,0)` | `p_BB=(10,2,2,1) < p_AB=(10,3,2,0) < p_AA=(10,3,3,0)` | CFW step false, Claim holds | none |
| 8.4 base orbifold term | cut along `r` arcs; zero-κ pieces | `Σχ(p)=χ+r`, `Σa=a+2r`; rectangle, `D(2)` cap, `D(2,2)`, annulus give κ `0`; `Σ eg = 2(n−t_SS)−t_SH−Σχ°−C` | true | none |
| 8.5, CFW `c_S` fails 4.22 | `Z` over `D(2,3)`, frontier pairings swapped | `m=3+2=5` and `4+1=5` (slot count); `m'` 2 vs 1; `Σ−χ°=7/3`; `t_SH` 2 vs 1 | CFW fails, `c_S♯` ok | none |
| 8.3/8.4 mixed pairs | `A=T²×I`, `B` two-cusped hyperbolic | `t_HH`: `AA` 0, `BB` 2, `AB` 1; no section states the case | gap | R02 |
| 8.3 Euclidean gluings | `φ=−I`, order 3,4,6, Anosov; `K̃` with `f₁↔f₂` | `o` 0 vs 1; `eg` 0 vs 2; `Σ eg` 0 vs 2; HW `eg` 1 vs 2 | true | none |
| 9.1 cusp term | `⟨1, s+iH⟩`, `h_A ≠ h_B` | `Θ=√HΣe^{−πH(k²+n²)}cos2πnks ≤ g(H)`; FaulhuberSteinerberger Thm 4.1: `sθ'/θ` strictly increasing | true | none |
| 9.2 count `q` | `a`, `b` components of `A_C`, `B_C` | `2f_A+a`, `2f_B+b` vs `f_A+f_B+j`, `j ≤ min(a,b)` | true | none |
| 10.1 vector spaces | kernels of `GL(2,ℤ)→GL(2,ℤ/m)` | intersection trivial | true | none |
| 11.3 CFW Lemma 6.22 | `O=0`, `O'=−I`, `x=−y` | `⟨x,O'y⟩ = ‖x‖² > 0 = max`; with `O'⪰0`, CS on `O'` gives strict bound | CFW false, fix true | none |
| 12.1 reflections | `U_nPU_n⁻¹`, `P=diag(1,−1)`, `[[1,0],[2k,−1]]` | `[[1,−2n],[0,−1]]`; upper right `−2n(1+kn)`; `Q=[[−1,0],[2k,1]]` at `kn=−1` | true | C03, R05 |
| 12.2 equality branch | `H ⪰ 0` | `Re⟨x,Hy⟩ ≤ (⟨x,Hx⟩+⟨y,Hy⟩)/2`, equality iff `H(x−y)=0` | true | C08 |
| 13.1 involution counterexample | `F×S¹`, four holes, `θ_h`, `θ_v` | `b_θ = 1 + 2 = 3` each; hole pairings differ; `ψθ_vψ⁻¹=θ_h` near outer torus | valid | none |
| 14.1 exotic pair | `K3#ℂP²‾`, `3ℂP²#20ℂP²‾` | rank 23, σ `−17`, `b₂⁺` 3 vs `b₂⁻(Q)=20` | true | none |
| 14.2 odd forms | `#_r(ℂP²#ℂP²‾)` | `b₂` `2r+2` after stabilization vs `2r`; `⟨1⟩⊕⟨−1⟩`: `a²=b²` forces `b−a ∈ {0, 2b}` | false sentence | R03 |
| 14.3 TQFT theorem | `e^{iασ}` on ℂP², ℂP²‾ | `S⁴−S⁴−S⁴+S⁴=0`; `e^{±iα}` differ iff `α∉πℤ` | true | none |
| 14.5 s-cobordism | FKNSWW Thm 4.2 text; ℂP²×I | statement lacks "closed oriented"; ends ℂP², ℂP²‾ if unoriented | true | C02 |
| Headline: Theorem A (§12.3) | chain §7.2 ← §12.2 ← §§8.5, 9.2, 12.1 | covered except mixed `T²×I`/`K̃` pairs; Lean not statable (no `Bord^SO` in supplier) | gap | R02 |
| Headline: dim-4 non-positivity (Lean) | `not_isPositive_bordGluingData_four` | `Hom` types are `sorryAx`; neither provable nor refutable | vacuous | R01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | TopologicalQuantumFieldTheories §1.4 | yes | yes | `Bord_n^O`, `Bord_n^SO`, dagger |
| 2.2 | TopologicalQuantumFieldTheories §§3.1, 3.2 | yes | yes | Hermitian/unitary Check; `Z(A∪B̄)=⟨Z(B),Z(A)⟩` |
| 3.1 | GeometricTopology §1.7 | yes | yes | surface classification |
| 3.2 | GeometricTopology §§4.9, 8.1, 8.2 | yes | yes | knot and 3-manifold prime decomposition |
| 5.2 | TopologicalQuantumFieldTheories §§3.2, 8.4, 11.1 | yes | yes | (3.2.2) form, DW package, separation |
| 5.2 | GeometrizationAndItsConsequences §7.4 | yes | yes | residual finiteness |
| 6.1 | SphereSystemsInThreeManifolds §§1.2, 2.1–2.4, 3.2–3.4 | yes | yes | sum graphs, relative theorem |
| 6.1, 7.1 | GeometricTopology §§8.1–8.2 | yes | yes | |
| 7.2 | CharacteristicSubmanifoldsOfThreeManifolds §3.1 | yes | yes | gluing lemma |
| 7.2 | SphereSystemsInThreeManifolds §2.4 | yes | yes | relative realization |
| 8.1 | CharacteristicSubmanifoldsOfThreeManifolds §§4.3, 6.4 | yes | yes | §6.4 hands Conventions 4.14–4.18 here |
| 8.1 | SeifertFiberedSpaces §§3.2, 3.4, 5.1, 5.2 | yes | yes | §5.2 excludes HW, `M(−2,0;)` |
| 8.2 | SeifertFiberedSpaces §§1.2, 3.1–3.4 | yes | yes | |
| 8.3 | CharacteristicSubmanifoldsOfThreeManifolds §6.4 | yes | yes | |
| 8.3 | SeifertFiberedSpaces §§3.3, 5.1–5.3 | yes | yes | HW over `P²(2,2)` Check |
| 8.4 | CharacteristicSubmanifoldsOfThreeManifolds §§4.1, 4.3, 6.2–6.6 | yes | yes | §6.3 embedded form, pared acylindricity; §6.6 even circles |
| 8.4 | GeometrizationAndItsConsequences §5.1 | yes | yes | doubles |
| 8.4 | GeometricTopology §8.4 | yes | yes | vertical/horizontal |
| 8.4 | GeometricTopologyPartII §§8.1, 8.2 | yes | yes | |
| 8.4, 8.5 | SeifertFiberedSpaces §§1.2, 3.1–3.4 | yes | yes | |
| 8.5 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 5.2, 8.2 | yes | yes | for the Check only |
| 8.5 | GeometrizationAndItsConsequences §5.3 | yes | yes | for the Check only |
| 9.1 | GeometricConvergenceOfHyperbolicManifolds §§5.2, 5.3 | yes | yes | item numbers off |
| 9.1 | GeometrizationAndItsConsequences §§5.2–5.3 | yes | yes | |
| 9.1 | GeometricTopology §§7.2, 7.3 | yes | yes | |
| 9.2 | ScalarCurvatureAndHyperbolicVolume §§7.5, 8.5, 8.8 | yes | yes | min-volume form stated |
| 9.2 | GeometrizationAndItsConsequences §§3.4, 5.2, 5.3 | yes | yes | |
| 9.2 | CharacteristicSubmanifoldsOfThreeManifolds §6.3 | yes | yes | |
| 10.1 | GeometricTopology §7.3; GeometricTopologyPartII §8.3 | yes | yes | |
| 10.1, 10.2 | SeifertFiberedSpaces §5.3 | yes | yes | permutations, sign, ADTs |
| 10.3 | GeometricTopology §7.3; KleinianGroups §2.1 | yes | yes | `TauCeti.dirichletDomain` exists |
| 11.1 | SeifertFiberedSpaces §5.4 | yes | yes | states Lemma 6.16 itself |
| 11.1 | GraphManifolds §§2.4–2.6 | yes | yes | |
| 11.1 | GeometricTopology §8.5 | yes | yes | Anosov torus bundle Check |
| 11.2 | SeifertFiberedSpaces §5.5 | yes | yes | change `−L Σ n_j` |
| 12.1 | CharacteristicSubmanifoldsOfThreeManifolds §6.6 | yes | yes | |
| 13.1 | GeometricTopology §1.7 | yes | yes | |
| 14.1 | FourManifolds §§1.3, 2.4, 6.1, 7.2 | yes | yes | blow-up, `E(2)` and quartic |
| 14.1 | IntegralLattices Layer 6 | yes | yes | 6A indefinite classification |
| 14.1 | PositiveScalarCurvature §§3.2, 3.3 | yes | yes | |
| 14.1 | SeibergWittenTheory §§5.2, 8.3 | yes | yes | PSC vanishing, invariance |
| 14.1 | TaubesGromov §§0.2, 9.1 | yes | yes | `SW⁰=Gr`, `E=K` sign |
| 14.1 | ComplexKahlerGeometry §§7.2, 7.4 | yes | yes | |
| 14.2 | TopologicalManifolds §3.5 | yes | yes | both Wall items present |
| 14.2 | TangentialBordism §8.4 | yes | yes | `Ω₄^SO` by signature |
| 14.2 | SurgeryTheory §6.1 | yes | yes | surgery on spheres, effect on `π₁` |
| 14.2 | HomotopySpheres §1.2 | yes | yes | not an admissible supplier |
| 14.2, 14.5 | WhiteheadTorsionAndSCobordism §§3.1, 5.1–5.3 | yes | yes | dimension five argued in the README |
| 14.2, 14.3 | FourManifolds §2.4 | yes | yes | |
| 14.3 | FourDimensionalTorusSurgery §4.4 | yes | partly | closed union only; boundary form a target here |
| 14.5 | FourManifolds §3.2 | yes | yes | finger/Whitney moves |

- Source locators checked against the text: about 76 (CFW about 60, FKNSWW 14, FaulhuberSteinerberger 2), including all 15 sampled targets.
- Library declarations opened at the pins: Tau Ceti `TauCeti.SmoothEmbedding`, `TauCeti.Manifold.Orientation`, `TauCeti.IsPrimeManifold`, `TauCeti.KneserPrimeDecompositionTheorem`, `TauCeti.MilnorPrimeDecompositionTheorem`, `TauCeti.JSJTheorem`, `TauCeti.IsIncompressible`, `TauCeti.MostowRigidity`, `TauCeti.HeegaardSplitting`, `TauCeti.dirichletDomain`, all present; Mathlib `Matrix.PosSemidef.fromBlocks₁₁`, `Matrix.PosDef.det_pos`, `Matrix.det_fromBlocks₁₁`, `Multiset.sort`, `norm_inner_le_norm` present, `inner_mul_le_norm_mul_norm` absent (C07).
- Cross-roadmap citations resolved: 52 citation items in 23 roadmaps, on main or at the open heads, all found.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `sorry` warnings. A `#check @name` file for all 19 declarations matches the README's generality, with no binder lost. The one-tactic probe closes none of the Layer 1 theorems.
- Dependency check: `depcheck: 47 roadmaps, 158 edges, 0 problem(s)`, so no upward or cyclic edge. The flagged automatic checks (`sorry` bodies, the HomotopySpheres citation) are real and appear as R01 and R04.

Downstream use: Theorem A (§12.3, the summary's headline), 6 clauses: closed oriented `S` → TopologicalQuantumFieldTheories §1.4; `Ṁ(S)` → §1.4 morphisms `∅ → S`; gluing → §1.4 dagger; pairing and positivity → §1.1; diagonal dominance of `c` → §7.2 given `(PC)`; `(PC)` → §12.2 via §§8.5, 9.2, 12.1, with **no provider** for mixed `T² × I`/`K̃` pairs (R02). Lean: not statable (the supplier has no oriented carrier), as the docstring says.

Downstream use: non-positivity in dimension four (§14.4), 4 clauses: `Bord_4` → TopologicalQuantumFieldTheories §1.4; exotic pair → §14.1; cork → §14.2 (TopologicalManifolds §3.5, SurgeryTheory §6.1, CerfTheory §3.2a in place of HomotopySpheres); lightlike computation → §14.3. Lean: stated through `sorry`'d data (R01).

Downstream use: FKNSWW Theorem 4.1 corrected (§14.3), 4 clauses: unitary TQFT → TopologicalQuantumFieldTheories §3.1; norm identity → §2.2 and TopologicalQuantumFieldTheories §3.2; isometric forms → FourManifolds §2.4; Novikov additivity with boundary → §14.3's own target.

Overlap check: read CharacteristicSubmanifoldsOfThreeManifolds, SeifertFiberedSpaces, GeometrizationAndItsConsequences, TopologicalQuantumFieldTheories, ScalarCurvatureAndHyperbolicVolume, GraphManifolds, GeometricTopology, KnottedSurfaceMovies; shared objects and owners: the bordism categories, TopologicalQuantumFieldTheories §1.4 (R01); fibre slips and Lemma 6.16, SeifertFiberedSpaces §5.4 (C05); the gluing number, SeifertFiberedSpaces §5.5 in abstract form and this roadmap for the JSJ instance; Conventions 4.14–4.18, this roadmap, as CharacteristicSubmanifoldsOfThreeManifolds §6.4 says; universal pairings, this roadmap (C06).

Source independence: 21 passages compared with 3 sources, one sentence shared (R05). Largest share: CFW, 87 of about 125 source citations. Contents compared with CFW §§2–7: Layers 5–13 run parallel to §§3.1–7.1 in the lexicographic order of the complexity. The *Needs:* lines force that order (7.2 ← 5.1, 5.2, 6.1; 9.2 ← 8.4, 8.5; 11.3 ← 10.2, 10.3; 12.1 ← 8.5, 9.2, 11.1; 12.2 ← 7.2, 11.3), except for the place of Layers 5–7 relative to 8–11. The layer scopes are the roadmap's own (Layer 1 added, graphs moved to Layer 4, `c_κ`, `c_S♯` and `Θ` new, CFW §§5.1 and 5.3 left to a supplier). Result: independent.

Research link: the headline targets are the positivity theorems of Freedman–Kitaev–Nayak–Slingerland–Walker–Wang (2005), who posed the question to measure what unitary TQFTs can detect, and Calegari–Freedman–Walker's Theorem A (2010); Kreck–Teichner (2008) settle dimensions at least five. This rests on the README's summary and references, and on CFW §1 and FKNSWW §1 as read.

Scope: mainstream mathematics — the headline targets are stated in CFW, J. Amer. Math. Soc. 23 (2010) 107–188, and FKNSWW, Geom. Topol. 9 (2005) 2303–2317. Venues were read from the arXiv journal references and, for Geom. Topol., from the printed running heads and DOI. No cited author is the pull request's author.

## Not verifiable

- Freedman–Quinn, *Topology of 4-manifolds*, §7.1D (cited in §14.5): a book; no open copy was fetched.
- Wall, *On simply-connected 4-manifolds*, Theorem 2, and *Diffeomorphisms of 4-manifolds*, Theorem 2 (§14.2): J. London Math. Soc. 1964, paywalled.
- Myers 1993, Theorem 1.1, and Hatcher's *Notes*, Theorem 2.3: not fetched; these are only cited through suppliers or a Check.
- CFW's numbering in the published JAMS version: read in arXiv v3 (Version 1.06, June 2009).
- FaulhuberSteinerberger's numbering in J. Math. Anal. Appl.: read in arXiv v3.

## Source issues

- **Error** in CFW at Theorem 3.27, p. 18 (arXiv v3): the source says `c₃` of Definition 3.26 satisfies the Lemma Schema; it should be completed by a term recording components up to reversal, since `(L(7,1)#L(5,1)‾)⊔L(5,1)` against `(L(7,1)#L(5,1))⊔L(5,1)‾` ties every term; affects a stated result.
- **Error** in CFW at the proof of Theorem 3.27, Claim, subcase `x_BB > u'_AA`, p. 19 (arXiv v3): the source says `p_BB > p_AB` follows; it should be dropped, since `R_A={3}`, `R_B={2}`, pairs `(10,10,10)`, `(0,1,0)` give `p_BB < p_AB`; affects the proof.
- **Misprint** in CFW at the proof of Theorem 3.27, subcase `x_BB ≤ u'_AA`, p. 19 (arXiv v3): the source says `x_AB < u'_AA`; it should be `x'_AB ≤ u'_AA`; affects nothing.
- **Error** in CFW at Lemma 4.22, p. 25 (arXiv v3): the source says `c_S(AB) ≤ max(c_S(AA), c_S(BB))`; it should be restricted or the complexity changed, since a Seifert piece over `D(2,3)` with frontier annuli paired differently gives `−m'` of `−1` against `−2`; affects a stated result.
- **Error** in CFW at Theorem 3.20, p. 17 (arXiv v3): the source says `(c_S, c_h, c_a)` satisfies the strict inequality; it should be a different complexity, since the pair of the previous item meets the hypotheses and defeats `c_S`; affects a stated result.
- **Error** in CFW at Theorem 4.17, p. 23 (arXiv v3): the source says `T² × I` and `T³` are the only exceptions off the exceptional list; it should be extended by the Hantzsche–Wendt manifold, whose order-3 symmetry permutes its fibrations; affects a stated result.
- **Error** in CFW at §6.1.1, p. 42 (arXiv v3): the source says each crossing JSJ torus meets `S` in a pair of essential circles; it should be a nonempty even number of circles, which can exceed two; affects the proof.
- **Gap** in CFW at the proof of Lemma 3.8, p. 11 (arXiv v3): the source says the bundle extended as a product over `S` extends over `B`; it should be the restriction of the bundle on `B₀` to the components of `S` in `B₀`; affects the proof.
- **Gap** in CFW at §5.3, p. 32 (arXiv v3): the source says Lemma 5.4 applies directly to cusped manifolds; it should be argued anew, since the proof treats every arc as orthogeodesic and cusp-crossing arcs have none; affects the proof.
- **Gap** in CFW at Theorem 5.23, p. 42 (arXiv v3): the source allows annulus components of `S`; it should be every component of negative Euler characteristic, as the volume theorem it uses needs; affects a stated result.
- **Error** in CFW before Lemma 6.18, p. 65 (arXiv v3): the source says a fibre slip changes `gn` by exactly the integer of Lemma 6.16; it should be `L` times that integer, `L` the fibre pairing; affects the proof.
- **Error** in CFW at Lemma 6.22, p. 67 (arXiv v3): the source says domination gives `⟨x,O'y⟩ < max(⟨x,Ox⟩,⟨y,Oy⟩)`; it should be assumed that `O'` is positive semidefinite, since `O=0`, `O'=−I`, `x=−y` fail; affects a stated result.
- **Gap** in CFW at theorem 7.1, sketch, p. 72 (arXiv v3): the source says `b_θ(X)` determines how `θ` propagates over a Seifert piece; it should be argued otherwise, since two involutions of a four-holed disc times a circle with `b_θ=3` differ; affects the proof.
- **Misprint** in FKNSWW at Lemma 2.3, p. 2306: the source takes a maximum in a partially ordered set; it should be strictly below one of the two doubles; affects nothing.
- **Gap** in FKNSWW at the proof of Theorem 3.1, p. 2308: the source says the sphere case reduces to Lemma 3.2; it should be argued, since gluing along several spheres creates `S¹ × S²` summands; affects the proof.
- **Error** in FKNSWW at Theorem 4.1, p. 2313: the source says homotopy equivalent simply connected 4-manifolds; it should be an orientation-preserving homotopy equivalence, since `e^{iασ}` separates `ℂP²` and `ℂP²‾`; affects a stated result.
- **Error** in FKNSWW at Theorem 4.2, p. 2313: the source says s-cobordant 4-manifolds; it should be an oriented s-cobordism, since `ℂP² × I` joins `ℂP²` to `ℂP²‾` with unoriented ends; affects a stated result.
- **Misprint** in FKNSWW at the proof of Theorem 4.2, condition (1), p. 2314: the source writes the intersection of `M` and `M'`; it should be the union `M ∪ M̄'` along the boundary; affects nothing.
- **Misprint** in FKNSWW at the proof of Theorem 4.2, p. 2315: the source writes a boundary connected sum of copies of `S¹ × S³`; it should be the connected sum `#_k S¹ × S³`; affects nothing.

## For the human reviewers

- Theorem A's plan rests on about fifteen steps the README marks as having no proof in the literature (listed in §12.3), and on its claim that CFW's Lemma 4.22 and Theorems 3.20 and 3.27 are false as published. No refereed source contains these repairs.
- This review recomputed the counterexamples of §7.1, §7.2, §8.5 (first Check) and §11.3, and the Checks. It did not check the full routes of §§8.4–8.5, 10.2 and 12.1, on which Theorem A rests.
