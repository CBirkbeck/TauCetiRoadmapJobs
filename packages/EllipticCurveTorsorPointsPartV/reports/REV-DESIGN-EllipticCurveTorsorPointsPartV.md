<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47512#issuecomment-8112390513 -->
Review (claude) of 211970c

Verdict: needs_changes

**Source independence:** 27 passages compared with 2 sources (21 of OAI26lib, 6 of OAI26TSF), none shared; largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec) and with §2.9 of OAI26TSF: independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

**Research link:** 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on both sources, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of ten supplier roadmaps are written without the section sign, a form the dependency tools drop, so this roadmap's supplier edges are lost

   A scheduler that reads the needs lines sees this roadmap as depending on three roadmaps where it depends on thirteen. On every needs line and in every Dependencies paragraph, the sections of EllipticCurveTorsorPoints, its Parts III and IV, LocalDifferentsThroughEmbeddings with its Parts II and III, AbelianTorsorPointsPartV and PartVI, and EllipticCurveEnvironmentsPartII and PartIII are written as a bare id after the name (`EllipticCurveTorsorPoints 3.9`, needs line of 2.4, line 180), and the Conventions say so as a rule ("are written without the section sign", line 50). Thirteen of the cited numbers are also section numbers of this roadmap (1.1–1.3, 2.4, 2.7, 3.8–3.13, 4.16, 4.17), which is the case in which the content repository's tools discard an unsigned id.

   How I know. The dependency check on the README as written places the roadmap "after PressureLawsAndTaggedPacketsPartIII" with 0 problems: none of the ten roadmaps enters the placement. I then rewrote, on a copy, only these citations with the sign (`EllipticCurveTorsorPoints §3.9`) and ran the section check: it reports 90 unresolved citations (40 of EllipticCurveTorsorPoints, 17 of LocalDifferentsThroughEmbeddings, 11 of its Part III, 10 of its Part II, 3 each of AbelianTorsorPointsPartV and EllipticCurveEnvironmentsPartII, 2 of EllipticCurveTorsorPointsPartIV, 1 each of the other three), where the unsigned text gives "0 finding(s)". So the clean result of the section check is produced by the spelling and says nothing about those 90 citations.

   The smallest change: write each such citation in the house form, the roadmap's full name and a sign (`EllipticCurveTorsorPoints §§1.1 and 2.2`; `LocalDifferentsThroughEmbeddingsPartII §§1.1 and 1.3`), on the needs lines and in the Dependencies, and delete the sentence of the Conventions that prescribes the unsigned form (the two tables of that bullet stay). The section check will then name the ten roadmaps as unresolved until they are in the roadmap repository; that is the true state (see the first bullet for the human reviewers), and the repair's report should list those lines as such instead of spelling round them. I checked that the citations themselves are right: see "Supplier citations" under Verified sound.

2. **F02** (P2) The Check "Empty data" of 3.13 says the avoidance clause still has content when Z is empty; for empty Z it is vacuous

   An implementer who trusts the Check would apply 3.13 with Z = ∅ and expect the pole b itself to avoid the ramified primes, and would get nothing. The third clause of 3.13 (line 354) begins "for every z ∈ Z": with Z empty it quantifies over nothing and asserts no property of b. The Check (line 370) reads "For Z and T empty the avoidance clause still concerns the primes q ∉ S at which K ramifies". The formal statement has the same shape (OAI26lib, file Spec/Pole.lean, theorem pole: the last conjunct opens with `∀ z ∈ Z`), and the roadmap's own route of 3.15(d) shows the point: it applies 3.13 to Z ∪ {0}, precisely so that b = b + 0 is covered (line 404, and "for b = b + 0" in line 406). The plan repeats the claim (target 3.13, test `empty_data`: "Z, T empty: avoidance still at primes outside S ramified in K").

   The smallest change, in the Check and in the plan's test: "For T empty and Z nonempty the avoidance clause still concerns the primes q ∉ S at which K ramifies. For Z empty it asserts nothing, b included; this is why 3.15 applies 3.13 to Z ∪ {0}." Tested on the instance: Z = {0}, T = ∅ gives δ_e(2^k·b) = 1 at the pads over the primes outside S ramified in K, as the corrected sentence says; Z = ∅ gives no statement.

**Summary.** The design carries the filed text faithfully and its mathematics survived the adversarial pass: all fifteen sampled sections agree with the formal library, declaration by declaration, and every inequality I recomputed holds. Two findings block. The citations of ten supplier roadmaps are written without the section sign, a form the dependency tools do not read, so the supplier edges of this roadmap are lost; and one Check of 3.13 asserts that the avoidance clause keeps content for an empty set Z, where it is vacuous. There are four small corrections and one format note, none blocking.

Source independence: 27 passages compared with 2 sources (21 of OAI26lib, 6 of OAI26TSF), none shared; largest share OAI26lib, 20 of 21 locator lines; contents compared with the file tree of OAI26lib (folders Jets, Op, Spec) and with §2.9 of OAI26TSF: independent (the layers are not the folders, and the order of Layers 1–5 is forced by the needs lines: 3.15 needs 2.4 and 3.9–3.14, Layer 4 needs 3.15, 5.20 needs 4.17–4.19).

Research link: 3.15(d) and 5.20 are the step "one field for all switches" (OAI26TSF, Proposition 2.24) and the reduction `reduceToSeed` of the formal proof of finiteness of Ш for elliptic curves over ℚ (OpenAI, 2026, OAI26lib); the conclusion is compared with TateShafarevichFiniteness §3.1(b). Rests on the README and on both sources, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the OpenAI collection's Lean (commit 25d68c0, unrefereed, read) carries arenas, switches, SeedOutput, Wide and the reduction to seeds; this meets the tests of published mathematics, personal mathematics and importance. Field: number theory, passes on its own. No cited author matches the design's author.

## C01 — The Conventions say every theorem marked T1 restates a declaration of the formal library; 5.20(c) and 5.20(d) are marked T1 and are not declarations there

Under "Statuses" (line 58): "A theorem marked T1 restates a declaration of the collection's formal library proved there, at the locators given." The Numbering bullet says that 5.20(c) and (d) are this roadmap's own, and the locators of 5.20 name only `realize`, `reduceToSeed`, `MainStatement`, `Assembly.impossible` and `main`: the first assertion of (c) is the body of the proof of `reduceToSeed` (OAI26lib line 51–61), not a statement, and its consequences and (d) are argued from EllipticCurveTorsorPoints §§4.14–4.17. A reader would look for a declaration that is not there. Write "A theorem marked T1, other than 5.20(c) and 5.20(d), restates …; those two are argued here from the sections their route cites."

## C02 — Three symbols are used for two things in one place, or not defined

In the route of 4.17(c) (line 474), "Put t_i = μ_i − action(σ)⁻¹(ν_i) ∈ Γ" reuses t_i, which the statement of (c) two lines above fixes as the term (T_i, hor_i, ver_i); the next sentence then writes ι(t_i) for the element of Γ and T_i for the twist of the term. A letter such as s_i for the element of Γ removes the clash (the definition of hitting in 1.2 calls it t, so say "the t of 1.2 is s"). In 2.6(b) and the route of 5.20(a), ρ is a request, while ρ_e is the disc function throughout. In 3.8(e) (line 263), "|e(w)| = ρ_p = rad(K, e)" uses ρ_p, which is the supplier's notation (PressureLawsAndTaggedPacketsPartIII §3.6) and is not introduced here; "= rad(K, e)" alone says what is used.

## C03 — The table of citations lists clauses (a) and (k) of LocalDifferentsThroughEmbeddingsPartII §1.2, which no section uses; the filed step they stood for is carried through Part III §3.11(c), and the text does not say so

The filed text (§16(d), board issue 42647) takes the integral interpolation from LocalDifferentsThroughEmbeddingsPartII §2(k) and §2(i) and composes with X^n − 1. The route of 4.16(d) cites LocalDifferentsThroughEmbeddingsPartIII §3.11(c) instead. That section, in that roadmap's filed text (board issue 45885, §11(c)), states exactly the composed step, with Part II §2(k) and §2(i) in its route, so the statement is carried by its owner and nothing is lost. But the Conventions table (line 40) still lists "(a), (b), (f), (i), (k)" for Part II §1.2, and (a) and (k) appear nowhere else. Drop (a) and (k) from that row, and add to the route of 4.16(d) a clause such as "(which composes LocalDifferentsThroughEmbeddingsPartII §1.2(k) and (i) with X^n − 1)", so a reader of the filed text finds its citation.

## C04 — 2.7(a) defines "a family of rows encodes" for arbitrary d, W, r and Γ, the definition that AbelianTorsorPointsPartVI states in its section on encodings, and neither names the other as owner

The filed text states encodings for the parameters of u; the design states the definition for any d, W, r and finite abelian Γ and then says, in a Check of 2.7, "Compare: AbelianTorsorPointsPartVI §3.8 states encodings and keys of the same shape". That roadmap's filed §8(a) (board issue 45390) has the same definition. For jobs and requests the family already has one owner (AbelianTorsorPointsPartVI §3.7, cited in 2.5). Either keep 2.7(a) at the generality filed (the d, W, r, Γ of u), or say in Scope and ownership which of the two roadmaps owns the general definition and cite it from the other; the two existence statements, at different parameters, stay where they are.

## N01 — "The clauses 5.20(c) and 5.20(d) are added here" narrates how the text came about

In the Numbering bullet (line 31). A reader a year on needs only that these two clauses have no counterpart in the family's filed numbering: "5.20(c) and 5.20(d) are cited by these labels only".

## Questions for the author

- 5.20(d) rests on EllipticCurveTorsorPoints §4.16(g). That clause is in neither version of that roadmap's filed text; it is a clause its triage asks its design to add (Tau Ceti's Ш is finite under (LE), through TateShafarevichFiniteness §3.1). Is there a text of Part I that states it yet? If its design does not adopt it, 5.20(d) has no supplier and would have to carry the comparison itself.

## Verified sound

**Principles.** No route-specific shortcut (3.9(b) is stated for every Galois K₀ and finite T, the filed instance following); no roadmap re-planned; no upward or cyclic supply found; no algorithm; no copied passage; a design has no Lean file, so sorry'd data and `set_option` do not arise.

**Sources: the seeded sample (15 sections), each opened in OAI26lib at commit 25d68c0.** 1.3: Switches.lean (`Realizes` with mass `card(FinEmb) ≤ #ev·2X^40` and tags at `mk(w∘σ)`, `Realizes.mono` with `f v (a' v m) = a v m`, `Offsets`, `target`, `Prepared`, `SeedOutput`), Op/VPlace.lean (`weight`, `weight_pos`, `sum_weight_mul`, `sum_weight`). 2.4: Spec/Starter.lean (`starter = gridField E 15 ⊔ ℚ⟮I⟯`, `Suitable` with its three fields, `exists_suitable`). 2.5: Spec/Cube.lean (`scale_bounds`: ≠ 0 and < 2^d). 2.6: Spec/Timing.lean (`Timing` six fields, `Timing.input`, `timing`; `dyadic` uses 10200, `pick_prime` uses Bertrand at ⌈exp P⌉). 2.7: Spec/Encoding.lean and Spec/Keys.lean (`Encodes`, `encoding` with n = 6000100·t and m = 100·B·t, `keys` with β_∗ = b). 3.8: Spec/Trinomial.lean (`Root.arch` under `‖w‖ + 1 ≤ exp 1^(n−1)`, `Root.unit`, `Root.unique` under ‖w‖ < 1, 1 < n, p ∤ n), Spec/Uniform.lean (`rad_eq`, `simultaneous`). 3.9: Spec/Theta.lean (`Opens`, `Calm`, the four consequences, `theta`). 3.10: Spec/Closure.lean (`batch_bound` with 2r, `batch_unram`). 3.11: Spec/Fresh.lean (`fee`, `fresh`), Twist/GridBounds.lean (`diffLog_gridField_pow`, for p ∤ m and no other hypothesis). 3.12: Spec/Reduction.lean, Spec/Avoid.lean (`red_order`, `red_all`, `avoid_pair` with both primes > 2). 3.13: Spec/Pole.lean (`pole`). 3.14: Spec/Lifts.lean (`lift_inertia`, `lifts_vertical` covering σ⁻¹τ), Spec/Action.lean (`action_def`, `action_eq`). 3.15: Spec/Stage.lean (`Source`, `Centered`, `Ready`, `Pole`, `Wide` with `B.p = p`, `wide`). 4.17: Spec/Table.lean (`Pole.table` with `card ι ≤ d + 1`, `Stamp`, `Stamp.transfer`, `Table.shift`). 5.20: Spec/Main.lean (`realize`, `reduceToSeed`, OAI26lib line 25–61), Statement.lean (`Sha`, `MainStatement`), Assembly/Top.lean (`impossible` with seven class arguments), and the three class files (Flags/Basic.lean, Initial/Theory.lean, Edge/Interface.lean) against the paragraph on (H2). All statements, hypotheses and constants agree. No locator was flagged unverified by the author. OAI26TSF: §2 (p. 16, OAI26TSF line 750), §2.9 and Lemma 2.18 (p. 37, line 1834, 1838), Definitions 2.19–2.23 (pp. 38–40, lines 1884–1937), Proposition 2.24 with (2.4) (p. 40, lines 1941–1966), the choice of B and W (p. 38, lines 1859–1865), §30 (p. 599, line 29983): all as cited.

**Adversarial pass.**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(c) avoidance | z = 0; order 2; order 6 | δ_e(0) = 0 ≠ 1; 2z = 0; 2^k z of order 6 (k = 0) or 3 | 2-power torsion never avoids | none |
| 1.3(b) mass | ev = ∅ | [K:ℚ] ≥ 1 > 0 = 0·2X^40 | never realises | none |
| 1.3(b) passage | a′(c)(m) = m, f_c = a(c) | χ′ = χ∘f_c; equation sh = action(σ)(−Σβt) + χ(a(c)(m)) unchanged | holds | none |
| 2.4 | y² = x³ − x | 4a³ + 27b² = −4; good primes p ≥ 5; ℚ(E[15]) unramified at p ≥ 7 | {2, 3, 5} suitable | none |
| 2.5 | d = 3 | 3³ − 1 = 26 edges; scales in [−7, 7], zero only for ε = 0 | bounds hold | none |
| 2.6(b) | exponents | log(2^d·P^(10B)) = X^10000·log 2 + 2·10^11·log X ≤ X^10100 = P^101 | holds | none |
| 2.6(c) | t = 101, 102 | 10200·103 = 1050600 = 10300·102; 10200·102 = 1040400 > 10300·101 = 1040300 | needs t ≥ 102 | none |
| 2.6(c) Bertrand | P = 7 | e^7 ≈ 1096.6, ⌈·⌉ = 1097 ≥ 512; 2e^P + 2 ≤ e^(2P) at e^P = 3: 8 ≤ 9 | holds | none |
| 2.7(a) count | t ≤ X | d·n + 200Bt ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000 | holds | none |
| 3.11 | S = {2, 3}; S = ∅ | b = 6, a = 48, a² = 2304; 2311 prime (trial division); v(v+2) = 5340720 = 48·111265; δ = 1 + 48·2318 = 111265; #GL₂ = 28510953055200, quotient 2312; fee(S, 2) = 0.693 + 7.742 = 8.436 ≥ 8·log 2 = 5.545; S = ∅: a = 3, residue 2 mod 9 | holds | none |
| 3.12(b) | y² = x³ + x, p = 3 | ψ₃ = 3x⁴ + 6x² − 1; x² = −1 ± (2/3)√3; abs. value 3^(1/2), so abs(x) = 3^(1/4), ρ = 3^(−1/8) < 1 | p ∤ n needed | none |
| 3.12(d) | l′ = 2, q = l = 3, n₀ = 1; n₀ = 0 | 2(P + y) = 2P ∈ near(e); n₀ = 0: 1 ≤ ord ≤ 0 impossible, so 2^k·red(z) ≠ 0 | l′ > 2 needed; degenerate case holds | none |
| 3.13 | Z = ∅; Z = {0}, T = ∅ | clause "for every z ∈ Z" empty; with Z = {0}: δ_e(2^k·b) = 1 at ramified q ∉ S | the Check is false for Z = ∅ | R02 |
| 3.14(b) | στ; other lifts | g·above(τ) and above(σ) both cover σ; equal on E[D] ⊆ E(K) | homomorphism, independent of lifts | none |
| 3.15(d) room | L = 256 | 2·256^(7/4) + 256 = 32768 + 256 = 33024 ≤ 65536; 2L^(−1/4) + L^(−1) decreasing | holds for L ≥ 256 | none |
| 3.15(d) readiness | hot q, F_i ramified | q ∈ U ⊆ T, q ∉ S; localDiff(F, e) = 0; localDiff(F_j, e) ≤ log q + P^110; batch bound 2(log q + P^110) | holds | none |
| 4.16(b) | q = 2, P ≥ 8/log 2 ≈ 11.54 | 2 log q ≤ (P^111/4) log q; 2P^110 ≤ (P^111/4) log q iff 8 ≤ P log q | holds; fails with P^110 on the right | none |
| 4.16(c) | d + 1 ≤ 2P^100 | P^111·2P^100·P^900 = 2P^1111 ≤ P^2000 | holds | none |
| 4.16(d) | identity for A | g·A − A = Q − g∗Q with Q = above(τ)⁻¹∗hor, using g·ctr = ctr − c(g) for g fixing padQ e | z(σ) − z(τ) = g(σ)·A − A | none |
| 4.17(c) | algebra | action(σ)(−Σβ(μ − action(σ)⁻¹ν)) + action(σ)(Σβμ) = Σβν | = sh | C02 (letter) |
| 4.18(d) | exponents of X | 2·6000100 + 200 − 4·10^10 = −39987999600 ≤ −2·10^10; 4/D ≤ X^(−10^10); d²P²/D² ≤ X^(20000 − 2·10^10) ≤ 1 | holds | none |
| 4.19(c) | X ≥ 2 | X^(−40) − X^(−10000) ≥ X^(−40)/2; d·P^(−200) = P^(−100) ≤ 1/X | holds | none |
| 5.20(c) | N = 4 | periods ≤ 3 divide 24; period ≥ 1 so N!·x = 0 | finitely many classes by Part I §4.17(c) | none |
| 5.20(b), (d) | hypothesis vs conclusion | (H2) names arenas and switches only; (LE) reached through timing and the catalog | not circular | none |
| Conventions | ℚ(i), p = 5; mark | root ≡ 2 goes to −2 ≡ 3; mark(D − 1, 0) = −mark(1, 0) | pinned | none |

**Library declarations opened at the pins.** Mathlib: `Nat.exists_prime_lt_and_le_two_mul_eventually` (NumberTheory/Bertrand.lean, hypothesis 512 ≤ n), `Nat.forall_exists_prime_gt_and_modEq` (NumberTheory/LSeries/PrimesInAP.lean, q ≠ 0 and a coprime to q), `Matrix.card_GL_field` (LinearAlgebra/Matrix/GeneralLinearGroup/Card.lean), `Nat.exists_infinite_primes`, and the compositum of Galois intermediate fields (`IntermediateField.normal_sup` in FieldTheory/Normal/Basic.lean with `IntermediateField.isSeparable_sup`). Tau Ceti: `WeierstrassCurve.sha` (AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.lean), `WeierstrassCurve.Affine.Point.reduction` (AlgebraicGeometry/EllipticCurve/Affine/Point/Reduction.lean; its docstring says the point at infinity and affine points with a pole of x go to (0 : 1 : 0), as the comparison of 3.12 says).

**Supplier citations.** On main: TateShafarevichFiniteness §§2.1(iii) and 3.1(b), HeightsRationalPointsAndObstructions §1.18, EllipticCurves §4.2 exist and say what the comparisons say. At open heads: EllipticCurveEnvironments §§1.1(b)–(c), 4.11(b)–(d), 4.13; PressureLawsAndTaggedPackets Conventions, §§5.4, 5.8, 1.7, 1.10, 2.9; PressureLawsAndTaggedPacketsPartIII Conventions, §§1.2, 3.6. The ten roadmaps of R01 have no roadmap text yet; I read each one's filed text as it stands on the board (three of them were revised after the copies in this package's tree were made, and I read the revisions) and, for the nine that are triaged, the numbering their triage fixes. Every cited section exists there under the cited id and states what is used: Part I §§1, 2, 3(e), 4(a)–(b), 6(b), 7(c), 9, 10(c), 11(b), 13, 14(b), (d), (e), 15, 16(d), 17(c)–(d); Part III §11(e); Part IV §21; LocalDifferentsThroughEmbeddings §§2(b), (e), 3(d), 4(b), 8(b)–(c); its Part II §1(a) law 10, §1(c), §2(b), (f), (i); its Part III §§8(a), (c), 9(a)–(d), 10, 11(a)–(c), 12; AbelianTorsorPointsPartV §1(a)–(b); AbelianTorsorPointsPartVI §§7, 8; EllipticCurveEnvironmentsPartII §§7(a)–(b), 14(a), (c); EllipticCurveEnvironmentsPartIII §1(e). Two exceptions are recorded: the ids of LocalDifferentsThroughEmbeddingsPartIII (2.8, 2.9, 3.10–3.12) are expected ids, that roadmap being untriaged; and Part I §4.16(g) is the question above.

**Dependency check** (output):

```
candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

**Section check** (output, on the README as written; see R01 for what it does not read):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Duplication audit.** Searched the roadmaps on main and at the open heads by object (seed outputs, prepared offsets, the starter field, the stage, the files Jets/Arena and Spec/Stage, the reduction `reduceToSeed`): the only hits are in the open revision of TateShafarevichFiniteness, whose Provenance section names the elliptic route and its two joints and says they "are not planned here". AbelianTorsorPointsPartVI (board) states arenas and switches of a different shape (abstract zone, active branches, lens) for abelian parameters: different objects; its jobs are cited (2.5); its encodings are C04. Planned supplier additions: none (the plan's `gaps` is empty).

Overlap check: read EllipticCurveEnvironments, PressureLawsAndTaggedPacketsPartIII, TateShafarevichFiniteness (main and its open revision), ArithmeticTensorProductFormulaPartIV and InterpolationAtRetainedPlaces by scope; nothing shared with them; with AbelianTorsorPointsPartVI (board), jobs and requests: owner AbelianTorsorPointsPartVI §3.7, cited here; the general definition of "encodes": no owner named (C04).

**Completeness.** Every section has a needs line, a status and locators; every theorem its hypotheses in the sentence; the Checks are true except the one of R02, and each tests something (variants named: additive χ in 1.2, k = 0 only in 1.1(c), P^110 in 4.16(b), l′ = 2 in 3.12(d)). The organisation is the roadmap's own. No LaTeX delimiters, no machine paths, no pull-request numbers in the README.

**Headline theorems.** 3.15(d) and 5.20(b)–(d), as the Summary states them. A design has no `Suggested.lean`; nothing was elaborated (this lane does not elaborate).

Downstream use: 3.15(d) "S suitable ⇒ Wide(E, S, u) for all large u", 7 clauses: suitable → 2.4; large u → EllipticCurveTorsorPoints §1.1; source field → 3.15(a) with Fine of EllipticCurveTorsorPoints §3.13(b); arena → 1.1(b); centered, ready, pole → 3.15(b); opens → 3.9; diffLog → PressureLawsAndTaggedPacketsPartIII Conventions.

Downstream use: 5.20(c) "SeedOutput fails at large u ⇒ periods of twists of E bounded ⇒ finitely many classes ⇒ Ш_loc(W/ℚ) finite for W framed on E", 6 clauses: SeedOutput → 1.3(d); twist, period, killed → EllipticCurveTorsorPoints §§3.6, 4.14; finitely many classes → its §4.17(c); frame → its §4.15(a); Ш_loc → its §4.16; approximation → EllipticCurveTorsorPointsPartIV §5.21.

Downstream use: 5.20(d) "(H2) ⇒ `WeierstrassCurve.sha` of W over ℚ finite", 3 clauses: (H2) → 1.3(d) quantified over E; (LE) → 5.20(b) with EllipticCurveTorsorPoints §4.17(d); Tau Ceti's Ш → `WeierstrassCurve.sha` through EllipticCurveTorsorPoints §4.16(g) (the question above).

Filed text: 21 sections and the preamble compared (board issue 42647); departures: none. Statuses are carried as filed (3.15(d), 4.18(b), 5.20(b) keep their "given" clauses). §§3(a), 5, 8–10, 14(a), 19(a)–(b) are carried as citations of their owners, as filed; the interpolation step of §16(d) is carried through its owner's section (C03); ExistenceOfInitialSquares §23 and PressureLawsAndTaggedPackets §§14, 16 follow those texts to the ids 6.23, 5.4 and 5.8. Beyond the filed text: 5.20(c)–(d), the general forms of 2.7(a) and 3.9(b), the convention on lifts, the Checks.

## Not verifiable

- The sentence of 5.20 that the only known route to (H2) passes through PressureLawsAndTaggedPackets §5.4: it is the filed status; I read `Assembly.impossible` and the three class files, not the chain through Initial/Launch.lean.
- The ids of LocalDifferentsThroughEmbeddingsPartIII (untriaged) and of the other nine board-only suppliers are those their filed texts and triages give; no accepted design fixes them yet.
- Elaboration: not available in this lane.
- Automatic checks set aside as false positives: the ten citations listed as found nowhere are the ten board-only suppliers of R01; they exist as targets on the board.

## Source issues

- none

## For the human reviewers

- Ten of the thirteen supplier roadmaps exist only as board targets (one untriaged, board issue 45885); none is in the merge order. This design fixes section ids that their designs have not yet chosen.
- The headline is conditional on (H2); the README says (5.20, last paragraph) that the only known route to (H2) passes through a statement on zeros of zeta functions (PressureLawsAndTaggedPackets §5.4).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "211970c53b4a45d7e64b0b3e87fd96d4978715fa", "job": "REV-DESIGN-EllipticCurveTorsorPointsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x73"} -->
