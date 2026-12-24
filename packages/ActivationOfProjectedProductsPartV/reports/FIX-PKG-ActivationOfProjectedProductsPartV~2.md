# FIX-PKG-ActivationOfProjectedProductsPartV~2

One review, `REV-PKG-ActivationOfProjectedProductsPartV`, with one finding (F01, which its later paragraphs also call R01), one small correction (C01) and one format note (N01).

## F01 (P2) — not actionable in this package: signing the citations needs Parts I, II and IV to have text the checks read (their designs accepted and inserted before this roadmap in the merge order, or their roadmaps opened as pull requests); that is a merge-order decision outside this package

No edit. The facts the finding states are true. The citations are written `ActivationOfProjectedProductsPartII 4.14;`, with the full name and no sign, and no check reads the three suppliers. The repair it asks for cannot be made from this folder, as the review itself says ("can be made only once those three roadmaps have text the checks resolve … Until then the citations should not be removed, and the supplier sections should not be restated here").

Evidence:

- **Where the suppliers stand.** On the board's main branch the REV-DESIGN reports of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV all have the verdict `needs_changes`. Their latest design heads are the FIX-DESIGN~2 rounds 103f10e55 (Part I), e5e36a76f (Part II) and 0927a7a94 (Part IV). None of the three is in `merge-order/ORDER.txt`, either in this checkout or on the board's origin/main: those list only Part III (lines 537 and 539) and this roadmap (lines 568 and 570). None is on the content repository's main branch, and none is in the list of open roadmap pull requests.
- **The signed form is refused.** I made a scratch copy of the README with the sign on all 146 family citations and ran `gate --sections` on it. It gives `sections: 23 finding(s)`, every one of them `UNRESOLVED: … ActivationOfProjectedProducts §…: no roadmap has that name`. The brief counts an UNRESOLVED line as a defect of the README.
- **Signing does not change the placement.** The depcheck with the board's origin/main ORDER gives `110 roadmaps, 506 edges, 0 problem(s)` for the signed copy, the same as for the bare README. Neither form lets the check see the family, so placing this roadmap after Parts I, II and IV is the intake's job.
- **No edge is lost in the bare form once the suppliers can be read.** I made a scratch clone of the content repository. I added the three design READMEs at the heads above, and the READMEs of PressureLawsAndTaggedPackets and its Parts II–IV and of ArithmeticTensorProductFormulaPartX at their open pull-request heads. Then I read `gen_goals.Closure(...).stated_edges` for this roadmap's units in each form:
  - bare: 122 edges;
  - signed: 122 edges.

  The two edge lists are identical: 73 edges go to the family, 31 are internal, and `unresolved` is `[]`. So the risk the finding describes ("an id with no sign is dropped whenever this roadmap has a section of that number") does not arise here. It applies to a second id after one opener (`Name 1.3, 7.1`), and here the full roadmap name stands before every id.
- **Every cited family id exists at those heads**, with the clauses the review's table lists:
  - Part I: §§1.2, 2.4, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12 and 5.13;
  - Part II: §§1.1, 1.2, 1.18, 2.6, 2.8, 2.9, 3.11, 3.12, 3.13, 4.14, 4.15 and 4.16;
  - Part IV: §§1.1, 1.2, 2.8, 3.9, 3.10, 3.13, 4.14, 4.16 and 4.17.

  Part IV's FIX-DESIGN~2 round changed none of these. It reworded the reference for box(c, w) in its 3.10(b) and added citations of ArithmeticTensorProductFormulaPartII §1.4.

When those roadmaps can be read, each family citation on the `*Needs:*` lines and in the Dependencies paragraphs takes the sign, `ActivationOfProjectedProductsPartII §4.14` and so on. Nothing else in the text changes.

## Small corrections and format notes

- **C01, applied.** The review is right. Part IV §4.16, at design head 0927a7a94, opens "A *cabin* on a finite nonempty set α", and its Radar quantifies over finite nonempty α. The library agrees with this package:
  - OAI26lib AX/Radar/Surface.lean, line 28: `structure Cabin (C : B.Coast) (α : Type)`, with no finiteness;
  - AX/Radar/API.lean, line 37: Radar quantifies over `[Finite α] [Nonempty α]`;
  - AX/Relay/Station.lean, line 34: `station_price` takes `(P : Cabin C α)`, and at line 66 it pulls back along `s.reel.port`;
  - AX/Relay/Bid.lean, line 29: `Cabin C E.Ω`, and at line 85 `station_price` is applied to `P.comp c.emb`.

  Changes:
  - 2.8 opening. Old: "Ψ a cabin on a set α (Part IV §4.16)". New: the clause that a cabin on any set is Part IV §4.16's data with its formulas, whose only sums are finite, and that it pulls back by composition. Radar speaks of finite nonempty sets only, and the routes of (c) and (d) apply it there.
  - 2.8 route (d) now names the pull-back of Ψ along emb_c.
  - The same construction elsewhere: in the 2.9 opening, "a cabin with wire bits f" becomes "a cabin on Ω_E (2.8) with wire bits f". The §4.16 line under `## Exact supplier contracts` and the 2.8 entry of `## Scope and ownership` say the same.
- **N01, applied.** In the Check "An interval against two" of 2.7, "−m₁" becomes "−p₁" and "m₁ + m_∗/2" becomes "p₁ + p_∗/2". No other `m`-coordinates occur in the README or in `Suggested.lean`.

## Checks run

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartV/Suggested.lean`, run from the content checkout: exit 0, no output. The file is unchanged and declares nothing, so there are no signatures for a `#check @name` comparison, and none changed.
- **Dependency check** (`gate --depcheck … --order merge-order/ORDER.txt --movable`): `depcheck: 110 roadmaps, 506 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
  sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Process-residue scan** of the README: no hits.
- **Unchanged files:** `additions.json`, `additions/`, `design/plan.json`, `sources.toml` and `metadata.toml`. No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.8, cabin on any set α | α = ∅; α = Ω_E; a pull-back f : β → α; wrong model "α finite" | ∅: every bit is the empty map, and air_j, In, Out are configurations on ∅ (PressureLawsAndTaggedPacketsPartII §1.2 allows any set of labels); the radar is never applied to it. Ω_E: air_j is a pointwise sum of at most #wires² products (Part IV §1.2(a), chords over any commutative ring, here α → ℤ/2) minus #sea(j) echoes; In has #wires records and Out has #entries records. Pull-back: (Ψ∘f).air_j = air_j∘f, because chords and sums are pointwise. With "α finite", (d) (α = Ω_E) and the cabin (f, proj raw) of 2.9(b) could not be stated | true | clause added |
| 2.8(c), Radar used on finite nonempty sets | the trial of a station s | a station is a ready reel on a finite nonempty Ω with port Ω → α (PressureLawsAndTaggedPacketsPartIV §2.2); the route applies Radar to Ψ pulled back along the port, a cabin on Ω | true | sentence added |
| 2.8(d) route, pull-back along emb_c | start u, μ = −D·u | shore = Σ_o exact(0, send o) becomes Σ_o record(core(−D·u), send(o)∘emb_c), so each port bit of Ψ∘emb_c is held at core(μ); far = Σ_i exact(depth(i)/D, wire_i) becomes Σ_i record(core(depth(i) − D·u), wire_i∘emb_c) = shift_μ In; near becomes Σ_j record(core(beat − D·u), air_j∘emb_c) = shift_μ Out. This is the library's report_held, report_far and report_near | true | route step named |
| 2.9 opening, cabin on Ω_E | one edge (x, y, z), sea(j) = ∅ | air_j = f_x·f_y − 0 = raw(f, j), as in the Check "Ordered pairs" and in Part IV's Check "One entry, two wires" | true | wording |
| 2.7 Check, faces in p | L₁ = [0, 2], L₂ = [−3, −1/2], K = [−1, 1] | at dir(x) = (1, x) the faces take the values −p₁ ↦ −x, p₁ − 2p_∗ ↦ x − 2, p₁ + p_∗/2 ↦ x + 1/2 and −p₁ − 3p_∗ ↦ −x − 3. −x changes sign at 0; x + 1/2 changes sign at −1/2 on [−1, 0] and is ≥ 1/2 on [0, 1]; x − 2 ≤ −1 and −x − 3 ≤ −2 on K. Pieces: [−1, −1/2], [−1/2, 0], [0, 1] | true | notation only |
| Contracts, §4.16 line | Part IV design head 0927a7a94 | definition "on a finite nonempty set α"; Radar "for every finite nonempty α" | agrees | wording |

## Beyond the filed text

- 2.8: the explicit definition of a cabin on every set by the formulas of Part IV §4.16, and the step in route (d) that pulls Ψ back along emb_c. The filed text already speaks of "a cabin on a set α", with α = Ω in (d). These lines make that definable against Part IV's text.

## For the maintainer

- **Merge order.** PressureLawsAndTaggedPacketsPartV is at line 571 of the board's ORDER, after this roadmap (570), and Part IV's design cites it (its §2.3). So the intake of Part IV will land below this roadmap, and this roadmap must then move after Parts I, II and IV. When the three are inserted, the depcheck with `--movable` prints the `moved:` line, and that is the point at which the signs go on (F01).
- **Part IV and cabins.** Part IV §4.16 could drop "finite nonempty" from its definition of a cabin and keep it in Radar, as its library does. The clause in 2.8 would then be a citation.
- **Station prices.** PressureLawsAndTaggedPacketsPartIV §2.2 opens with the standing sentence that label sets are finite and nonempty where prices are taken. 2.8(c) keeps α arbitrary, as the filed §8(c) and the library's `station_price` do. Its one use, in route (d), is on the labels of a gallery.
- **Names.** No name or id that another roadmap cites changed. 3.14, which SimultaneousArithmeticRealization cites (Downstream consumers), is untouched.
- **Ownership against open work.** Unchanged since the package: the only new text is the cabin clause. Its owner is Part IV, a board design, so it cannot take a supplier addition, and the clause stays in 2.8.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §8 | 2.8 | reworded: the filed "P a cabin on a set α (Part IV §16) … α = Ω" is carried. The definition of a cabin on every set is written out (C01), and route (d) names the pull-back along emb_c |
| §9 | 2.9 | reworded: "a cabin with wire bits f" becomes "a cabin on Ω_E (2.8) with wire bits f" |

No other filed section was touched. N01 changed only a Check of 2.7, which is not filed text.
