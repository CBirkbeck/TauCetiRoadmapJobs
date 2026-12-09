# Review of PeriodsAndSpecialValues (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `6efc72c`. The folder is identical to the head the previous review read, so the new §PS.9.24 (mixed Tate motives over a number field) was checked again in full: its vanishing, Ext¹, Ext² and Check values were recomputed, its six supplier sections were read on `main`, Deligne–Goncharov and the seeded Park sample were read at their locators, and the build and the supply order were rerun. Accepted with no finding: three small corrections (the scope list does not name the new unit, the unit has no source locator, and the case analysis of its vanishing skips weight zero) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The scope section and the introduction to Layer PS.9 still name mixed Tate motives over ℤ only, so a reader cannot find the owner of MT(F) there

A consumer who looks in the scope section for the owner of mixed Tate motives over a number field finds only "mixed Tate motives over ℤ and their Galois group" (the Layer PS.9 bullet of the scope section, line 2419), and the layer introduction (line 1828) says the motivic part constructs "the category of mixed Tate motives over ℤ". PS.9.24 now owns MT(F) for every number field, with its group 𝔾_m ⋉ U_F and its Ext groups, and ZagierConjecturePolylogarithms §3.8 cites it for exactly these.

Would add "mixed Tate motives over a number field, with their Tannakian group and extension groups (PS.9.24)" to that bullet; the introduction could add "and over every number field" in the same way. This remark was made on the previous head and the text is unchanged.

## C02 — PS.9.24 states its theorem with no source locator, although Deligne–Goncharov state it for a number field

The statement is supported by its route through PS.9.8 and the cited supplier sections, but an implementer who wants the published statement has to find it. The README's own source DG has it: (1.1.5), p. 4, gives that Ext¹ is Hom into the shift by one and that Ext² injects into Hom into the shift by two; §1.6, (1.6.11)–(1.6.12), pp. 13–14, gives Ext¹(ℚ(0), ℚ(n)) = K_(2n−1)(k) ⊗ ℚ and Ext² = 0 over a number field; §2.1, (2.1.2), p. 18, gives the semidirect product (stated there for the subcategories cut out by a finite-dimensional subspace of k^× ⊗ ℚ, of which MT(k) is the union).

Would append "(DG, §1.1, pp. 3–5; §1.6, (1.6.11)–(1.6.12), pp. 13–14; §2.1, (2.1.2), p. 18)" to the statement paragraph, in the printed-page convention PS.9.8 already uses for DG. This remark was made on the previous head and the text is unchanged.

## C03 — The case analysis that proves the vanishing in PS.9.24 covers n < 0 and n ≥ 1 but not n = 0 with i < 0

The Beilinson–Soulé vanishing is claimed for all i ≤ 0 except (i, n) = (0, 0), and the t-structure needs Hom(ℚ(0), ℚ(0)[i]) = 0 for i < 0. The proof paragraph (line 2348) ends "for n ≥ 1 and i ≤ 0 the degree 2n − i is either even and at least 2, or equal to 2k − 1 with k ≥ n + 1", which leaves the weight-zero part of K_(−i)(F) ⊗ ℚ, i < 0, unaddressed. It does vanish by the facts the paragraph lists: for i = −1 it is the weight-zero part of K_1, which has weight one (this is the only place that fact is used); for i = −2 it is K_2 ⊗ ℚ = 0; for i = −3 it is the weight-zero part of K_3, of pure weight 2.

The same sentence covers it with one change: "for n ≥ 0 and i ≤ 0 with (i, n) ≠ (0, 0) the degree 2n − i is either even and at least 2, or equal to 2k − 1 with k ≥ n + 1".

## N01 — Three Ext groups are written with a bare TeX subscript outside code spans

`Ext¹_{MT(F)}` and `Ext²_{MT(F)}` in the statement (line 2346) and `Ext¹_{MT(F)}` in the interface bullet (line 2354). PS.9.9 puts the same notation in a code span. Wrap each in backticks, or write "Ext¹ in MT(F)".

## N02 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only.

## N03 — Untouched text: README, PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

PS.3.3a takes the Tate-divided coordinate structure from BorelRegulators §1.1. Its *Needs:* line (line 714), the BorelRegulators bullet of the prerequisites list (line 2430) and the contract heading for BorelRegulators (line 2516) do not list §1.1. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.9.24 vanishing, Hom(ℚ(0), ℚ(n)[i]), i ≤ 0 | (i,n) = (0,0), (0,1), (−1,1), (−3,1), (0,−1), (−1,0), (−2,0), (−3,0) | K₀⁽⁰⁾ = ℚ; K₂⊗ℚ = 0; K₃⁽¹⁾ = 0 (weight 2); K₅⁽¹⁾ = 0 (weight 3); weight −1: 0; K₁⁽⁰⁾ = 0; K₂⊗ℚ = 0; K₃⁽⁰⁾ = 0 | true; route skips n = 0, i < 0 | C03 |
| Heart neutral Tannakian; ℚ(n) ⊗ ℚ(m) = ℚ(n+m) | End(ℚ(0)); Hom(ℚ(n), ℚ(m)), n ≠ m | End = K₀⁽⁰⁾ = ℚ; n > m: negative weight, 0; n < m: K_(2(m−n))⊗ℚ = 0; so the ℚ(n) are simple and pairwise non-isomorphic | as stated | none |
| Weight filtration and ω_F | Kummer extension of ℚ(0) by ℚ(1) at x = 2, F = ℚ | gr^W₀ = ℚ(0), gr^W₋₂ = ℚ(1), odd pieces 0; ω_F = ℚ in grades 0 and 1 | as stated | none |
| G_F = 𝔾_m ⋉ U_F, U_F pro-unipotent | MotivesAndAlgebraicCycles §6.3 on sums of ℚ(nᵢ) | sums of simples are semisimple, closed under subobjects; group 𝔾_m; so G_F → 𝔾_m faithfully flat, split by the grading; DG (2.1.2) agrees | as stated | none |
| Ext¹(ℚ(0), ℚ(n)) | F = ℚ, n = −1, 0, 1, 2, 3 | 0; K₋₁ = 0; K₁⁽¹⁾ = ℚ^×⊗ℚ; K₃⊗ℚ = 0; K₅⊗ℚ = ℚ; DG (1.6.11): K_(2n−1)⊗ℚ, n ≥ 1 | as stated | none |
| Ext²(ℚ(a), ℚ(b)) = 0, then all objects, then higher Ext | m = b − a = −1, 0, 1, 2, 3 | weight −1: 0; K₋₂ = 0; K₀⁽¹⁾ = 0; K₂⊗ℚ = 0; K₄⊗ℚ = 0; a Yoneda n-extension, n ≥ 3, splices through an Ext² class, 0 | as stated | none |
| Check 1 | F = ℚ, (r₁,r₂) = (1,0), n = 1…5, against PS.9.9 | MT(ℚ): ℚ^×⊗ℚ, 0, 1, 0, 1; MT(ℤ): 0, 0, 1, 0, 1 | agree for n ≥ 2 | none |
| Check 2 | ℚ(i), (0,1); real quadratic, (2,0) | ℚ(i): n even r₂ = 1, n odd r₁+r₂ = 1; real quadratic: odd n ≥ 3 gives 2, even gives 0 | as stated | none |
| Checks 3 and 4 | Hom(ℚ(0), ℚ(1)[2]) with and without the weight; Hom(ℚ(0), ℚ(0)[1]) | K₀⁽¹⁾ = 0 against K₀⊗ℚ = ℚ; K₋₁ = 0 | as stated; Check 3 separates the two readings | none |
| Sample: fixed-fibre projective map | Park locators, printed page = text page + 419 | Def 4.8, Rem 4.9 p. 442; Thm 4.11 p. 443 (val γ ≤ 1/(p−1), val ℏ > 0); Cor 4.12 p. 445 (smooth complete intersection); Prop 5.2 p. 449 (qΦ against Fr) | as cited | none |
| Sample: residue coordinates and the small prime | Park Def 3.1 (p. 433) at v = s, \|α\| = 5, \|β\| = 1, γ = π, S = tφ; R = diag(1,−1,2,−6)·D | sign (−1)^s, factor s!, denominator ℏ⁶π^(s+1)tφ^(s+1): matches; δⁱu₀ columns (1,0,0,0), (−1,−1,0,0), (1,3,1,0), (−1,−7,−6,−1); det D = 1, det R = 12, v₃ = 1, v_p = 0 for p ≥ 7 | as written | none |
| C01: Layer PS.9 scope bullet | line 2419 against PS.9.24 | bullet names MT(ℤ) only; PS.9.24 owns MT(F), cited by ZagierConjecturePolylogarithms §3.8 | incomplete | C01 |
| C02: locator | DG at (1.1.5), (1.6.11)–(1.6.12), (2.1.2) | printed pp. 4, 14, 18 (DG lines 127, 394–395, 496); same content as PS.9.24 | locator missing | C02 |

- Source locators checked against the text: 9. Park Def 3.1, Def 4.8, Rem 4.9, Thm 4.11, Cor 4.12, Prop 5.2 (Park lines 667, 1173, 1180, 1233, 1345, 1568); DG (1.1.5), (1.6.11)–(1.6.12), (2.1.2). The README flags no locator as unverified.
- Cross-roadmap citations of the new unit resolved: 6, all on `main` and unchanged by this pull request where cited: MotivesAndAlgebraicCycles §3.6, §4.19 (DTM(k,R), stated to carry no heart) and §§6.1–6.3 (faithful flatness criterion in §6.3); ArithmeticKTheory §3.4 (ranks ρ(n) for n ≥ 2, K_(2i)(F) torsion for i ≥ 1); BorelRegulators §6.3 (ψ^a = a^n on K_(2n−1)(F)⊗ℚ, n ≥ 2; this pull request changes BorelRegulators only at lines 274–326 and 790, not §6.3). Internal: PS.3.0, PS.9.8, PS.9.9.
- Previous review (of head 34bb553, same folder text): no finding to check for repair; its C01, C02, N01, N02 and N03 are not applied and are repeated above; C03 is new.
- Automatic checks rerun at this head: all counts 0 except the three TeX subscripts (N01) and the other folders of this pull request; the diff outside the 37 folders the pull request names is empty.
- Elaboration: `lake env lean` on Suggested.lean gives 13 `declaration uses sorry` warnings and nothing else; the file is unchanged since the merge base, so no one-tactic probe was rerun.
- Dependency check, in full: `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`. All suppliers of PS.9.24 are on `main`.
- Record: 10 layers at the merge base, all at the head with their titles; the diff is 22 insertions and no deletion.
- Pull-request text against this head: the table row "PeriodsAndSpecialValues | §PS.9.24" is right; the table sums to 55 units in 12 suppliers; "each at the end of its layer", "No existing statement of a supplier is changed, moved or renumbered", "README files only (37)" and "Every cited roadmap is on `main`" hold for this folder.

Downstream use: ZagierConjecturePolylogarithms §3.8 (the Lie coalgebra of MT(F), from its contract for PS.9.24), 6 clauses: a number field F → Mathlib `NumberField`; DMT(F) → MotivesAndAlgebraicCycles §4.19; the neutral Tannakian heart MT(F) with ω_F → PS.9.24 by the construction of PS.9.8; MT(F) ≃ Rep(G) → MotivesAndAlgebraicCycles §§6.1–6.2; G = 𝔾_m ⋉ U → PS.9.24 with §6.3; Ext¹ ≅ K_(2n−1)(F)⊗ℚ for n ≥ 1 and Ext² = 0 between Tate objects → PS.9.24 through PS.3.0, ArithmeticKTheory §3.4, BorelRegulators §6.3. Not statable at the pins (no motives); the module docstring says so ("PS.9: no mixed Tate category").

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa, KatoEulerSystems (the list by results and headings is empty), and MotivesAndAlgebraicCycles, MotivesAndAlgebraicCyclesPartII, ZagierConjecturePolylogarithms; MT(F) over a number field is owned by PeriodsAndSpecialValues PS.9.24 alone (MotivesAndAlgebraicCycles §4.19 disclaims a heart; MotivesAndAlgebraicCyclesPartII §11 works over 𝔽̄_p; BorelRegulators supplies the regulator and Adams weight only); nothing else shared. Open pull requests #4628 and #4629 conflict with this one in other folders only.

Source independence: changed passages only; 6 passages (the four paragraphs of PS.9.24 and the two sampled passages) compared with 2 sources (DG §§1.1, 1.6, 2.1, in French; Park), none shared beyond forced formulas; largest shares Deligne and BF, about 28 and 25 locators by a pattern count; the diff adds, removes or reorders no layer, so contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Deligne–Goncharov (2005, §§1–2), whose Ext¹ = K_(2n−1)(F)⊗ℚ ZagierConjecturePolylogarithms §3.8 uses for the motivic correlators of Goncharov–Rudenko toward Zagier's conjecture; rests on DG §§1.6 and 2.1, read, and on the consumer's README.

## Not verifiable

- BG and BK and Deligne (uncertified) and Tate-legal (waived) are cited only in untouched text; none was read.
- The mathematics of the untouched targets outside PS.3.0, PS.9.8, PS.9.9 and the two sampled passages was not audited again.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder, run by hand, lists the README files of the 36 other roadmap folders this pull request revises by design; nothing changes outside the 37 folders it names.

## Source issues

- **Misprint** in Park at Corollary 4.12, p. 445, and the paragraph before Definition 4.8, p. 442: the source says the corollary's assumptions are those of "Proposition 4.11"; it should be Theorem 4.11, the only result numbered 4.11 (p. 443); affects nothing.

## For the human reviewers

- none
