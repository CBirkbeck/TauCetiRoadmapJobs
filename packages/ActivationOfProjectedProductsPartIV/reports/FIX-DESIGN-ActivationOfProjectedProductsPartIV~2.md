# FIX-DESIGN-ActivationOfProjectedProductsPartIV~2

Repair of the design (`packages/ActivationOfProjectedProductsPartIV/design/README.md` and `design/plan.json`) after the review REV-DESIGN-ActivationOfProjectedProductsPartIV. The review has two findings (F01, F02; its body also calls them R01, R02), six small corrections (C01–C06) and two format notes (N01, N02). I applied all of them. C01 was applied only as far as it can be in this package, so it has a section of its own below. `sources.toml` is unchanged.

## F01 (P2) — applied

3.9(d): "for p … with p + p′ in that of Z, s_X(p) + s_Y(p′) ≤ s_Z(p + p′) forces equality, and t_X(p) + t_Y(p′) ≤ t_Z(p + p′) forces κ₁ = κ₂ = κ₃, …" → "… with p + p′ in that of Z and s_X(p) + s_Y(p′) ≤ s_Z(p + p′), equality holds, and if moreover t_X(p) + t_Y(p′) ≤ t_Z(p + p′), then κ₁ = κ₂ = κ₃, …". I also added the reviewer's instance as a Check of 3.9, and mirrored both into plan.json.

## F02 (P2) — applied

4.14(b) route: "(PressureLawsAndTaggedPackets §1.2)" → "(PressureLawsAndTaggedPackets §1.2; finiteness also by ArithmeticTensorProductFormulaPartII §1.4(d), the slab lying in {|p| > a_b})". ArithmeticTensorProductFormulaPartII §1.4 is added to the *Needs:* line of 4.14, to its sentence in Layer 4's Dependencies and to the plan's prerequisites of 4.14. The §1.4(d) contract now reads "so a window and a slab have finite mass".

## C01 (small correction) — applied differently

PressureLawsAndTaggedPacketsPartV now has an open pull request (#8425), so its six citations are signed (`PressureLawsAndTaggedPacketsPartV §2.3`, `§2.3(b)`) in 1.2, 2.5 and both Dependencies paragraphs. ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIII stay bare: they still cannot be read by name, which is the condition the correction itself sets. Where this roadmap goes in the merge order is for the intake to decide.

## Evidence for F01

- **Filed text.** §9(d) (filed.md line 72) puts "s_X(p) + s_Y(p′) ≤ s_Z(p + p′)" among the hypotheses and then says "equality holds, and t_X … forces …".
- **Library.** OAI26lib `Prism.Valid`, field `select` (AX/Prism/API.lean; the worker's extraction of that file, lines 128–137), asks `X.s p + Y.s q ≤ Z.s (p+q) → X.s p + Y.s q = Z.s (p+q) ∧ (X.t p + Y.t q ≤ Z.t (p+q) → a = c ∧ b = c ∧ HEq i i' ∧ HEq r r' ∧ HEq j j')`. That is the nested form.
- **The instance.** It is the one the new Check states. The matching triples give s = 1 + 0 = 1 and s = 0 + 0 = 0, with t adding exactly. At the triple (x(0, 0), y(0, 0), z(0, 1)), s gives 1 + 0 = 1 > 0, so the nested clause asks nothing. The independent reading asks j = j′ there, since t gives 0 + 0 ≤ 0, and 0 ≠ 1. The placement condition (no sum from x(0, 1) and y(0, 0) in z(0, 0)) is needed: without it, 0 + 0 ≤ 1 would force 0 = 1 in both readings.
- **The placement can be realised.** Take ι = {1}, w = 1 and χ(p) = p₁. Put two disjoint small boxes x(0, 0) and x(0, 1) at p₁ ∈ [1 − h/2, 1 − h/4] and [1 + h/4, 1 + h/2], and y(0, 0) a tiny box at (δ, 1). Let z(0, 0) cover only the first sum range, and z(0, 1) cover both.
- **Nothing that uses the clause breaks.**
  - The old reading implies the nested one, so the repair only enlarges the class of valid prisms.
  - The route of 3.13 uses exactly the nested form. On a present non-kept triple, a first coordinate ≤ 0 forces one bin (3.11(d)) and is then 0. The nested clause then makes the second coordinate 0 when it is ≤ 0. If the third were also ≤ 0, the triple would be the kept one. So the difference is lex-positive, as defined in 3.12.
  - ActivationOfProjectedProductsPartV produces light from certificates whose validity is single-level (ActivationOfProjectedProductsPartII §4.14(c)). Every prism it builds is valid in the nested sense too.
- **Pattern sweep.** I searched the whole README for "forces" and for other restatements of the validity clause. The only one is in 3.13's route, which was already nested. In plan.json, "score rigidity" in target 3.9 was replaced by the nested clause.

## Evidence for F02

- **Filed text.** The §14 route has "Λ(slab) < ∞ by ArithmeticTensorProductFormulaPartII §1(d)", and the §14 Needs list "ArithmeticTensorProductFormulaPartII §1". The design follows filed "ATPF II §1(c), (d)" to §1.4(c), (d) everywhere else (Conventions, 1.3, 3.11).
- **The suppliers at their heads.**
  - ArithmeticTensorProductFormulaPartII §1.4(d) (#7877 at 9ef0e35) gives Λ({‖x‖ > s}) < ∞ for s > 0.
  - slab(b) ⊆ {|p| > a_b}, since |p| ≥ p_∗ > a_b on it.
  - PressureLawsAndTaggedPackets §1.2 (#7656 at 4300cfd) gives mass(slab_F(b)) = μ_b = 1/a_b − 1/b_b.
  - Both citations stay.
- **Value check.** For ι empty and b = (1, 2): Λ(slab) = 1/2, and Λ({|p| > 1}) = 2/1 = 2 < ∞ (density 1/p² on both half-lines).
- **Pattern sweep, Needs lines.** I compared the cross-roadmap citations of all 17 filed *Needs* lines with the design's *Needs* lines, after mapping the filed numbering to the suppliers' numbering. Only one other filed citation is missing from a *Needs* line: PL III §9 in §15 (WAPI holds). I left it as it is. The design carries it in 4.15's Status and on the *Needs* line of 4.18, where it is used. 4.15 is stated under WAPI, and its route does not use §4.9, so listing §4.9 there would block 4.15 for nothing.
- **Pattern sweep, routes.** I listed every cross-roadmap citation in the filed routes and statements (§§1–17). No other one was replaced.

## Small corrections and notes (applied)

- **C02.**
  - R(S, L) is now "the set defined in the Conventions of ActivationOfProjectedProductsPartIII and used in its §3.15". This changes the Conventions, Scope and contract lines.
  - Boxes moved out of the §4.14(e) clause and are located in Part II's Conventions, used in its §4.14(c). This changes the Conventions, 3.10(b), Scope and contracts.
  - Checked against the sibling designs: Part III's Conventions have "The rows of the library" (board main), and Part II's Conventions have "Boxes" (board PR #44391 at e5e36a7).
- **C03.** The Summary's bank inequality now asks that both quotes be finite, as 2.7(f) does.
- **C04.** The Summary sentence now reads: the statements hold for every scene, number field and normed field that enters them, except that banks from scenes ask for modular prices; reading a literal bit and the radar assume the world rules, which hold at every scene and prime (4.18).
- **C05.** "Formal statements" now says that the four headlines are not statable at the pins and why. It names only 3.12(c) and 3.11(a)–(b) as self-contained, and it defines no sector.
- **C06.** "of norm 1" → "which can have norm 1 in ℂ_3, as 2 does", in the README and in the plan test.
- **N01.** New Conventions bullet "Reused letters", one clause for each of p, q, d, b, R, K and l.
- **N02.** "the mass b_b − a_b" → "the length b_b − a_b of the band".

## Checks

Dependency check, on the final README:

```
candidate: ActivationOfProjectedProductsPartIV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartV (the intake inserts it when its design is accepted)
depcheck: 110 roadmaps, 506 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. The unedited README gives the same 506 edges today, so the repair adds no supplier edge. The review saw 502; the difference comes from the corpus.

Section check, on the final README:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The signed PressureLawsAndTaggedPacketsPartV citations are now read at #8425.

Other checks:
- **Plan validator.** `design.validate_plan` returns `[]`. The summary is "4 layers, 18 targets, 34 tests, 0 gaps" (one test added, for F01).
- **plan.json format.** It still serialises as `indent=1` with no trailing newline.
- **`roadmaps resolve`.** It lists only the two board-only sibling names (ActivationOfProjectedProductsPartII §4.14 and ActivationOfProjectedProductsPartIII §§3.15), as before, and no Lean name found nowhere.
- **Lean.** A design has no `Suggested.lean`, so no `#check` step was run.
- **Ownership.** No new construction was added, so the ownership searches of the design stand.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.9(d), nested clause | the Check's facet: matching triples, the off-match triple (x(0,0), y(0,0), z(0,1)), and (x(0,1), y(0,0), z(0,0)) | s: 1 + 0 = 1 = 1 and 0 + 0 = 0 = 0; off-match 1 > 0, so nothing is asked; t: 0 + 0 ≤ 0 would force j = j′, i.e. 0 = 1 (the old reading only); the last triple is vacuous by placement, and otherwise 0 ≤ 1 would force 0 = 1 | nested form true to the filed text and the library; the old reading rejects this prism | F01 |
| 3.9(d) against 3.13 | present non-kept triple; difference (Δray, Δs, Δt) | Δray ≤ 0 ⇒ i = j = k ⇒ Δray = 0; Δs ≤ 0 ⇒ Δs = 0; Δt ≤ 0 ⇒ kept, a contradiction; so lex-positive | route holds | none |
| 3.9, no facets | empty family | the clause is vacuous; c·h ≤ 0 gives c ≤ 0 | unchanged | none |
| 4.14(b), Λ(slab) < ∞ | ι empty, b = (1, 2) | 1/1 − 1/2 = 0.5 ≤ Λ of the set where the norm of p exceeds 1, which is 2 | true | F02 |
| Summary, bank inequality | p = +∞, q finite | p + credit = +∞ > q + cap | the finiteness hypothesis is needed | C03 |
| Summary, scope sentence | 2.4–2.7 (normed field, no number field); 2.8(b) (modular prices); 4.15 and 4.17 (WAPI) | 4.18(a) discharges WAPI at every scene and prime (PressureLawsAndTaggedPacketsPartIII §4.9(d)) | consistent with 2.8 and 4.18 | C04 |
| 4.16 Check, mod p | p = 3: elements 2, 6, 0 of 2ℤ | norms 1, 1/3, 0 in ℂ_3 | "can have norm 1, as 2 does" is true | C06 |
| 4.14 Check, wrong measure | band (1, 2) | ∫ r·r⁻¹ dr = 1 = b_b − a_b (a length); ∫ r·r⁻² dr = log 2 = ell(b) | true | N02 |
| Conventions, boxes and rows | sibling Conventions at board main / #44391 | Part III "The rows of the library" matches the README's R(S, L); Part II "Boxes" matches box(c, w) | located correctly | C02 |

## Maintainer notes

- **No name other roadmaps cite changed.** No section id changed. 3.9(d) is weaker than its old wording read, and it now matches the filed text and the library. ActivationOfProjectedProductsPartV cites §3.9(d), (e) and is unaffected.
- **Merge order.**
  - Board main's ORDER lists ActivationOfProjectedProductsPartV (a consumer of this roadmap) at line 569, before PressureLawsAndTaggedPacketsPartV (line 570).
  - This roadmap needs PressureLawsAndTaggedPacketsPartV §2.3, and also ActivationOfProjectedProductsPartIII (line 538).
  - So when the intake inserts this roadmap after its last supplier, it will have to move ActivationOfProjectedProductsPartV below it.
- **Supplier state.**
  - PressureLawsAndTaggedPacketsPartV became open PR #8425 (draft) since the design.
  - ActivationOfProjectedProductsPartII is still a board design under repair (PR #44391).
  - ActivationOfProjectedProductsPartIII is an accepted board design with no roadmap PR.
  - When either gets a roadmap PR, sign its bare citations (`ActivationOfProjectedProductsPartII §4.14`, `ActivationOfProjectedProductsPartIII §§3.15 and 3.16`).

## Untrusted text

Nothing I read asked me to run a command, change files, contact a service or change how I work.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Notation, Owned elsewhere | Conventions; Scope and ownership; supplier contracts | reworded. R(S, L) and boxes are located in the siblings' Conventions (C02), and the filed "Part II §14(c)" for boxes is kept as "used in its §4.14(c)". A "Reused letters" bullet is added (N01). |
| Why it matters (end goal) | Summary | reworded. The scope sentence (C04) and the bank headline (C03) are made exact; the end goal is unchanged. |
| §9 Tints, spots, facets, prisms and light | 3.9 | reworded. (d) now has the filed nesting of the t-clause under the s-comparison (F01). This restores the filed form; it is not a departure. One Check added. |
| §10 Momentum cells and boxes | 3.10 | reworded. The filed citation Part II §14(c) for box(c, w) is kept, with the Conventions of ActivationOfProjectedProductsPartII named as the place of definition (C02). |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | reworded. The filed citation ArithmeticTensorProductFormulaPartII §1(d), followed to §1.4(d), is restored in the route of (b), on the *Needs:* line and in the Dependencies (F02). |
| §16 Cabins, shields and the radar statement | 4.16 | reworded. Wording of one Check (C06). |

## Beyond the filed text

- A Check of 3.9 telling the nested validity clause from the independent reading (F01).
- The Conventions bullet "Reused letters" (N01).

## Doubts about the filed text

None. No filed statement was found false, and none was changed except to restore its filed wording (3.9(d), 4.14).
