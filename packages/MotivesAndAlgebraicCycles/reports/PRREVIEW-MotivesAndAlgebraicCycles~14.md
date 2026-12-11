# Review of MotivesAndAlgebraicCycles (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 141 changed lines since `88b1f7a`. I checked the nine added supplier sections (§§6.13, 6.15, 7.20–7.23, 7.25–7.27) and the three added list lines against Benoist–Wittenberg I (published version), Esnault–Hai–Sun, the pinned Tau Ceti and the consumers that cite them, and checked that this head repairs the previous review's two findings and three small corrections: it does, all five. No finding remains, so the folder is accepted. There are two small corrections (one on untouched text) and one format note on untouched text, none blocking. Nothing is left for the human reviewers.

## C01 — §7.27's last step, vanishing of sheaf cohomology above the dimension, has no locator and no section that states it

The rewritten route of §7.27 (line 1884) ends "sheaf cohomology on a semialgebraic space vanishes above its dimension". This is the one input of the route that is neither derived there nor attached to a locator, and §7.6a, the only section the needs line cites for the semialgebraic theory, does not list the dimension bound among what it constructs. An implementer has to guess where it comes from, and for arbitrary sheaves rather than locally constant ones.

Benoist–Wittenberg I, §1.1.3, p.12, invoke Delfs, *Homology of locally semialgebraic spaces*, Chapter II, Lemma 9.1 at exactly this step. I read that citation but could not open Delfs, so I do not know whether the lemma is stated for every abelian sheaf. The statement is true in that generality (the cohomological dimension of a spectral space is at most its Krull dimension, and the real spectrum of a `2d`-dimensional semialgebraic space has dimension `2d`). Naming Delfs's lemma after the sentence, as §7.6b already names his Theorem 9.3, would close it; if the lemma covers only locally constant coefficients, a clause saying which statement gives the general case would.

## C02 — Untouched text: `README.md`, `## Exact supplier contracts`, line 1944: the commits named there are older than the pins, and the modules cited for §§6.13 and 6.15 do not exist at the Tau Ceti one

Line 1944 says "The library contracts use Mathlib `6b7abb3` and Tau Ceti `a91d3aa`". The lake manifest pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`. At `a91d3aa` the modules `Representation/Tannaka/Functoriality` and `Representation/Normal/ShortExact`, which the sentences added at line 1948 cite, are absent; at `f98bd9c` they are present, with the five declarations named. For a separate pull request: name the pinned commits on line 1944, or drop the commit names.

## N01 — Untouched text: §6.3 (`README.md`, line 1202): the closed-immersion half of its Deligne–Milne Proposition 2.21 criterion is proved at the Tau Ceti pin

The pinned Tau Ceti proves it as `CoalgHom.surjective_iff_forall_exists_mono_epi` (module `Algebra/Coalgebra/Comodule/Finite/Corestrict/Surjective`). An *In Tau Ceti:* line in §6.3 would record it. This is the previous review's N02, unchanged.

## Previous findings

- R01 (§7.26 cited Benoist–Wittenberg I §§1.6.3–1.6.4 for identities they do not state): repaired. The closing sentence is now "Route: over `ℝ`, the comparison of §7.6a with singular cohomology, applied on `V` and its semialgebraic pairs, identifies `H_Z^b(V,𝔽₂)` with `H^b(V,V∖Z;𝔽₂)` …", then spreading out with the locator "proof of Proposition 1.22, p.35", and §1.6.3, p.31 is kept only "for the ordinary squares on `H^*(X(R),𝔽₂)`". Both pages verified in the published version.
- R02 (§7.20 over ℝ alone): repaired. It opens "Let `R` be a real closed field, `C=R(i)`, `G=Gal(C/R)`, and `X` a smooth separated scheme of finite type over `R`, not necessarily proper", which is the generality of Proposition 2.9 (p.39).
- C01 (§§7.25 and 7.27 attributed too much to the source): repaired. §7.25 now says "The source states the isomorphism for `i<s`" and derives injectivity at `i=s` from the two-row Leray spectral sequence; §7.27 says "The source states the vanishing for constant coefficients, a `G`-module `M`" and derives the general case. See C01 above for the one step of the new route that lacks a locator.
- C02 (contracts omitted §6.15's declarations): repaired; line 1948 now lists `TauCeti.CommHopfAlgCat.IsShortExact`, `IsShortExact.fixedSubcomodule` and `IsShortExact.existsUnique_comoduleFactor` with their modules.
- C03 (a second Tau Ceti commit in the added sentence): repaired; the clause is gone. What remains on untouched line 1944 is C02 above.
- N01 (a Bloch–Ogus locator "(1.1.1), pp.182–183" in §0.5a): the quoted locator occurs neither at this head nor at the merge base, where §0.5a cites "§§1–2, pp.182–187"; not carried.
- N02 (§6.3): not repaired, untouched text; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result / change |
|---|---|---|---|
| §7.20 torsion-free cokernel over real closed `R` | `Spec R`, any `R`; anisotropic conic over `ℝ` | `Pic=0`, `H²(G,ℤ(1))=0`; `H_G²=2ℤ⊂H²`, `cl(𝒪(1))=2`, cokernel `0` (invariants target: `ℤ/2`) | True; equals Prop. 2.9, first assertion, no properness |
| §7.25 isomorphism `i<s`, injective `i=s` | point, `s=1`, `ℤ`; point, `s=1`, `ℤ(1)`; point, `s=2`, `ℤ(1)` | `0→H¹(S¹)=ℤ` injective, not onto; `ℤ/2→H¹(S¹,Möbius)=ℤ/2`; `H¹(ℝP²,ℤ̃)=ℤ/2=H¹(G,ℤ(1))` | True |
| §7.25 new route | Leray rows of `V×S^s→V` | `R^b=F⊗H^b(S^s,ℤ)`: rows `0`, `s`; into `E^{s,0}` only `d_{s+1}` from `E^{−1,s}=0` | Injectivity at `i=s` follows; total degree `<s` sees row `0` only |
| §7.26 identities | `ℝP²`; circle; real point; Adem `(1,2)`, `(2,2)` | `Sq¹a=a²`, `Sq²a=0`; `Sq¹=0`; `Sq¹ω=ω²`; `Sq¹Sq²=Sq³`, `Sq²Sq²=Sq³Sq¹` | True |
| §7.26 new route | degrees through §7.25 with `s>a+b`; pair groups over `ℝ` | degrees `b`, `a+b` both `<s`: isomorphisms; `H^b(V,j_!𝔽₂)=H^b(V,V∖W)`, `H_Z^b=H^b(V,V∖Z)` | Route sound; (1.60) spreading-out at p.35 as cited |
| §7.27 vanishing, arbitrary `F` | `Spec R`; `Spec C` over `R`; `𝔸¹` | `U=∅`, all `0`; `U` free orbit, `H_G^q=0` for `q>0=2d`; `H^q(G,ℤ)→H^q(G,ℤ)` iso | True |
| §7.27 new route | stalks of `ℋ^q(G,E)`, `q>0` | free orbit: induced module, `0`; fixed point with `E=j_!j^*F`: zero module, `0` | Reduces to cohomology on `U/G`, `X(C)/G` of dimension `≤2d`; last step unsourced (C01) |
| §7.21 against Prop. 1.22 | identity; real point in `ℙ¹`; `Y=S²_aff/±1`, `X=Y×ℙ¹`, `n=1` | identity; `β=ωa`; full `Sq⁻¹` gives `β₃=0`, truncated display `β₃=a²×t≠0` | README right; source display wrong (Source issues) |
| §6.15 kernel criterion and its Tau Ceti half | `L=G,Q=1`; `B⊂SL₂` | all hold; (3) fails: `k²/ke₁` is no subobject of a restriction | True; Thm A.1(iii), pp.20–21 |
| §6.13, §§7.22–7.23 | unchanged since the previous review | values as in its table (`𝔾_m→GL₂` conjugation; `q=(a,b²)`; free orbit `H_G^q=ℤ,0,…`) | True; text identical to the head read then |
| Added lines 1921, 1948, 2063 | consumer ids; five Tau Ceti names; EHS pages | AdmissiblePairs §§2.5, 6.3; SheafConvolution §2.2; RealSurfacePeriodIndex §§5.6, 5.8, 8.9; AlgebraicTopologyPartII §§6.1, 8.1, 12.1, Layer 12; names found at `f98bd9c` | True; no statement, proof or instruction in them |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.20 | SchemeAndStackFoundations §5.1 | yes, on main ("Rational equivalence, Chow groups and the divisor class comparison") | yes: `Pic ≅ CH¹` for integral locally factorial `X`, componentwise for smooth `X` | none |
| §6.13 | Tau Ceti `TauCeti.Tannaka.bialgHomOfFunctor`, `TauCeti.Tannaka.fiberIsoCorestrict` | yes, `Representation/Tannaka/Functoriality` | yes | none |
| §6.15 | Tau Ceti `TauCeti.CommHopfAlgCat.IsShortExact`, `.fixedSubcomodule`, `.existsUnique_comoduleFactor` | yes, `HopfIdeal/Quotient/Kernel/Exact` and `Representation/Normal/ShortExact` | yes, for the half the section attributes to them | none |

- Source locators checked against the text: 7, all in Benoist–Wittenberg I, published version, whose printed pages the cached copy carries. §1.1.3 with (1.8)–(1.9), pp.11–12 (BenoistWittenbergI lines 420–439); (1.3), p.10 (line 388); §1.1.5 with (1.17), p.14 (lines 517–532); §1.6.3, p.31 (lines 1165–1187); Proposition 1.22, p.33 (line 1249); the spreading-out step of its proof, p.35 (lines 1330–1336); Proposition 2.9, p.39 (lines 1493–1497). No README locator is flagged unverified. None of the seeded sample targets lies in changed or affected text.
- Library declarations opened at Tau Ceti `f98bd9c`: `Representation/Tannaka/Functoriality` (`bialgHomOfFunctor`, `fiberIsoCorestrict`); `HopfIdeal/Quotient/Kernel/Exact` (`IsShortExact`); `Representation/Normal/ShortExact` (`fixedSubcomodule`, `existsUnique_comoduleFactor`); `Coalgebra/Comodule/Finite/Corestrict/Surjective`.
- Cross-roadmap citations resolved: 10. SchemeAndStackFoundations §5.1 on main; the consumers' citations of the new ids at this head (AdmissiblePairsAndPadicHodgeStructures lines 469, 999; SheafConvolutionOnAbelianVarieties lines 426, 434; RealSurfacePeriodIndex lines 1443, 1488, 2287); AlgebraicTopologyPartII §§6.1, 8.1, 12.1 and Layer 12 on main.
- Record: no heading, layer or item of the merge-base README is removed or retitled; 9 headings added, numbering of old units untouched; only line 1948 grows.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/MotivesAndAlgebraicCycles/Suggested.lean`: four `sorry` warnings (lines 88, 102, 118, 141), nothing else; no Lean line changed, so no signature was rechecked.
- Pull request text: the row for this roadmap (§6.13, §6.15, §§7.20–7.23, §§7.25–7.27 and their consumers) and the note on skipped identifiers agree with the head.
- Overlap check: read MotivicEtaleKTheory, SchemeKTheoryOperations, EtaleDualityAndPerverseSheaves; nothing shared. The eight open pull requests listed as conflicting conflict in other folders of this pull request, not in this one.
- Downstream use: a full-review step; here each consumer clause citing a new section was matched to it (tables above). No headline theorem or `Suggested.lean` declaration changed.
- Source independence: changed passages only. 7 passages compared with 1 source (Benoist–Wittenberg I; the Esnault–Hai–Sun and Deligne–Milne passages are unchanged since the previous comparison), none shared beyond statements the mathematics forces (longest common run 7 words, the one-line statement of Proposition 2.9); largest share Benoist–Wittenberg I, 6 of the 8 locators in changed passages; no layer added, removed or reordered, so contents were not compared.
- Research link: The new Layer 7 units complete the semialgebraic equivariant toolkit of Benoist–Wittenberg (Invent. Math. 2020) for the real integral Hodge conjecture, used by RealSurfacePeriodIndex; §6.15 is the exactness criterion of Esnault–Hai–Sun (2007) for Tannakian groups, used by SheafConvolutionOnAbelianVarieties. Rests on README §§7.6a–7.8, its References, and those sources as read.

## Not verifiable

- Delfs, *Homology of locally semialgebraic spaces*, Chapter II, Lemma 9.1, which Benoist–Wittenberg I cite for the vanishing behind §7.27: not in the cache and not requested (this review edits no manifest). C01 rests on what Benoist–Wittenberg I say at p.12 and on the argument given there.
- Epstein (1966), cited by Benoist–Wittenberg I for Steenrod squares in sheaf cohomology: not read; the existence of the squares with supports of §7.26 was not checked against it.

## Source issues

- **Error** in BenoistWittenbergI at Proposition 1.22, p.33: the source says the total square is inverted on the truncated rings `⊕_{p≤n} H^p(Y(R))` and `⊕_{p≤m} H^p(X(R))`; it should be inverted on the whole ring `H*(Y(R))`, as its proof (after enlarging `n`) does; affects a stated result.

## For the human reviewers

- none
