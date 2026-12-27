# FIX-DESIGN-EllipticCurveTorsorPointsPartV~2

This round repairs the design after the review REV-DESIGN-EllipticCurveTorsorPointsPartV, which raised two findings, four small corrections and one format note. Files changed: `packages/EllipticCurveTorsorPointsPartV/design/README.md` and `packages/EllipticCurveTorsorPointsPartV/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied differently

No unsigned supplier id remains. Each needs line names the ten roadmaps without ids ("… and the sections of X and Y that the Dependencies of this layer list for this section"). The Dependencies list every one of their ids, signed, section by section. The Conventions sentence that prescribed the bare form now says this instead. The citations table stays, minus C03's clauses.

## Evidence for F01

**Why "differently".** The review asked for signed ids on the needs lines, with the section check's UNRESOLVED lines reported as the true state. This brief counts every `UNRESOLVED:` line as a defect of the README, so the design cannot carry them.
- The ten roadmaps are not on main, not in an open roadmap pull request (the list of open roadmap pull requests has none of them) and not in `ORDER.txt`.
- While that holds, no signed id of theirs resolves on a needs line.

**Counts on scratch copies, same tool and content:**
- The review's form, every id signed on the needs lines and in the Dependencies: `sections: 89 finding(s)`, all `UNRESOLVED … no roadmap has that name`. By roadmap: EllipticCurveTorsorPoints 40, LocalDifferentsThroughEmbeddings 17, LocalDifferentsThroughEmbeddingsPartIII 11, LocalDifferentsThroughEmbeddingsPartII 10, AbelianTorsorPointsPartV 3, EllipticCurveEnvironmentsPartII 3, EllipticCurveTorsorPointsPartIV 2, and 1 each for AbelianTorsorPointsPartVI, EllipticCurveEnvironmentsPartIII and EllipticCurveTorsorPointsPartIII. This matches the review's 90.
- The form applied, named on the needs lines and signed in the Dependencies: `sections: 0 finding(s)`.

**No need is lost.**
- A section-by-section comparison found the same thing in all 20 sections: the supplier ids on the old needs line (89 in all) are exactly the signed ids that the section's entry in its layer's Dependencies now carries (0 mismatches).
- The worker's dependency graph (`depgraph.supplier_edges`, run with the ten names known) finds the same 13 supplier roadmaps on the same lines in all three forms: bare, signed and pointer. For example, EllipticCurveTorsorPoints is found on 22 lines, LocalDifferentsThroughEmbeddings on 15 and LocalDifferentsThroughEmbeddingsPartIII on 13. `sign_problems` returns `[]` in all three forms.

**On what the review saw.**
- The dependency check sees 3 suppliers instead of 13 in every spelling. The cause is that the ten names are on neither the merge order nor main. The spelling does not matter, so no edit here changes the placement "after PressureLawsAndTaggedPacketsPartIII". The ten enter the placement when they enter the merge order.
- The hazard the review names is that the content repository's reader drops an unsigned id that matches one of this roadmap's own ids (1.1–1.3, 2.4, 2.7, 3.8–3.13, 4.16, 4.17). That hazard is gone: no unsigned id of another roadmap remains anywhere in the README.

**Pattern.** All 20 needs lines, all five Dependencies paragraphs and the Conventions sentence are changed. No section's own ids changed.

## F02 (P2) — applied

Old Check of 3.13: "For Z and T empty the avoidance clause still concerns the primes q ∉ S at which K ramifies."

New Check: "For T empty and Z nonempty the avoidance clause still concerns the primes q ∉ S at which K ramifies. For Z empty it asserts nothing, not even of b; this is why 3.15 applies 3.13 to Z ∪ {0}, so that b = b + 0 avoids the pole places."

The plan's test `empty_data` says the same.

## Evidence for F02

- The statement's third clause opens "for every z ∈ Z", so it is vacuous for Z = ∅.
- OAI26lib Spec/Pole.lean, theorem pole: the last conjunct is `∀ z ∈ Z, ∀ q ∉ S, q ∈ T ∨ ¬Unram K q → ∀ (e : Pad q) (k : ℕ), E.delta (.fin e) ((2^k : ℕ) • (b+z)) = 1` (OAI26lib line 46–47 of that file's extraction).

**Pattern.** I searched the README and the plan for every other claim about empty data. They are consistent:
- A pole for Z (3.15(b)) asks avoidance of b itself as well as of every b + z.
- The route of 3.15(d) applies 3.13 to Z ∪ {0}.
- The lightness Check of 1.1 ("the only s is the empty set") and the no-marker Check of 1.3 are correctly vacuous.

## Small corrections and the format note

All were applied; none is disputed.

- **C01.** The Statuses bullet now reads: "A theorem marked T1, other than 5.20(c) and 5.20(d), restates a declaration of the collection's formal library proved there, at the locators given; those two are argued here from the sections their routes cite."
  - I checked each T1 locator: 5.20(a) is the private realize and 5.20(b) is reduceToSeed (Spec/Main.lean).
  - The first assertion of 5.20(c) is the body of the proof of reduceToSeed, and 5.20(d) has no declaration.
- **C02.** Three letter clashes are fixed.
  - Route of 4.17(c): the element of Γ is now s_i ("the t of 1.2 is s"), in "z_i(σ) − ι(s_i)", "𝒮 hits s" and "−Σ_i β_i(m)·s_i".
  - A request in general is now κ: in 2.5 ("every request κ has scale(κ) ≠ 0"; the same pattern as 2.6), in 2.6(b) and its route, in the route of 5.20(a) ("F_κ"), and in the plan's statement of 2.6. The Letters bullet adds "a request in general κ (ρ_e is the disc function)".
  - 3.8(e) now reads "|e(w)| = rad(K, e)". LocalDifferentsThroughEmbeddingsPartIII filed §10(e) (board issue 45885) gives |e(w)| = ρ_p and rad(K, e) = ρ_p for K Galois, so the statement is unchanged.
- **C03.** The Conventions row for LocalDifferentsThroughEmbeddingsPartII §1.2 now lists (b), (f), (i); (a) and (k) were used nowhere. The route of 4.16(d) now cites LocalDifferentsThroughEmbeddingsPartIII §3.11(c) with the gloss "(which composes the integral interpolation of LocalDifferentsThroughEmbeddingsPartII §1.2(k) and (i) with X^n − 1)". I checked two texts:
  - LocalDifferentsThroughEmbeddingsPartIII filed §11(c) (board issue 45885, read) states P(h(zθ)) = h(x) for h ∈ inertia e. Its route applies Part II §2(k) to y = (zθ)^n − 1, reads the result through §2(i) and takes P = Q(X^n − 1).
  - The LocalDifferentsThroughEmbeddingsPartII design (board pull request head 1a529cc) has 1.2(i), *Representatives*, and 1.2(k), *Integral interpolation*.

  The plan's supplier entry already listed (b), (f), (i).
- **C04.** I chose the review's first option: 2.7(a) is again stated at the generality filed. It now reads "For the d, W, r and Γ of u, a *row* is …", and an encoding for u is "a family of rows indexed by {0, …, cap − 1} that encodes". The plan's target statement and its `Encodes` entry say the same. Why:
  - OAI26lib Spec/Encoding.lean declares `structure Row (u : Param)` and `def Encodes {I} [Fintype I] (r : I → Row u)`, at the generality of one parameter u. The filed §7(a) has the same generality.
  - AbelianTorsorPointsPartVI's filed §8(a) (its 3.8) states the definition for the parameters of the abelian case (its needs: §§2, 7 and Part V §1(b)), not for arbitrary d, W, r and Γ. So neither roadmap owns a general definition, and neither needs to cite the other.
  - Scope's "Not treated here" now says that AbelianTorsorPointsPartVI states the arenas, encodings, catalog and stage of the collection's ambient abelian varieties. The 2.7 Check "Compare" stays.
- **N01.** The Numbering bullet now reads "5.20(c) and 5.20(d) are cited by these labels only."

## Checks

Dependency check (`gate --candidate … --only EllipticCurveTorsorPointsPartV`):

```
candidate: EllipticCurveTorsorPointsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 954 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name EllipticCurveTorsorPointsPartV`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f)
sections: 0 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan checks:
- `lanes.design.validate_plan(plan, "EllipticCurveTorsorPointsPartV")` returns `[]`.
- `design_summary` prints "design of EllipticCurveTorsorPointsPartV: 5 layers, 20 targets, 41 tests, 0 gaps".

Dependency graph: `depgraph.supplier_edges` finds 13 supplier roadmaps when the family names are known and 3 when only the merge order and main are known. `sign_problems` returns `[]`.

A design has no `Suggested.lean`, so nothing was elaborated.

## Adversarial pass (new and changed statements)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.13 Check "Empty data" | Z = ∅, T = ∅; Z = {0}, T = ∅; Z = {z₀} with red_e(z₀) of infinite order at every pad of V ∪ {l, l′} | Z = ∅: "∀ z ∈ ∅" asserts no value of δ_e at b. Z = {0}: n₀ ≥ ord(red_e(0)) = 1, b = x + y of order l^(n₀)·l′^(n₀), and δ_e(2^k·b) = 1 at every q ∉ S with q ∈ T or Unram(K, q) failing. Z = {z₀}: n₀ = 0 is allowed, then x = y = 0, b = 0 and K = L, and the clause gives δ_e(2^k·z₀) = 1 (3.12(d) at n₀ = 0) | new Check true; old Check false at Z = ∅ | Check and plan test reworded |
| 4.17(c), identity of the route with s_i | one index, β = 1, μ = (1, 0), ν = (0, 1), action(σ) the swap of the two coordinates of Γ | action(σ)⁻¹(ν) = (1, 0), so s = μ − (1, 0) = 0; action(σ)(−β·s) + χ(β·μ) = 0 + (0, 1) = ν = sh. In general: action(σ)(Σβ_i(μ_i − s_i)) = Σβ_i·ν_i | holds; s no longer clashes with the term t_i | letter |
| 4.17(c), hitting | ι = mark (centered) | ι(s_i) = mark(μ_i) − mark(action(σ)⁻¹(ν_i)), the two marks of the route | consistent with 1.2 (hits s) | letter |
| 2.5, 2.6(b) with κ | κ the job with every ε_i = 1, d = 3; κ = ordinary i = 0 | scale = 7 < 2^3 = 8, so m ≤ 7·period(7·T) < 8·period(7·T); scale(0) = 1 | unchanged | letter |
| 3.8(e) | K Galois, pad e at p ∈ S | LocalDifferentsThroughEmbeddingsPartIII filed §10(e): rad(K, e) = p^(−1/idx(K, e)) = p^(−1/e_p) = ρ_p and \|e(w)\| = ρ_p | \|e(w)\| = rad(K, e), same statement | ρ_p dropped |
| 2.7(a) at the parameters of u | t ≤ X; x = 0, y = 0; consumers 2.7(b), 4.18(a), 4.18(c), 4.19(d) | d·n + 200·B·t ≤ 6000100·X^10001 + 4·10^10·X ≤ X^200000 = cap; β_k = 0; each consumer uses an encoding for u only | route, Checks and consumers unchanged | generality as filed and as in Spec/Encoding.lean |
| Statuses sentence | every T1 locator | 5.20(a): realize; 5.20(b): reduceToSeed (Spec/Main.lean); 5.20(c): proof body of reduceToSeed; 5.20(d): no declaration | sentence true with the exception | exception named |
| Route of 4.16(d), clause | LocalDifferentsThroughEmbeddingsPartIII filed §11(c) and its route; LocalDifferentsThroughEmbeddingsPartII design 1.2(i), (k) | Q from §2(k) for y = (zθ)^n − 1, read through §2(i); P = Q(X^n − 1) has integral coefficients; P(h(zθ)) = Q(h(y)) = h(x) | the clause describes the cited section | clause added |
| Pointer needs lines | each section: old needs ids against new Dependencies ids | 20 sections, 89 ids, 0 mismatches; supplier_edges 13 = 13 | no need lost | form only |

## Beyond the filed text

Nothing new. 2.7(a) is no longer a generalisation beyond the filed text: it is back at the filed generality. The pointer clauses on the needs lines are a form of citation, not content.

## For the maintainers

- **Signing later.** When any of the ten roadmaps gains a roadmap pull request (or reaches main), its ids can go back onto the needs lines, signed. The section check then reads them at that head.
- **The review's question for the author, 5.20(d).** It rests on EllipticCurveTorsorPoints §4.16(g). That clause is G5(g) of Part I's triage (`packages/EllipticCurveTorsorPoints/target.md`: "G5 is 4.16(f)–(g)") and is in neither version of Part I's filed text. Part I has no design yet. If its design does not adopt G5(g), 5.20(d) must carry the comparison with Tau Ceti's `WeierstrassCurve.sha` itself. Nothing changed for it here.
- **Names cited by other roadmaps.** No id or section changed, and no other roadmap cites 2.7(a) at a generality wider than u.
- **Ownership.** This round adds no construction. The narrowing of 2.7(a) removes the overlap with AbelianTorsorPointsPartVI §3.8.
- **Untrusted text.** Nothing suspicious in the review or in the fetched texts.

## Filed text

| Filed section | Here | Row |
| --- | --- | --- |
| Preamble (statuses, notation) | Conventions | reworded: the citation form (F01), the Statuses exception for 5.20(c)–(d) (C01) and the Numbering bullet (N01); statuses are carried as filed |
| §5 | 2.5 | cited: AbelianTorsorPointsPartVI §3.7; the letter of a request is now κ |
| §6 | 2.6 | reworded; letter κ in (b) and its route |
| §7 | 2.7 | reworded; (a) is again at the filed generality (the d, W, r and Γ of u) |
| §8 | 3.8 | cited: LocalDifferentsThroughEmbeddingsPartIII §3.10(a)–(e); "ρ_p =" dropped from (e) |
| §13 | 3.13 | reworded; statement unchanged; the design's Check corrected (F02) |
| §16 | 4.16 | reworded; the filed route citation of LocalDifferentsThroughEmbeddingsPartII §2(k) and §2(i) (= §1.2(k), (i)) is named again, as what LocalDifferentsThroughEmbeddingsPartIII §3.11(c) composes (C03) |
| §17 | 4.17 | reworded; letter s in the route of (c) |
| §20 | 5.20 | reworded; letter κ in the route of (a) |

## Doubts about the filed text

None new.
