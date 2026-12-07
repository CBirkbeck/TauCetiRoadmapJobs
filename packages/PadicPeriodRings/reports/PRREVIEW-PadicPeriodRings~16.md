# Review of PadicPeriodRings (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change moves the sentence that points §1.3's Sen tower estimates to §2 senUpperBreaks out of §1.3's *Needs:* paragraph into prose. This removes the stated §1.3 ↔ §2 cycle and does not change any statement, route or supplier. The new sentence is true: §1.3 works over finite extensions of `ℚ_p` with ordinary local reciprocity, and only the general-base case needs geometric reciprocity. Every citation in the rewritten *Needs:* line resolves on `main`, the §1.3 locators in Brinon–Conrad check out, the dependency check is clean and `Suggested.lean` elaborates with `sorry` as the only warning. There are no findings. One small correction and one format note concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: §1.3 asks for `tate_almostEtale` on every general base, but the general-base proof is §2's and §1.3's *Needs:* does not list §2

This is in README §1.3, in the paragraph on Tate's normalized traces (line 148) and its *Needs:* line (line 159). The paragraph says "Also prove `tate_almostEtale`, stated in Suggested.lean … allowing every general base of §2". The *Needs:* line lists §§1.1–1.3 and LocalFieldsRamification only. But the README proves the general-base almost trace assertion in §2: the "General-base tower estimates" paragraph says these estimates "give … the almost trace assertion for finite `M/K_∞`", and §2 opens by saying the general-base extension of `tate_almostEtale` "is the content here". An implementer of §1.3 who reads the sentence literally is held behind §2, which itself needs §1.3. That is the kind of hidden §1.3 ↔ §2 dependency this pull request removes from the *Needs:* lines. The `Suggested.lean` docstring already says "§§1.3, 2".

The smallest repair: "Also prove the finite-`K` case of `tate_almostEtale` … ; §2 proves it on every general base." This makes it a forward pointer, like the sentence this change moved.

## N01 — Untouched text: two lim¹ names in the DerivedModuleAlgebra row of the supplier contracts are declared nowhere

In the DerivedModuleAlgebra row of `## Exact supplier contracts` (line 612), `Tower.limOne_subsingleton_of_isMittagLeffler` and `Tower.limOne_exact` are DerivedModuleAlgebra's proposed names. Its README on `main` maps them to Tau Ceti `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` and `TauCeti.ModuleTower.exact_limOneMap` (with `TauCeti.ModuleTower.limOneMap_surjective`). Naming the Tau Ceti declarations would let a reader find them.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| New sentence, §1.3: the general-base reciprocity input is §2's, not §1.3's | `F′=ℚ_p(μ_p)`, `p` odd, cyclotomic ℤ_p-tower, finite residue field | Ordinary CFT: `Γ^y` is the image of `1+p^⌈y/(p−1)⌉ℤ_p`, `y_m=(m+1)(p−1)`, spacing `p−1=ord_F′(p)`; geometric CFT not used | true; BC Lemma 13.1.6 needs Serre's geometric CFT only after passing to `K̂^un` |
| §2 senUpperBreaks (cited by the new sentence) | `K=ℚ₂(ζ₄)`, `K_∞=ℚ₂(μ_2^∞)` | `ψ_K/ℚ₂(v)=2v−1` for `v≥1`; `Γ^y` is the image of `1+2^⌈(y+1)/2⌉ℤ₂`; `y_m=2m+3`; spacing 2 `=ord_K(2)` | true; agrees with §2's Check |
| ClassFieldTheory Layer 7 unit-filtration reciprocity (cited by the changed *Needs:* line) | `ℚ₃(ζ₉)/ℚ₃`, `G≅(ℤ/9)^×` | `U⁰`→order 6, `U¹`→{1,4,7}, `U²`→1; `G^v` has order 3 on (0,1] and is trivial past 1; `i_G=3`, so `G₂` has order 3 | true; matches the §1.3 Check |
| periodTraceIdeal, §1.3 | `ℚ₂(√2)/ℚ₂` (`e=2,d=3`); unramified (`e=1,d=0`) | `r=0`: ⌊3/2⌋=1, so `2ℤ₂`; `r=1`: ⌊4/2⌋=2, so `4ℤ₂`; unramified: `𝔪_F^r` | true |
| Rounded trace bound, §1.3 | `x=1` in `ℚ₂(√2)`; `x=ζ_{p^(m+1)}−1` in `L_m/L_n`, cyclotomic | `v(Tr 1)=1`, bound `0+3/2−1/2=1`, while the bound without rounding (3/2) fails; `v(Tr x)=m−n`, bound `m−n−(p^(m−n)−2)/(p^m(p−1))` | true; the rounding term is needed |
| senTowerEstimates different formula, §1.3 | `L_n=ℚ_p(μ_p^(n+1))` over `ℚ_p(μ_p)` | `v(𝔇)=(n+1−1/(p−1))−(1−1/(p−1))=n`, so `c=0`, `a_n=0`; for `x=ζ_{p^(n+2)}−1`, `v(Tr)=1≥1+1/(p^(n+1)(p−1))−Cp^(−n)` once `C≥1/(p(p−1))` | true |
| `tate_almostEtale` (C01) | unramified ℤ_p-tower `F`, `M=F(p^(1/p²))` | `ord_M𝔇=3p²−1`, `Tr(O_M)=𝔪_F^⌊(3p²−1)/p²⌋=p²O_F`, which does not contain `p`; the hypothesis of a cyclotomic tower is needed | true as stated; the general-base route is §2's (C01) |
| LocalFieldsRamification Layer 3, cited in the changed *Needs:* line | Completed roadmap's "Former layer numbers" table | Layer 3 → ramified extensions, lower numbering, Herbrand, different; Hasse–Arf → Layer 2 | resolves |

- Source locators checked against Brinon–Conrad (cached author-page copy, line numbers of the extraction): Lemma 13.1.6 p. 201 (line 8585), Lemma 13.1.8 p. 203 (line 8674), Proposition 13.1.9 p. 204 (line 8714), Lemma 13.1.10 pp. 204–205 (line 8748), Lemma 14.1.4 p. 238 (line 10204); also Theorem 13.1.2 and Remark 13.1.3, p. 199, for the reciprocity route. All five match the §1.3 source line.
- Cross-roadmap citations resolved: 5. ClassFieldTheory Layer 7 `normResidue_map_unitFiltration`, on `main` and at this head. RamificationOfCompleteDiscretelyValuedFields §4a.1 on `main`. LocalFieldsRamification Layer 3, via its table of former layer numbers. §2 senUpperBreaks in this README. DerivedModuleAlgebra's lim¹ name table, for N01.
- Library declarations opened at the Tau Ceti pin: `TauCeti.ModuleTower.subsingleton_limOne_of_isMittagLeffler` (Algebra/Category/ModuleCat/Tower/MittagLeffler.lean:191) and `TauCeti.ModuleTower.exact_limOneMap` (Tower/Exact.lean:136).
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every supplier in the changed line is on `main`.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with 14 `sorry` warnings and nothing else. The file has a single `import Mathlib` and two pinned `TauCeti.*` modules, and no `set_option`. It is unchanged by this pull request.
- Record: the README at `f141f54` and the head have the same headings and Lean declarations. No layer or item is removed, renumbered or reduced, and the moved sentence is kept word for word apart from "not to this section". The pull request changes nothing outside its own folders.
- Headline theorems: procyclic H¹ (three forms), `completedGaloisAction_continuous`, both Ax–Sen–Tate theorems, `tate_almostEtale`, `tateSen_H0`, `tateSen_H1`, `tateSen_character`, the two de Rham theorems and the two divided-power universal properties. All are stated. The module docstring names the §4 period-carrier statements and Sen break spacing as not statable. This pull request changes none of them. The downstream-use check is part of a full review only, so it was not run.
- Duplication and overlap: the head declares "§2 senUpperBreaks" the owner of geometric reciprocity. This agrees with RamificationOfCompleteDiscretelyValuedFields' scope ("PadicPeriodRings owns the geometric reciprocity construction") and with FiniteFlatGroupsAndIntegralPadicHodgeTheory ("Section 2 owns the separate geometric reciprocity input").

Overlap check: read PadicHodgeTheory, RamificationOfCompleteDiscretelyValuedFields, FiniteFlatGroupsAndIntegralPadicHodgeTheory; Tate–Sen, the Sen estimates and geometric reciprocity: owner PadicPeriodRings; the perfect-residue Herbrand contract and proalgebraic unit groups: owner RamificationOfCompleteDiscretelyValuedFields; nothing else shared.

Source independence: 4 passages compared with 1 source (changed passages only): the new sentence, the rewritten *Needs:* line, and the trace-ideal and Sen-tower paragraph next to them against Brinon–Conrad Lemmas 13.1.6–13.1.10 and 14.1.4. No shared wording beyond the forced formula `n+c+p⁻ⁿa_n`. Largest share Brinon–Conrad, 22 of about 60 source citations. Contents were not compared because the change adds, removes and reorders no layer.

Research link: §§1–2 are Tate's computation of `H⁰` and `H¹` of `C_K(i)` (Tate 1967, §3.3) and Sen's ramification estimates. Brinon–Conrad (2009) Part IV builds the Tate–Sen method and `(φ,Γ)`-modules on them. §4's rings are Fontaine's (1994), which PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory consume. This rests on the README's summary and references and on Brinon–Conrad §13.1.

## Not verifiable

- Serre, *Local Fields*, III §3, Proposition 7 (trace ideals): Springer GTM 67 has no legal open copy, so it was not opened. Brinon–Conrad cite the same proposition for the same equivalence (proof of Theorem 13.1.2, p. 205, and of Lemma 14.1.4, p. 238).

## Source issues

- **Error** in Brinon–Conrad at Lemma 14.1.4, proof, p. 238: the source says the trace–different criterion gives `v(Tr_{L_m/L_n}(x)) ≥ v(x)+v(𝔇_{L_m/L_n})`, which fails for `x=ζ_{p^(m+1)}−1` in the cyclotomic tower (`m−n` against `m−n+1/(p^m(p−1))`); it should be that bound less a rounding loss below `1/ord_{L_n}(p)`, which is `O(p^(−n))`; affects the proof.

## For the human reviewers

- none
