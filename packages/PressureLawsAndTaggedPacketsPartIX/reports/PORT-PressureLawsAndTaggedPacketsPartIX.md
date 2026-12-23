# PORT-PressureLawsAndTaggedPacketsPartIX

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-ix`, from main at 6a08b50.
- Head commit: a520178683dfd15708d4a04b2cb00191396580e7, "PressureLawsAndTaggedPacketsPartIX: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIX/{README.md,Suggested.lean,metadata.toml}` and changes nothing else.
- Build: `lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX.Suggested` ends with `Build completed successfully (4020 jobs).` There are 6 warnings, all `declaration uses 'sorry'` (lines 77, 84, 93, 103, 129, 138), and nothing else.
- Gate: `gate PressureLawsAndTaggedPacketsPartIX: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`, with the note `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (its open pull request at 4300cfd; the number is left out here)`.

## Draft pull request body

This roadmap is the ninth of twelve parts of the pressure-law family. It serves three end goals, each stated given named inputs: the zeros of the completed L-function of an elliptic curve over ℚ lie on Re s = 1 (ZerosOfEllipticLFunctions); the rank of the curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). The route to them is the packet estimates of PressureLawsAndTaggedPackets, whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves. This part supplies the last block of that proof, at the prime 2:
- It realises triforms with explicit widths in a live game over a field, and uses them to correct a sign against its reference folio.
- It allocates token counts to the three coordinates of a share and builds nets of centres. It runs the strong induction over token counts, each node paid for by the width potential k − √k/2; `Suggested.lean` states the payment theorem and the laws of an allocation against Mathlib.
- It proves the token lemma: the outputs carry m tokens within e^(−5t)/m in log frequency and agree on hues wherever the inputs do. Through products of games this gives finite vocabularies of output errors and a response table.
- It assembles one lane of the perturbation gate, the transaction that Part X runs in its perturbation game.

Every statement restates, in the roadmap's own words and with complete routes, the gate calculus of the formal library that accompanies OpenAI's 2026 preprint on the Riemann hypothesis for elliptic curves over ℚ. Both the preprint and the library are machine-written and unrefereed.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets (open roadmap pull request; cited at §2.9 and §2.10 and its Conventions, all checked at its head 4300cfd).

The other suppliers are not pull requests. See "Unresolved" below:
- PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are accepted designs on the board and are listed in the merge order.
- PressureLawsAndTaggedPacketsPartVII and PressureLawsAndTaggedPacketsPartVIII are designs on the board under revision (their latest reviews ask for changes) and are absent from the merge order.

## Unresolved

1. **Suppliers that are not yet roadmaps (ordering; for the maintainer).** This roadmap cites sections of four parts that are on no branch of the content repository: PressureLawsAndTaggedPacketsPartV 2.3, 2.4, 4.8; PartVI 1.3, 1.6, 2.7, 3.11, 3.12, 3.13; PartVII 2.5, 3.8, 3.10, 4.11; PartVIII 1.1, 2.3, 2.5, 3.6, 3.7, 3.8.
   - Parts V and VI precede this roadmap in the merge order (V sits directly above it).
   - Parts VII and VIII are not in the merge order at all. Under the brief's list of allowed suppliers they are therefore not consumable yet. Their designs are under revision (board pull requests at heads d3e6bb7 and 26313c8).
   - I did not move their content down into this roadmap. That would mean planning the triform, tiles, patches, folios, the prefix relation and prefix fuel a second time here. It would also contradict the filed text, which takes those objects from Parts VII and VIII as "owned elsewhere".
   - The citations stay as the accepted package has them. This roadmap should merge after Parts V–VIII become roadmaps, as the accepted review (C01 and "For the human reviewers") already says.
   - Neither the dependency check nor the section check reads these edges today (both report 0 problems), so their clean output says nothing about them.
2. **Section signs on the citations of Parts V–VIII (review remark C01, not yet applicable).** The house style wants `PressureLawsAndTaggedPacketsPartV §2.4` on needs lines and in Dependencies paragraphs. I added the signs, and the section check then reported 65 blocking `UNRESOLVED: … no roadmap has that name` lines, because those parts are not roadmaps. I reverted the signs for Parts V–VIII and kept them for PressureLawsAndTaggedPackets §2.9 and §2.10, which resolve.
   - Every needs item names its roadmap directly before its id (`PressureLawsAndTaggedPacketsPartVIII 3.7`). So when the parts become roadmaps, the ids are read as theirs and not as this roadmap's own.
   - The signs should be added then, in a revision of this roadmap, and the ids resolved again: Parts VII and VIII may still renumber.
3. **Summary length.** The opening overview is about 640 words, above the guide's "about 500". The four headline theorems carry their full hypotheses, and the token-lemma and lane statements gained the supply conditions that review remark C04 asked for. I kept them precise rather than shortening them to topics.
4. **Licence (carried from the accepted review, for the human reviewers).** `Suggested.lean` declares `precision`, `radius`, `Center`, `reserve`, `speed`, `bonus` and `cost` with the names and bodies of the `Token.*` declarations in openai/math, Sharp/Gate/Shares.lean and Reserve.lean (Apache-2.0 per the source manifest).

## What changed in the port

**README.**
- *Opening overview.* Rewritten from what the package states, adding no claim:
  - the end goal and the chain to it come first, as filed;
  - the four headline theorems are given with their hypotheses;
  - the five nearest supplier roadmaps follow, then the guide to the layers.
- *Review remarks.* C04 applied: the token-lemma headline now says the m tokens are carried on every track on which v lies at order 0 and each x_i(u) carries one token within e^(−4t) of z + log u. The lane headline now says the tokens are carried on every track that the readings supply, and its decode clause is stated as likeness on a hue.
- *N01 applied.* In the route of 2.6(d) the idle middle step is replaced: `k^(1/4) ≥ e^(2.5t) ≥ e^t·t ≥ 10^40·C·e^t`, and it suffices that `10^35·C·e^t ≤ k^(1/4)`.
- *Conventions, "The other parts".* Reworded timelessly. It now says the parts "are numbered as this part is" instead of "the ids cited here are the ones planned for their sections".
- *Supplier contract of PressureLawsAndTaggedPacketsPartVII 4.11(c).* Now states its hypotheses: prefix fuel, live game over a number field, Scale, g ≥ 32, bounds at every embedding, order m and precision g of the prefix relation. These are as at the design head d3e6bb7.
- *Layer 2 opening.* Now says that, apart from the sharing theorem 2.5(c), the layer is plain arithmetic. 2.5(c) runs in a game.
- *Already applied in the package.* C02, C03, C05, C06 and N02: the any-field reading of Part V's 4.8, the Locator notes on shares, "on a nonempty Ω", the Part X ids, and the name "integral prefix code".
- *Order.* The package README was already in the required order: overview, Conventions, Layers 1–4, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section moved.
- *Section tags.* None existed, and none were added.

**Suggested.lean.**
- Kept as in the package. It states the headline that is statable at the pins, the payment theorem 2.6(e)/(g). It also states five Layer 2 results the token recursion rests on (2.4(b), the centre and window laws, 2.5(a), the square-root gap). None is an API restatement, a boundary case or one-tactic: the accepted review probed each, and I re-checked them numerically (table below).
- The only edit is in the module docstring: the citations of PressureLawsAndTaggedPackets carry `§§2.9–2.10`.
- Imports are unchanged: `Mathlib.Analysis.SpecialFunctions.Log.Basic` alone.

**Moved from the Lean to the README.** Nothing.

**Supplier replacements and duplication removals.** None.
- I searched main, the open roadmap pull requests and the board packages by object for: token lemma, width potential, nets of centres, response table, perturbation gate, triform, reference folio, square-root gap, allocation of k. Nothing was found outside this family.
- The pinned Mathlib has no allocation, width potential or net of centres (Loogle returned nothing for these names; the near-matches are generic lemmas on `Real.log`, `Real.exp` and `Real.sqrt`).
- `additions.json` is empty, and no supplier gap is declared or left.
- This roadmap owns what it states: the family assigns these objects to Part IX, and Part X's design cites them here (its 1.5(f), 2.8(b) and 4.11 cite this roadmap's 2.6, 3.9, 4.10 and 4.11).

**Elaborated signatures.** I put `#check @name` for all 15 declarations (and the Mathlib names the README cites) in one scratch file and elaborated it once against the built module.
- Every type matches its README statement. `Allocation`, for instance, is the total plus the three clauses for each `j`; `Allocation.payment` has `thin : Bool` explicit and the hypotheses `1 ≤ C`, `reserve C ≤ A`, `A ≤ t`, `1 ≤ k`.
- No declaration relies on a section `variable`.
- The Mathlib names exist at the pin as described: `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `Filter.atTop`, `Finset.card`, `Module.finrank`, `NumberField.RingOfIntegers` (for any field) and `Real.sqrt`.
- Nothing changed as a result.

## Checks

Dependency check:

```
depcheck: 96 roadmaps, 416 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (its open pull request at 4300cfd; the number is left out here)
sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (`roadmaps resolve`): no cross-roadmap citation and no Lean name found nowhere. The two names the worker listed (`Allocation.payment`, `Allocation.shape_gap`) are declarations of `Suggested.lean`.

## Supplier citations checked

I read each cited section at the source given in the second column and checked that it states what is used.

| supplier | where read | sections cited | states what is used? |
| --- | --- | --- | --- |
| PressureLawsAndTaggedPackets | open pull request head 4300cfd | Conventions (Arch K, n_K, bands, har_σ), §2.9 (Scale, Cube), §2.10 (designs) | yes |
| PressureLawsAndTaggedPacketsPartV | accepted board design | 2.3 (stages, points, hues; slices s_i at rate r), 2.4 (watches, games, Win, Get, live, the rules of 2.4(c) incl. pairs at c + 1 and batches n ≤ e^(a−b)), 4.8(b)–(c) (modes for a number field, tokError, tint, addresses, response tables, admissible noise, Feed with bounds e^(−At²) / e^(100t), validity with tokens t_j ≥ g and budget n_K·L·e^(−g)/2, output clause) | yes; modes and addresses are read for any field as the Conventions say |
| PressureLawsAndTaggedPacketsPartVI | accepted board design | 1.3(d) (s_p(1) = 0), 1.6, 2.7, 3.11(a), 3.12 (Fuel with 10^6 + D ≤ C; 3.12(c) width a + b + Cg for e^(−g) ≤ η), 3.13(b) (width a + C(g + abs u + 1)·abs u) | yes |
| PressureLawsAndTaggedPacketsPartVII | board design at d3e6bb7 (changes requested) | 2.5(b) Pure, 3.8(a) Prefix, 3.10 β(C, W) = 16C + W + 1, 4.11(b) B = 1000·β, 4.11(c) the integral prefix code, 4.11(d) tint | yes |
| PressureLawsAndTaggedPacketsPartVIII | board design at 26313c8 (changes requested) | 1.1(a), (b), (d), (f); 2.3(a); 2.5(a), (c) (size 10^25·ρ, cut words of length 6); 3.6(a) (output word of length 2); 3.7(a) (Spare, Replaces, Funded); 3.8(a)–(c) (at most e^(10^12·ρ) pages, laws of Eval, reference folio in characteristic 0) | yes |
| PressureLawsAndTaggedPacketsPartX (consumer) | board design at c2ecfe8 | its 1.5(f)–(h), 2.8(b), 3.10, 4.11 cite this roadmap's 2.6, 3.9(c), 3.9(e), 4.10(b), 4.11(d) | ids as cited here |

## Adversarial pass

I recomputed every row below in this port with Python (floats, and `decimal` at 150 digits for the window law and the payment). Rows checked by the accepted review and not changed here are not repeated.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4(b) `exists_allocation` | k = 2…3000, 10^4, 10^5, 10^6; 26 shares each, incl. (0.95, 0.05, 0), (1/2, 1/2, 0), (0, 0.05, 0.95) | route allocation: ρ′ ∈ {1, 2, 3} always; all four clauses hold in 78,052 cases, 0 failures | holds | none |
| 2.4(e) `Allocation.center` | every allocation for k ≤ 120, 13 triples incl. the non-shares (0.6, −0.1, 0.5) and (1.2, −0.3, 0.1); a = log k ± (2 + 10^5/k) | max of lhs/rhs = 0.99006 | holds for every triple | none |
| 2.4(e) `Allocation.window` | t = 32; (k, n) = (2, (1,1,0)), (100, (34,33,33)), (5, (1,2,2)), (1000, (20,10,970)); log r − (z + a) = ±1.001·radius, q/r = s_j ± e^(−precision) | max of abs(log q − (z + a + log s_j))/radius(t, n_j) = 0.97097 | holds | none |
| 2.5(a) `exists_centerNet` | t = 32, k = 1 | ln #S = 179.11 ≤ 640 | holds | none |
| 2.6(b)/(g) `Allocation.shape_gap` | every triple n with total k ≤ 400 and max n_j ≤ 0.99k (all the route uses) | least slack 0.29148 at k = 2, n = (0, 1, 1); (34, 33, 33): 91.340 ≤ 94.99 | holds | none |
| 2.6(d) need ≤ bonus(j) | C ∈ {1, 10^5, e^(900000), e^(10^6)}; A = reserve(C), t ∈ {A, 2A, A²}; thin and not; k ∈ {1, 2, 3, 100, 10^6, 10^30}; j ∈ {1, ⌊0.99k⌋} | 288 cases, no failure; large k (log k ∈ {10t, 10t + 1, 20t}), in logs: the margin is positive, of order 10^434295; log k < 10t: At/10^4 − 10^29·C·precision > 0 | holds | N01 (wording only) |
| 2.6(e)/(g) `Allocation.payment` | the same parameters, n = (34, 33, 33), k = 100; α_j = speed·shape(n_j), β = need | both inequalities hold in every case | holds | none |
| 2.6(c) at k = 1 | A = t = 1000 | not thin: 100001 ≤ 500000; thin: −999999999 ≤ −100001000 | holds | none |
| reserve Check | C = 1 | ln 10^40 = 92.103 < 100002, so the reserve 10^40·C alone fails (f) | true | none |
| 2.6(b) constant | — | 1.003·√0.99 = 0.99797 < 1; 1.002·0.99 = 0.99198 < 1 | true | none |
| 4.11(d) cost | n_K = L = 1 | e^(−1) + 1/2 = 0.86788 ≤ 0.9 | holds | none |
| Summary, token lemma | against 3.7(a) | the track clause asks On(T, 0, w.e v) and windows e^(−4t) of the inputs; the Summary now says both | agrees | C04 |
| Summary, lane | against 4.10(b) | the track clause is conditional on Supply(…, T, log r_o − log L); the decode clause concludes likeness on h | agrees | C04, decode wording |

I also opened OAI26lib at 25d68c0 as text (Gate/Perturb.lean, Tokens.lean, Reserve.lean, Shares.lean, Correction.lean, Vocabulary.lean, Sharing.lean):
- None contains `sorry`, `admit` or `axiom`.
- `Lane.perturb` (Perturb.lean line 261) has the statement of 4.11(d) and a closed proof.
- `pay` (Reserve.lean line 117) has the statement of 2.6(e) for an allocation to a share.

## Filed text

| filed section | in the roadmap | how |
| --- | --- | --- |
| Scope, end goal ("Why it matters") | Summary, first two sentences | reworded; the end goal and chain as filed (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness; the gate step stated by Part V and proved by Part X) |
| §1 Realised triforms | 1.1 | reworded (x, y, t → x_0, x_1, x_2; s → β; n → N) |
| §2 Allowances and the correction of one patch | 1.2 | reworded (p → ρ, a → π, cost → c) |
| §3 The correction theorem | 1.3 | reworded |
| §4 Allocations, precisions and centres | 2.4 | reworded; the filed share form is (d); (e) adds the form for every triple beside it |
| §5 Nets of centres and the strong induction | 2.5 | reworded |
| §6 The width potential and the reserve | 2.6 | reworded; (g) adds the form for every triple beside the filed (b) and (e) |
| §7 Slots and soundness | 3.7 | reworded |
| §8 The token lemma | 3.8 | reworded |
| §9 Products of games and finite vocabularies | 3.9 | reworded |
| §10 Supplies, upshots and the pieces of a lane | Layer 4 opening and 4.10 | reworded |
| §11 The lane transaction | 4.11 | reworded; status "(d) T1, proved in the collection's Lean development" carried |
| Citations "Owned elsewhere" | Conventions, Scope and ownership, Exact supplier contracts | Part I §8 → PressureLawsAndTaggedPackets §§2.9–2.10 (the board placed it under those ids); Parts V–VIII §N → their ids k.N; Part X §§5(f)–(h), 8(b), 10(f), 11 → its 1.5(f)–(h), 2.8(b), 3.10(f), 4.11. The design stage corrected two slips (the condition on constants to Part VI 3.11(a), tint to Part V 4.8(c)); they are kept. |

No row reads `corrected:`, since no repair corrected a filed statement, and none reads `NOT CARRIED`.

## Beyond the filed text

- The forms for every real triple, 2.4(e) and 2.6(g), stand beside the filed share forms. They are proved by the same routes, and the library states only the share forms.
- `Suggested.lean`, with the payment theorem and five Layer 2 results stated against the pinned Mathlib.
- The Checks of every section, and the any-field reading of Part V's modes and addresses (Conventions).
- The comparison paragraphs with the manuscript (OAI26RHE 3.6.5, 3.6.8, 3.6.14–3.6.16, Lemmas 3.121, 3.122, 3.138, Definitions 3.120, 3.139, 3.140). They were written at the package stage, and the accepted review read them against the printed pages.
- The hypotheses written out in the contract for PressureLawsAndTaggedPacketsPartVII 4.11(c), taken from its design.

## Doubts about the filed text

- "K has characteristic 0" in 1.3(b), 3.8 and 3.9(d)–(e) is implied by the embedding σ these statements name: a field with a ring map to ℂ has characteristic 0. The design of PressureLawsAndTaggedPacketsPartVIII now also states the reference folio over every field (its 3.8(d)). The hypothesis is kept as filed, and the Conventions say this.
- None of the filed statements was found false. No slip was corrected in this port.


Pull request: #8339 (roadmap/pressure-laws-and-tagged-packets-part-ix at a520178)
