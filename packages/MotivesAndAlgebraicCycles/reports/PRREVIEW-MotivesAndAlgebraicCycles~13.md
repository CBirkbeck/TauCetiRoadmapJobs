# Review of MotivesAndAlgebraicCycles (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 141 changed lines since `88b1f7a`. I checked the nine added supplier sections (§§6.13, 6.15, 7.20–7.23, 7.25–7.27) and the three added list lines against Deligne–Milne, Esnault–Hai–Sun and Benoist–Wittenberg I, against the consumers that cite them and against the pinned Tau Ceti. Changes are needed for two findings. First, §7.26 says its Steenrod-square identities are taken from Benoist–Wittenberg I §§1.6.3–1.6.4, but those sections state none of them. Second, §7.20 restricts to ℝ a theorem that its source, and this roadmap's own §§7.6a–7.8, state over every real closed field. There are also three small corrections and two format notes on untouched text, none blocking. One error was found in a source: Benoist–Wittenberg I, Proposition 1.22. §7.21 already states the corrected form. Nothing is left for the human reviewers.

## R01 (P2) — §7.26 cites Benoist–Wittenberg I §§1.6.3–1.6.4 for identities those sections do not state

An implementer who opens the source to prove §7.26 will not find what it promises. That covers squares with supports, on pair groups and on free quotients; instability; `Sq^b x = x²`; the Cartan formula with supports; the general Adem relations; and `Sq¹` as the ℤ/4 Bockstein. It also covers the equivariant squares built from the approximations of §7.25 and their independence of `s`. The section nevertheless ends "These identities are taken from the source and are not derived in this section. (Benoist–Wittenberg I, §§1.6.3–1.6.4.)".

Here is what those sections actually contain. §1.6.3 (p.27 of arXiv v3) uses only the ordinary squares `Sq^i : H^k(X(R),ℤ/2)→H^{k+i}(X(R),ℤ/2)`, for which it cites Epstein (1966) and Raynaud. Remark 1.20(ii) uses only the single Adem relation `Sq^{2m+1}=β_ℤ∘Sq^{2m}`. §1.6.4 uses the Cartan formula on `X(R)` (citing Milnor–Stasheff) and Proposition 1.22. No other passage of the paper mentions `Sq`: every occurrence is on pp.27–30. The locator was taken over from AlgebraicTopologyPartII (its "Semialgebraic Steenrod squares" paragraph, line 1705, "BW v3, §1.6.3–1.6.4, pp.27–31"), which has the same defect.

The smallest repair is to replace the closing sentence with the route by which the identities follow. Over ℝ, the comparisons of §7.6a carry them from singular and Borel cohomology, with `H_Z^b(V)=H^b(V,V∖Z)`. Over an arbitrary real closed field, they follow by the spreading-out argument Benoist–Wittenberg I use for identity (1.60) at the end of the proof of Proposition 1.22. The equivariant squares then follow from §7.25 as the section already defines them. Keep Benoist–Wittenberg I §1.6.3 as the locator only for the ordinary squares on `H*(X(R),ℤ/2)`.

## R02 (P2) — §7.20 states over ℝ alone a theorem that its source and this roadmap's §§7.6a–7.8 state over every real closed field

§7.20 is the only unit named for the torsion-free divisor cokernel. Restricted to ℝ, it cannot serve §7.8, which uses that cokernel "for arbitrary real closed `R`" (line 1561). Nor can it serve any consumer working over a non-Archimedean real closed field, which is the setting of §7.6a ("For every real closed `R`"). The restriction follows the one consumer, RealSurfacePeriodIndex, which works over ℝ.

Benoist–Wittenberg I, Proposition 2.9 (p.34 of arXiv v3; p.39 of the published version), proves that the cokernel of `cl: Pic(X)→H_G²(X(C),ℤ(1))` is torsion-free for every smooth variety over an arbitrary real closed field. Properness is assumed only for the proposition's second assertion, the surjectivity. §7.20 instead opens "Let `X` be a smooth separated scheme of finite type over `ℝ`, not necessarily proper, and `G=Gal(ℂ/ℝ)`."

The repair is one sentence. State it for a real closed `R`, `C=R(i)` and `G=Gal(C/R)`, with target `H_G²(X(C),ℤ(1))` of §§7.6a–7.6b. Then say "For proper `X` this is the divisor-cokernel statement used in §7.8". The two Checks remain instances (`Spec R`; the anisotropic conic over ℝ), and RealSurfacePeriodIndex §§5.6, 5.8 and 8.9 apply it with `R=ℝ` unchanged.

## C01 — §§7.25 and 7.27 attribute to Benoist–Wittenberg I more than it states

A reader who checks either section against its source finds less than is claimed.

- **§7.25.** It says the approximation "is an isomorphism for `i<s` and injective for `i=s`, compatibly with the equatorial inclusions …, with restriction to invariant opens and with extension of real closed fields". It adds "This approximation is taken from the source" (§1.1.5, (1.17)). Equation (1.17) gives only the isomorphism for `i<n`, by the spectral sequence (1.3) and the Leray spectral sequence of the projection.
- **§7.27.** Its vanishing is for an arbitrary equivariant sheaf `F`, whereas §1.1.3, (1.8)–(1.9) treats only constant coefficients `M`, a G-module.

Both extensions are true by the routes the source names, and I verified them.

- **Injectivity at `i=s`.** In the Leray spectral sequence of `V×S^s→V`, only the rows `0` and `s` are nonzero. Nothing reaches `E^{s,0}`, so `H^s_{G,Z}(V,F)=E_∞^{s,0}` injects.
- **Arbitrary `F`.** At a fixed point, the stalks of `H^q(G,F|_U)` and of `H^q(G,j_!j^*F)` are zero. Over a free orbit, they are the cohomology of an induced module, which is zero for `q>0`. So (1.3) reduces both groups to a semialgebraic space of dimension `2d`.

The repair is to say this in each section: "the source states the isomorphism for `i<s`; injectivity at `i=s` and the compatibilities follow from the same Leray spectral sequence, whose rows are `0` and `s`", and "the source states the case of constant coefficients; the general case follows by the same spectral sequence (1.3)".

## C02 — The supplier contracts name the Tau Ceti declarations of §6.13 but not those of §6.15

The sentence added to the Tau Ceti paragraph of `## Exact supplier contracts` (line 1948) lists `TauCeti.Tannaka.bialgHomOfFunctor` and `TauCeti.Tannaka.fiberIsoCorestrict` for §6.13. It does not list the three declarations §6.15 cites: `TauCeti.CommHopfAlgCat.IsShortExact` (module `Algebra/AlgebraicGroup/HopfIdeal/Quotient/Kernel/Exact`), and `TauCeti.CommHopfAlgCat.IsShortExact.fixedSubcomodule` and `TauCeti.CommHopfAlgCat.IsShortExact.existsUnique_comoduleFactor` (module `Algebra/AlgebraicGroup/Representation/Normal/ShortExact`). One more sentence would list them.

## C03 — The added sentence gives a second Tau Ceti commit in the same subsection

The sentence appended at line 1948 ends "both are at the repository's Tau Ceti pin `f98bd9c`". The subsection's opening, line 1944, still says "The library contracts use Mathlib `6b7abb3` and Tau Ceti `a91d3aa`". So the subsection now names two Tau Ceti commits. The lake manifest pins `f98bd9c` (and Mathlib `9a422c5`). Dropping the pin clause from the new sentence would remove the conflict. Line 1944 itself is untouched text, for a separate pull request.

## N01 — Untouched text: §0.5a (`README.md`, line 148): the nested-support sequence (1.1.1) of Bloch–Ogus is on printed p.183 alone

The locator reads "(1.1.1), pp.182–183"; this is the earlier review's N01, still unrepaired.

## N02 — Untouched text: §6.3 (`README.md`, line 1202): the closed-immersion half of its Deligne–Milne Proposition 2.21 criterion is proved at the Tau Ceti pin

The pinned Tau Ceti proves it as `CoalgHom.surjective_iff_forall_exists_mono_epi` (module `Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective`), with `TauCeti.CommHopfAlgCat.isClosedImmersion_hopfSpec_map_iff`. An *In Tau Ceti:* line in §6.3 would record it. §6.13 item 1 rests on it.

## Previous findings

The previous report (of pull request #4615 at `64fcdc7`) had no finding R01, … . Its C01 concerned that pull request's description and does not apply here. Its N01 is not repaired (line 148 still reads "(1.1.1), pp.182–183") and lies in untouched text: it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §6.13 items 1, 3, 4: `ρ_ψ`, closed immersion, conjugation under `gψ` | `A=id`; `𝔾_m→GL₂`, `t↦diag(t,1)`, `g` the permutation matrix | `H=G`, `ρ=id`; image `{diag(t,1)}`, after `gψ` image `{diag(1,t)}=g·image·g⁻¹` | True; a `ψ`-independent model is refuted by the second Check |
| §6.13 item 2, image as stabilizer of all `ψ_V(ω(W))` | `SL₂⊂GL₂`: `V` defining; `V=det⊕1`, diagonal line | Subobjects of `A(V)`: `0`, `V`, stabilizer `GL₂`; diagonal `(x,x)↦(det g·x,x)`, stabilizer `SL₂` | True; one `V` does not suffice, as the Check says |
| §6.13 item 6, quotients | `π=det:GL₂→𝔾_m`, `A` restriction to `SL₂` | `⟨A∘π*⟩` = trivial `SL₂`-representations; `H_Q=1=det(SL₂)`; full and subobject-closed, so `H→H_Q` faithfully flat | True; Deligne–Milne Prop. 2.21(a), p.25 |
| §6.15 kernel criterion | `L=1,p=id`; `L=G,Q=1`; `U⊂SL₂,Q=1`; `B⊂SL₂`, char 0 | All hold; all hold; (1) holds, (2) fails, since `V^U=ke₁` is not `SL₂`-stable; (1),(2) hold, (3) fails: `χ₋₁=k²/ke₁` is no subobject | True; matches Esnault–Hai–Sun Thm A.1(iii), pp.20–21 |
| §6.15 Tau Ceti half | `IsShortExact` fields; `fixedSubcomodule`; `existsUnique_comoduleFactor` | faithfully flat `p`, surjective `i`, `ker i`=kernel Hopf ideal; `M^N` a `G`-subcomodule; its coaction descends along `p` | As stated: necessity of (2) and one direction of (1) |
| §7.20 torsion-free cokernel (R02) | `Spec ℝ`; anisotropic conic `x²+y²+z²` | `Pic=0`, `H²(G,ℤ(1))=0`; Hochschild–Serre `d₃:ℤ→H³(G,ℤ(1))=ℤ/2` onto, `H_G²=2ℤ`, `cl(𝒪(1))=2`, cokernel `0` (invariants target: `ℤ/2`) | True; source covers every real closed `R` → R02 |
| §7.21 Steenrod-conjugated pushforward | `id`; real point in `ℙ¹`; `Spec C→Spec R` | identity; `β=ωa` (`Sq a=a`); norm `=2=0`, `Y(R)=∅` | True |
| §7.21 against Prop. 1.22's display | `Y=S²_aff/±1`, `Y(R)=ℝP²`, `α`=double cover, `n=1`; `X=Y×ℙ¹`, `f=Y×{0}` | Direct: `f_*α|=ω(a×t)`, `β₃=0`. Full `Sq⁻¹(a)=a+a²` gives `β₃=0`; truncated display gives `β₃=a²×t≠0` | README right; source display wrong (Source issues) |
| §7.22 quotient | `𝔸¹`; `x²+1`; `Spec R`; `(0,0,1,±1)` on `𝔸²` | `q=(a,b²)`: closed half-plane, boundary `X(R)`; one free orbit; fixed point; `b₁²,b₂²` equal, `b₁b₂=±1` | True; `q_j` proper with orbit fibres |
| §7.23 descent, `j_!`, induced coefficients | free orbit; fixed point; `Spec R` pair group | `H_G^q=ℤ,0,0,…`; `H_G²(ℤ)=𝔽₂`, `H_G²(ℤ[G])=0`; `U=∅`, pair group `0` | True; stalks of `R^q(π_*−)^G(j_!F)`: `0` at fixed points, induced over free orbits |
| §7.25 Borel approximation | point, `s=1`, `ℤ`; point, `s=2`, `ℤ(1)`; `Z=∅` | `H¹(ℝP¹)=ℤ` vs `H¹(G,ℤ)=0`; `H¹(ℝP²,ℤ̃)=𝔽₂=H¹(G,ℤ(1))`; `0=0` | True; injectivity at `i=s` not in source (C01) |
| §7.26 squares (R01) | `ℝP²`; circle; point; Adem `a=1,b=2` and `a=b=2` | `Sq¹a=a²`, `Sq²a=0`; `Sq¹=0`; `Sq¹ω=ω²`; `Sq¹Sq²=Sq³`, `Sq²Sq²=Sq³Sq¹` | Formulas true; cited source states none → R01 |
| §7.27 vanishing above `2d` | `Spec R`; `𝔸¹`; `Spec C` over `R` | all `0`, identity; iso `H^q(G,ℤ)→H^q(G,ℤ)`; `ℤ→0` at `q=0`: onto, not injective | True; long exact sequence gives iso for `q>2d`, onto at `2d` |
| Added consumer line (1921) | Nine cited section ids | AdmissiblePairs §2.5 (446, 469) and §6.3 (976, 999); SheafConvolution §2.2 (426, 434); RealSurfacePeriodIndex §§5.6, 5.8, 8.9; AlgebraicTopologyPartII §§6.1, 8.1, 12.1, Layer 12 | True; all later in the merge order |
| Added contract sentence (1948) and reference (2063) | Tau Ceti at `f98bd9c`; Esnault's page | `bialgHomOfFunctor : H₁ →ₐc[k] H₂`, `fiberIsoCorestrict : U ≅ corestrict …`; Thm A.1 on printed pp.20–21 | True (C02, C03 on the contract sentence) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.20 | SchemeAndStackFoundations §5.1 | yes, on main | yes: `Pic ≅ CH_{n−1}` for integral locally factorial `X` (`chow_divisorClass_comparison`, `picardToClassGroup`); smooth `X` componentwise | none |
| §6.13 | Tau Ceti `TauCeti.Tannaka.bialgHomOfFunctor` | yes, `Representation/Tannaka/Functoriality` | yes: bialgebra map from a lax monoidal functor with monoidal fibre iso, over a field | none |
| §6.13 | Tau Ceti `TauCeti.Tannaka.fiberIsoCorestrict` | yes, same module | yes: `U ≅` corestriction; monoidality is §6.13's target | none |
| §6.15 | Tau Ceti `TauCeti.CommHopfAlgCat.IsShortExact` and its `fixedSubcomodule`, `existsUnique_comoduleFactor` | yes | yes, for the half the section attributes to them | C02 |

- Source locators checked against the text: 9. Deligne–Milne Prop. 2.21, p.25 (line 1140). Esnault–Hai–Sun Thm A.1(iii), pp.20–21 (lines 781–800, proof to line 879). Benoist–Wittenberg I, arXiv v3: §1.1.3 (1.8)–(1.9) (lines 372–386); §1.1.5 (1.17) (lines 456–470); §1.6.3 (lines 1052–1096); §1.6.4 with Thm 1.21 and Prop. 1.22 (lines 1097–1230); Prop. 2.9 (line 1361). Prop. 1.22 compared with the published version (author copy, p.33, line 1249). No README locator is flagged unverified. Of the seeded sample, §6.15 and §7.22 are in changed text (§7.22 has no locator, and its derivation was checked); the others are untouched.
- Library declarations opened at Tau Ceti `f98bd9c`: `Representation/Tannaka/Functoriality` (`bialgHomOfFunctor`, `fiberIsoCorestrict`); `HopfIdeal/Quotient/Kernel/Exact` (`IsShortExact`); `Representation/Normal/ShortExact` (`fixedSubcomodule`, `existsUnique_comoduleFactor`); `Comodule/Finite/Corestrict/Surjective` (`surjective_iff_forall_exists_mono_epi`); `AffineGroupScheme/ClosedImmersion`.
- Cross-roadmap citations resolved: 10. SchemeAndStackFoundations §5.1; consumers AdmissiblePairsAndPadicHodgeStructures §§2.5, 6.3; SheafConvolutionOnAbelianVarieties §2.2; RealSurfacePeriodIndex §§5.6, 5.8, 8.9; AlgebraicTopologyPartII §§6.1, 8.1, 12.1, with the six gap contracts it addresses to this roadmap (lines 1511–1557).
- Numbering: §§6.11, 6.12, 6.14 and 7.24 are skipped because the base README writes them inside source locators (Li–Liu Definition 6.11; Levine Theorem 6.12, Proposition 6.14; MVW Lemma 7.24). No heading or old line was removed; only line 1948 grows. The added lines carry no gap token, HTML comment, path or hidden character.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/MotivesAndAlgebraicCycles/Suggested.lean`: four `sorry` warnings (lines 88, 102, 118, 141), nothing else. No Lean line changed, and no other file outside the pull request's listed folders.
- Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; nothing shared. The EHS criterion, the reduction to the reconstructed subgroup and the semialgebraic quotients and squares have no other owner on main. NonsymmetricTannakaReconstruction (open) leaves the symmetric case to this roadmap's §§6.1–6.3.
- Downstream use: a full-review step; here, each consumer clause that cites a new section was matched to it (table above). No headline theorem or `Suggested.lean` declaration changed.
- Source independence: changed passages only. I compared 9 passages with 3 sources (Deligne–Milne, Esnault–Hai–Sun, Benoist–Wittenberg I). None is shared beyond statements the mathematics forces (the longest common run is 7 words, in §7.20's one-line statement of Prop. 2.9). Benoist–Wittenberg I has the largest share, 5 of the 7 locators in changed passages. No layer was added, removed or reordered, so contents were not compared.
- Research link: The new Layer 7 units complete Benoist–Wittenberg's (Invent. Math. 2020) semialgebraic equivariant toolkit for the real integral Hodge conjecture, consumed by RealSurfacePeriodIndex. §6.15 is Esnault–Hai–Sun's (2008) exactness criterion for Tannakian group schemes, consumed by SheafConvolutionOnAbelianVarieties. Rests on README §§7.6a–7.8 and References and on those sources, read here.

## Not verifiable

- Delfs, *Homology of locally semialgebraic spaces*, Chapter II, Lemma 9.1, which Benoist–Wittenberg I cite for the vanishing behind §7.27: not in the cache. The extension of the vanishing to arbitrary sheaves was checked by the spectral-sequence argument of C01, not against Delfs.
- Epstein (1966), the source Benoist–Wittenberg I cite for Steenrod squares in semialgebraic cohomology: not read. R01 rests only on what Benoist–Wittenberg I itself states.

## Source issues

- **Error** in Benoist–Wittenberg I at Proposition 1.22, p.33 (arXiv v3, p.29): the display inverts the total square on the truncated ring `⊕_{p≤n} H^p(Y(R))`. It should use the inverse on the whole ring `H*(Y(R))`, as the proof (with `n>2 dim Y+1`) does. The counterexample is `Y=S²_aff/±1`, `X=Y×ℙ¹`, `n=1`, which gives `β₃=a²×t≠0`; it affects a stated result.

## For the human reviewers

- none
