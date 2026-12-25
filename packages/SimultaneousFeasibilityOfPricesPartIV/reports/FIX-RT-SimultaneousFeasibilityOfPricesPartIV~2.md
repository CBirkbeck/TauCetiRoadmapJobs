# FIX-RT-SimultaneousFeasibilityOfPricesPartIV~2

Repair of red-team round 2 (passes a and b) on `packages/SimultaneousFeasibilityOfPricesPartIV/README.md`. Both passes accepted, with no finding. There were three small corrections (a/C01, b/C01, b/N01 read as a correction) and two format notes (a/N01 = b/N02). All are applied; b/C01 is applied in a wider form. Only `README.md` changed (8 lines). `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartIV~2a/C01, RT-SimultaneousFeasibilityOfPricesPartIV~2b/N01 (C) — applied

Check of 5.20: "…and the start clause fails for it" → "…so the wallet of the empty state is no start wallet and the route's witness of the start clause is lost". Earnings lower spent = Σ ht − Σ wt·earned (SimultaneousFeasibilityOfPricesPartIII §2.5) at later states, so nothing is claimed of them.

## RT-SimultaneousFeasibilityOfPricesPartIV~2b/C01 (C) — applied differently

Paragraph after 5.20: "clauses (4), (5), (7), (9) and (10) … applied in 3.11, …" → "clauses (1), (2) and (4)–(10) … applied in 2.5, 3.11, …", 4.13(b) typing img, out by (1), (2) and p, ŷ by (6), (8). Wider than suggested: `type_img`, `type_out` use (2), (1); 2.5 applies (2), (10). The §2.4 contract bullet now names seat types.

## RT-SimultaneousFeasibilityOfPricesPartIV~2a/N01, RT-SimultaneousFeasibilityOfPricesPartIV~2b/N02 (N) — applied

Six route citations now carry signs: "ActivationOfProjectedProducts §4.10(c)–(d), §3.7(b)" → "§§4.10(c)–(d) and 3.7(b)" (1.1). The same change gives §§2.3(d) and 3.8(a) (2.4(c), 3.6), §§3.8(a) and 4.11(a) (2.4(c)), §§2.3(d) and 4.11(b) (4.18), and SimultaneousFeasibilityOfPricesPartIII §§2.4(10) and 4.12(e) (3.11(b)). The bullets under the `### From …` supplier headings keep their form.

## Supplier citations of the changed text

Only the form of these citations changed: no *Needs:* line and no Dependencies paragraph changed. Each id was read at the head where it now stands: SimultaneousFeasibilityOfPricesPartIII at its open head cd8f9a2; ActivationOfProjectedProducts at its board design head 103f10e, read-only.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProducts §§4.10(c)–(d) and 3.7(b) | yes | yes | 4.10(c) is the step bill with −s·charge + bonus, and 4.10(d) the secant bound; 3.7(b) is the convergence of bills to the price |
| 2.4 | ActivationOfProjectedProducts §§2.3(d) and 3.8(a) | yes | yes | 2.3(d) is the class of stitched tests; 3.8(a) says bids pass to smaller tests |
| 2.4 | ActivationOfProjectedProducts §§3.8(a) and 4.11(a) | yes | yes | 4.11(a) is the bid d·H(A, f) for A@0 + exact(d, f) |
| 3.6 | ActivationOfProjectedProducts §§2.3(d) and 3.8(a) | yes | yes | stitching base_T(a ∪ b) |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4(10) and 4.12(e) | yes | yes | 2.4(10): T(f, α, x) is live at x + f; 4.12(e): beams are typed "by (1) and (2) of 2.4" |
| 4.18 | ActivationOfProjectedProducts §§2.3(d) and 4.11(b) | yes | yes | 4.11(b): extending a bid by a test known from A |
| 5.20 (paragraph) | SimultaneousFeasibilityOfPricesPartIII §2.4 | yes | yes | clauses (1)–(11) as listed at cd8f9a2: (1) products, (2) homomorphisms, (6) seats of dummies typed, (8) the translator typed |

## Adversarial pass on the changed text

No statement, hypothesis or status changed. The table covers the reworded Check, the corrected list of clauses and the re-signed citations.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Check of 5.20, ht(y) = 0 | empty stage: trace start({y}), no ticket, ink 0 | spent = ht(y) − Σ_v wt(v)·earned = 0 − Σ_v wt(v)·0 = 0. The start trace has earnings 0 (SimultaneousFeasibilityOfPricesPartIII §2.5, Check "spent height of the start trace") | start witness: ink 0, spent 0 | none |
| Check of 5.20, ht(y) = 1 | the same stage | spent = 1 − 0 = 1 ≠ 0, so the wallet of the empty state fails "ink 0 and spent 0". A later state has spent Σ_r ht(r) − Σ_v wt(v)·earned_τ(place v), which positive earnings lower | only the loss of this witness follows; "the start clause fails" does not | reworded |
| Paragraph after 5.20, (1) | 4.13(b): out = zip(left src, ŷ) | typed on K × I from left src (typed on K) and ŷ (typed on I). OAI26lib IPC/Mist.lean `Ready.typed_zip` uses `works.typed_pi` | applied in 4.13 | added |
| same, (2) | 4.13(b): img = right src and left src; 2.5(a), (b): h∘u and the coordinate isomorphism | OAI26lib IPC/Beam.lean `typed_left` and `typed_right` use `works.typed_map`; IPC/Plank.lean `Safe.wire_equiv` and `Sound.bundle` use `works.typed_map` | applied in 2.5 and 4.13 | added, with 2.5 |
| same, (3) capacity | every route of the README | no route uses x@t appended to x@s at fee (t − s)·vol α; in OAI26lib `works.capacity` occurs only in IPC/Entropy.lean and IPC/Reverse.lean, which are not this roadmap's files | not applied; the list stays without (3) | none |
| same, (4), (5), (7) | 4.14 and 4.15 step 2; 4.13(b) | rate(dummy I) = vol I; ht(dummy) = ht(fuel) = 0 (`works.dummy_rate` in Deck.lean and Floor.lean; `dummy_ht` and `fuel_ht` in Arm.lean) | as listed | none |
| same, (6), (8) | 4.13(b): p and ŷ = T_f img | Arm.lean `type_p` uses `works.dummy_typed`, and `type_y` uses `works.translate` | applied in 4.13 | added |
| same, (9) | 4.13(b), root permutations | Arm.lean uses `works.symmetry` for ŷ∘π = ŷ and z∘π = z | as listed | none |
| same, (10) | 3.11(b), 4.15 step 3, 4.18(c), 2.5(e) | T_f β_y is live at β_y + f in 2.5(e) (IPC/Shadow.lean `Sound.image` uses `works.known`); IPC/Trio.lean, Floor.lean and Arm.lean also use `works.known` | 2.5 was missing from the list | added 2.5 |
| same, (11) | translator calculus | `works.linearity` occurs only in IPC/Mist.lean (SimultaneousFeasibilityOfPricesPartIII §4.13(a)), so it enters through that cited section | covered by "the cited sections" | none |
| Contract bullet §2.4 | clause (6) | "rate and height of dummies and the types of their seats": the bullet now names (4)–(6) | matches §2.4 at cd8f9a2 | reworded |
| Re-signed route citations | each id at its head | AOPP design 103f10e has 2.3(d), 3.7(b), 3.8(a), 4.10(c), 4.10(d), 4.11(a) and 4.11(b) as clauses of those headings; SimultaneousFeasibilityOfPricesPartIII cd8f9a2 has 2.4(10) and 4.12(e) | ids unchanged; only the sign changed | form |

## Checks

- Elaboration: `lake env lean packages/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean`, run from the content checkout, exits 0 with no output. The file is unchanged and declares nothing, so there are no binders to compare with `#check @`.
- Dependency check: `depcheck: 128 roadmaps, 598 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. A paired run on the README before this repair gives the same line.
- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)` and `sections: 0 finding(s) against bf9880af6915 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Gate failures listed by the brief: none.

## Notes for the maintainer

- No Lean name and no section id changed, so other roadmaps need no change.
- SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts are still board designs (ActivationOfProjectedProducts at 103f10e, PR state open), not in ORDER. As before, their sections stay out of the *Needs:* lines and appear only in the Dependencies paragraphs and at the claims.
- Ownership against open pull requests was not re-searched: no construction was added.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §1 | 1.1, route of (b) | same: only the form of the citation changed (signed §§) |
| §4 | 2.4, route of (c) | same: citation form only |
| §6 | 3.6, route | same: citation form only |
| §11 | 3.11, route of (b) | same: citation form only |
| §18 | 4.18, route of (a) | same: citation form only |
| §20 | 5.20 | same: statement, route and status as filed. The Check and the paragraph on readiness that this round corrects are additions from earlier rounds, not filed text |

## Beyond the filed text

- The Check of 5.20 now names only the lost witness. The paragraph after 5.20 now lists machine clauses (1), (2), (4)–(10) and section 2.5. The §2.4 contract bullet now names the types of dummy seats. All three refine additions from earlier rounds.

## Doubts about the filed text

- none
