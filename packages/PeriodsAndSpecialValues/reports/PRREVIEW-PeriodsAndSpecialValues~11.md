# Review of PeriodsAndSpecialValues (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `6efc72c`. The new §PS.9.24 (mixed Tate motives over a number field) was checked against its suppliers on `main` and against Deligne–Goncharov, with its vanishing, Ext and Check values recomputed, the seeded Park sample read at its locators, and the build and the supply order rerun. Accepted with no finding: two small corrections (the scope list does not yet name the new unit, and the unit has no source locator although Deligne–Goncharov state it) and three format notes, none blocking. Nothing is left for a human to decide.

## C01 — The scope section and the introduction to Layer PS.9 still name mixed Tate motives over ℤ only, so a reader cannot find the owner of MT(F) there

A consumer who looks in the scope section for the owner of mixed Tate motives over a number field finds only "mixed Tate motives over ℤ and their Galois group" (the Layer PS.9 bullet of the scope section, line 2419). The layer introduction (line 1828) likewise says that the motivic part constructs "the category of mixed Tate motives over ℤ". PS.9.24 now owns MT(F) for every number field, with its group 𝔾_m ⋉ U_F and its Ext groups, and ZagierConjecturePolylogarithms §3.8 cites it for exactly these.

Would add "mixed Tate motives over a number field, with their Tannakian group and extension groups (PS.9.24)" to that bullet. The introduction could add "and over every number field" in the same way.

## C02 — PS.9.24 states its theorem with no source locator, although Deligne–Goncharov state exactly this for a number field

The statement is supported by its proof route through PS.9.8 and the cited supplier sections. But the existence of the heart, the comparison of Ext¹ and Ext² with Hom into shifts, and the semidirect product are published results, and the README already lists the source that states them. In DG:

- §1.1 (pp. 3–5) builds the heart MT(k) from the vanishing (1.1.3) and gives (1.1.5): Ext¹ equals Hom into the shift by one, and Ext² injects into Hom into the shift by two. It also gives the weight filtration and the fibre functor.
- §1.6 computes the Hom groups over a number field and gives Ext¹(ℚ(0), ℚ(n)) = K_(2n−1)(k) ⊗ ℚ and Ext² = 0 ((1.6.11)–(1.6.12), pp. 13–14).
- §2.1 gives G = 𝔾_m ⋉ U with U pro-unipotent ((2.1.2), pp. 18–19).

Would append "(DG, §1.1, pp. 3–5; §1.6, (1.6.11)–(1.6.12), pp. 13–14; §2.1, (2.1.2), pp. 18–19)" to the statement paragraph. This uses the page convention that PS.9.8 already uses for DG.

## N01 — Three Ext groups are written with a bare TeX subscript outside code spans

`Ext¹_{MT(F)}` and `Ext²_{MT(F)}` appear in the statement (line 2346) and `Ext¹_{MT(F)}` in the interface bullet (line 2354). PS.9.9 puts the same notation in a code span. Wrap each in backticks, or write "Ext¹ in MT(F)".

## N02 — The *Needs:* line of PS.9.24 (line 2364) omits PS.9.9, which its first Check uses for the comparison with MT(ℤ)

Add it, marked as used by the Check only.

## N03 — Untouched text: README, PS.3.3a (line 692) uses BorelRegulators §1.1, which no list of that supplier's sections names

PS.3.3a uses BorelRegulators §1.1 for the Tate-divided coordinate structure. Its *Needs:* line (line 714), the BorelRegulators bullet of the prerequisites list (line 2430) and the contract heading for BorelRegulators (line 2516) do not list §1.1. That list belongs in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| PS.9.24 vanishing, Hom(ℚ(0), ℚ(n)[i]) for i ≤ 0 | (i,n) = (0,0), (0,1), (−1,0), (−1,1), (−3,1), (0,−1) | K₀⁽⁰⁾ = ℚ; K₂⊗ℚ = 0; K₁⁽⁰⁾ = 0; K₃⁽¹⁾ = 0 (weight 2); K₅⁽¹⁾ = 0 (weight 3); weight −1 gives 0 | as stated | none |
| Heart MT(F) neutral; ℚ(n) ⊗ ℚ(m) = ℚ(n+m) | End(ℚ(0)); Ext¹(ℚ(n), ℚ(m)) for m ≤ n | End = K₀⁽⁰⁾ = ℚ; m = n: K₋₁ = 0; m < n: negative weight, 0; DG (1.1.6) agrees | as stated | none |
| Weight filtration and ω_F | Kummer extension of ℚ(0) by ℚ(1), x = 2, F = ℚ | gr^W₀ = ℚ(0), gr^W₋₂ = ℚ(1), odd pieces 0; ω_F = ℚ in grades 0 and 1 | as stated | none |
| G_F = 𝔾_m ⋉ U_F, U_F pro-unipotent | MotivesAndAlgebraicCycles §6.3 on sums of ℚ(nᵢ) | each ℚ(n) simple (1-dim fibre), sums semisimple and closed under subobjects, so G_F → 𝔾_m faithfully flat; DG (2.1.2) agrees | as stated | none |
| Ext¹(ℚ(0), ℚ(n)) | F = ℚ, n = −1, 0, 1, 2, 3 | 0; K₋₁ = 0; ℚ^×⊗ℚ; K₃⊗ℚ = 0; K₅⊗ℚ = ℚ; DG (1.6.11): K_(2n−1)⊗ℚ for n ≥ 1 | as stated | none |
| Ext²(ℚ(a), ℚ(b)) = 0, then all objects | m = b − a = −1, 0, 1, 2, 3; Ext³ | weight −1; K₋₂ = 0; K₀⁽¹⁾ = 0; K₂⊗ℚ = 0; K₄⊗ℚ = 0; Ext³ = Ext¹ · Ext² = 0 | as stated | none |
| Check 1 | F = ℚ, n = 1, …, 5, against PS.9.9 | MT(ℚ): ℚ^×⊗ℚ, 0, 1, 0, 1; MT(ℤ): 0, 0, 1, 0, 1 | agree for n ≥ 2 | none |
| Check 2 | ℚ(i), (0,1); ℚ(√2), (2,0) | ℚ(i): n = 2 gives r₂ = 1, n = 3 gives 1; ℚ(√2): n = 3 gives 2, n = 2 gives 0 | as stated | none |
| Checks 3 and 4 | Hom(ℚ(0), ℚ(1)[2]) with and without weight; Hom(ℚ(0), ℚ(0)[1]) | K₀⁽¹⁾ = 0 against K₀⊗ℚ = ℚ; K₋₁ = 0 | as stated; the first separates the variants | none |
| Sample: fixed-fibre projective map | Park locators, printed page = text page + 419 | Def 4.8, Rem 4.9 p. 442; Thm 4.11 p. 443 (val γ ≤ 1/(p−1), val ℏ > 0, γ = π); Cor 4.12 p. 445; Prop 5.2 p. 449 | as cited | none |
| Sample: residue coordinates and the small prime | Park Def 3.1 (p. 433) at five x's and one t; R = diag(1,−1,2,−6)·D | factor (−1)^s s!/(ℏ⁶π^(s+1)tφ^(s+1)) matches; columns δⁱr₀ = (1,0,0,0), (−1,1,0,0), (1,−3,2,0), (−1,7,−12,6); det 12, v₃ = 1 | as written | none |
| C01: Layer PS.9 scope bullet | line 2419 against PS.9.24 | bullet names MT(ℤ) only; PS.9.24 owns MT(F), cited by ZagierConjecturePolylogarithms §3.8 | incomplete | C01 |
| C02: locator | DG at §1.1, §1.6, §2.1 | (1.1.5) p. 4; (1.6.11)–(1.6.12) p. 14; (2.1.2) p. 18; same content as PS.9.24 | locator missing | C02 |

- Source locators checked against the text: 10. These are Park Def 3.1, Def 4.8, Rem 4.9, Thm 4.11, Cor 4.12 and Prop 5.2; SH Lemma 4.8 (pp. 6–7, so that δu_s = −(s+1)u_s − u_(s+1) with u_s = π^s ω_s); and DG §1.1, (1.6.11)–(1.6.12) and (2.1.2). The README flags no locator as unverified.
- Cross-roadmap citations of the new unit resolved on `main` (dc82443): 6. They are MotivesAndAlgebraicCycles §3.6, §4.19 (DTM(k,R), explicitly with no heart) and §§6.1–6.3 (the faithfully-flat criterion in §6.3), ArithmeticKTheory §3.4 (K_(2i)(F) torsion for i ≥ 1, ranks ρ), and BorelRegulators §6.3 (ψ^a acts by a^n on K_(2n−1)(F)⊗ℚ). Internal citations: PS.3.0, PS.9.8 and PS.9.9.
- Automatic checks rerun at this head: every count is 0 except the three TeX subscripts (N01) and the 36 other roadmap folders of this pull request. There is no change outside the 37 folders the pull request names.
- Elaboration: `lake env lean` on Suggested.lean gives 13 `declaration uses sorry` warnings and nothing else. A scratch copy with `#check @name` for all 38 declarations elaborates with no error. Suggested.lean is unchanged since the merge base.
- Dependency check, in full: `depcheck: 48 roadmaps, 211 edges, 0 problem(s)`. Merge-order positions: MotivesAndAlgebraicCycles 99, ArithmeticKTheory 148, BorelRegulators 329, this roadmap 351, the consumer ZagierConjecturePolylogarithms 353. All suppliers are on `main`.
- Record: the previous review (r10, of an earlier head) had no finding to check for repair. The 10 layers at the merge base are all at the head, none retitled, and the diff is 22 insertions. Open pull requests #4628 and #4629 change this README only at other lines (main lines 216–2504, none at the insertion point 2343), and their conflicts with this pull request lie in other folders.
- Pull-request text, read against this head: the table row (§PS.9.24) is right, and so are "each at the end of its layer", "No existing statement of a supplier is changed, moved or renumbered", "README files only (37)" and "Every cited roadmap is on `main`". Nothing in it is contradicted for this folder.

Downstream use: ZagierConjecturePolylogarithms §3.8 (the Lie coalgebra of MT(F)), 6 clauses: a number field F → Mathlib `NumberField`; DMT(F) → MotivesAndAlgebraicCycles §4.19; the heart MT(F) with ω_F → PS.9.24, through the construction of PS.9.8; MT(F) ≃ Rep(G) → MotivesAndAlgebraicCycles §§6.1–6.2; G = 𝔾_m ⋉ U → PS.9.24 with §6.3; Ext¹ ≅ K_(2n−1)(F)⊗ℚ and Ext² = 0 → PS.9.24, through PS.3.0, ArithmeticKTheory §3.4 and BorelRegulators §6.3. Not statable at the pins (no motives, no Adams-graded K-theory of number fields); the module docstring covers it ("PS.9: no mixed Tate category").

Overlap check: read BorelRegulators, NoncommutativeAndEquivariantIwasawa and KatoEulerSystems (the closest-roadmap lists; the list by results and headings is empty), and also MotivesAndAlgebraicCycles, MotivesAndAlgebraicCyclesPartII and ZagierConjecturePolylogarithms. MT(F) for a number field is owned by PeriodsAndSpecialValues PS.9.24 alone, at `main` and at all 417 open heads: MotivesAndAlgebraicCycles §4.19 disclaims a heart, and MotivesAndAlgebraicCyclesPartII §11.4 works over 𝔽̄_p. Nothing else is shared.

Source independence: changed passages only. The four paragraphs of PS.9.24 were compared with DG §1.1, §1.6 and §2.1 (French; no sentence is translated or followed clause by clause, and its proof route is its own), and the two sampled passages with Park and SH: 6 passages, 3 sources, none shared beyond forced terms. The largest shares are BF and Deligne, about 30 locators each by a pattern count. The diff adds, removes or reorders no layer, so the contents were not compared.

Research link: PS.9.24 is the category of mixed Tate motives over a number field of Levine (1993) and Deligne–Goncharov (2005, §§1–2). Its Ext¹ = K_(2n−1)(F)⊗ℚ is what ZagierConjecturePolylogarithms §3.8 uses for Goncharov–Rudenko's motivic correlators toward Zagier's conjecture. This line rests on DG §1.6 and §2.1, which were read, and on the consumer's README.

## Not verifiable

- BG (uncertified) and Tate-legal (waived) appear only in untouched text; neither was read.
- The mathematics of the untouched targets is taken from the earlier reviews; this review did not audit it again.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder flagged the README files of the 36 other roadmap folders that this pull request revises by design. Nothing changes outside the 37 folders it names.

## Source issues

- none

## For the human reviewers

- none
