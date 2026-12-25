# Repair report: FIX-DESIGN-SimultaneousArithmeticRealizationPartV~2

Review settled: REV-DESIGN-SimultaneousArithmeticRealizationPartV (one review; findings F01, F02; small corrections C01–C08; notes N01–N03). Files changed: packages/SimultaneousArithmeticRealizationPartV/design/README.md and packages/SimultaneousArithmeticRealizationPartV/sources.toml (`cited_for` of OAI26lib gains "Downstream consumers"). packages/SimultaneousArithmeticRealizationPartV/design/plan.json is unchanged: its statements, prerequisites (already signed, `roadmap:X §id`) and consumers stay true after the edits. No section id, layer id, target or Lean name changed.

## F01 (P2) — applied

Verified: by SimultaneousArithmeticRealizationPartII §4.11(b) at its pull-request head, each ear of T_w f off row 0 is beam(ear(f), gas_w(row label)), and by ActivationOfProjectedProductsPartII §4.16(d) beam_J(x, y) = proj_J(x·ȳ), which is 0 when the motor's bit is 0. With three distinct roots the symbols vary independently, so (x, y, bits 0) and (x, y − σ·T₁x, bits 1) have the same pair (x_h, z_h) and different y_h whenever T₁x ≠ 0. The Check's reason was false.

Old → new (1.3, Check "Consistency of (g) and (i)"): "in agreement with (g) and with the fact that (x_h, z_h) determines (x_h, y_h)" → the bound H(pair_h) ≥ 2·e(p) comes from (i) with gain ≥ 0 and arm > 0, matches (g)'s bound at the open frame, and the Check now gives the counterexample: only the pair together with the motor's symbol determines (x_h, y_h), as route (c) uses.

Other places with the same claim: none. The only other text on how the seats relate to the pair is route (c) of 1.3, which was already right, and the 1.1 Check "Distinct roots are needed", which speaks of independence, not determination.

## F02 (P2) — applied

Every bare `Name id` citation of the suppliers that now have an open roadmap pull request is signed, on the *Needs:* lines, in the Dependencies paragraphs and in the one bare example sentence of the Conventions: 277 citations in all. That is the seven roadmaps the review names (SimultaneousArithmeticRealizationPartII, PartIII, PartIV, SimultaneousFeasibilityOfPrices, its PartIII and PartIV, ActivationOfProjectedProductsPartII) and also ActivationOfProjectedProducts, which now has its own open roadmap pull request (#9034 at e040032). The review said it had none. Example: `SimultaneousArithmeticRealizationPartIV 4.13` → `SimultaneousArithmeticRealizationPartIV §4.13`.

One roadmap stays bare: SimultaneousArithmeticRealization, the parent (46 citations). It is neither on main nor in an open pull request: `roadmaps resolve` reports "SimultaneousArithmeticRealization §2.7: no roadmap SimultaneousArithmeticRealization on main or in an open pull request". It takes the sign once it can be read.

Evidence that the signed citations are read and resolved:
- The section check on the final README reads 13 suppliers at their heads (5 before) and reports 0 findings (output below).
- A probe on a scratch copy added `SimultaneousArithmeticRealizationPartIV §9.99` and `ActivationOfProjectedProducts §8.88` to the *Needs:* line of 1.3. The check gave exactly two lines, `UNRESOLVED: …:153: ActivationOfProjectedProducts §8.88: not in the README` and `UNRESOLVED: …:153: SimultaneousArithmeticRealizationPartIV §9.99: not in the README`, and no other finding. So the check reads these suppliers' heads and accepts every real id.

## C07 — applied differently

The ordinals "second and first" are dropped as asked. Instead the sentence names the two statements by content: the submodularity of the entropy of products of independent labels is the counterpart of data processing, and the homomorphism inequality, which has Ruzsa's triangle inequality in entropy form as a special case, is the counterpart of the triangle. The pairing is the one that SimultaneousArithmeticRealizationPartIV §2.5 and SimultaneousArithmeticRealizationPartII §6.18 give at their heads.

The section is still cited by its title ("the section of EntropyAndSourceCoding Layer 1 titled 'Entropy of products of independent labels in groups', which PressureLawsAndTaggedPacketsPartV adds"), not as §1.4. Reason: two open pull requests both add a §1.4 to EntropyAndSourceCoding. At the head of PressureLawsAndTaggedPacketsPartV's pull request (#8425, aa68aba), §1.4 is "Entropy of products of independent labels in groups". At the head of #7099 (EntropyProfilesAndGaussianModels, which also changes EntropyAndSourceCoding), §1.4 is "The equality case of relabelling". Main has §§1.1–1.3 only. Whichever merges second renumbers its unit, so "§1.4" could come to name the other section. The title is stable either way. The citation is a comparison in Scope prose, so it creates no dependency.

## Small corrections and notes applied

- C01: the Conventions paragraph "Formal statements" now names the headlines (5.24(c) with (e), 5.24(d), 1.6(c) with 1.7(c), 4.20) and the carriers they lack. It says that none is statable at the pins, so the Lean file states no theorem and its docstring names each headline. The scalar arithmetic stays in the routes and Checks. The pinned Tau Ceti and Mathlib contain no `structure/def/class` named Expedition, Theater, WalletBank, Palette, Pile, Hinge, Booking or Script.
- C02: 4.17 defines duplex(w) with note_w as the note of w as a seat of fountain(S r), whose station the twin's packet has (SimultaneousArithmeticRealizationPartIV §4.13(b) at #8832: the twin is fountain(S r)'s packet mapped by v ↦ (v, v)). A new sentence says this meaning holds at table marks throughout Layers 4 and 5. That covers the other uses of the same note: the 4.17 Check (note_w, 0), the table-mark route of 4.18 and the 5.23 Check "The zero table".
- C03: Summary, Readiness: "a house gives all four" → "under PrismAPI as well, a house gives all four" (3.14(e), (f)).
- C04: 2.9 Check: fitting is |x| ≤ side·e^(width) (SimultaneousArithmeticRealizationPartIII §2.7(a) at #8995). At width 0, −1 fits side 1 and 3 does not; at width log 4 both fit.
- C05: 1.7 Check "The fountain is flat": the Shannon reason is replaced by 1.7(b), the cap H ≤ vol(a) (SimultaneousArithmeticRealizationPartII §6.18(a)) and ent(deck p)/E(r) = e(p) = vol(a), which gives a defect ≤ 0.
- C06: 1.5: duoDeck(x, θ) = push(prod(deck x, prod(haze b, haze b)), duo_θ), which matches duo_θ's domain (m, (n, n′)) and route 1.5(d) (display by prod(haze b, haze b)).
- C08: Downstream consumers: InterpolationAtRetainedPlaces with Parts II–V, and RestrictionToSynchronizedIntervalsPartVIII, are called planned roadmaps. On the board each has `target.md` and no design.
- N01: Downstream consumers now cite OAI26lib EllipticRank/Ambient/Perform.lean. There `perform` takes `gate : Gate.Audience` beside `Hospitality`, uniform fees and other inputs (OAI26lib extraction of that file, lines 19–23). sources.toml lists "Downstream consumers" in OAI26lib's `cited_for`.
- N02: Scope gains one sentence: "the splitting of decks with small doubling (a test cost divided up to the doubling defect)" is SimultaneousArithmeticRealizationPartIV §2.5(b), and the tensorization of optimal scores is its §3.8(e). Both are checked at #8832 ("Dividing a test cost", and "(e) Tensorization"). 4.19 uses the tensorization through the ledger. The filed "Known mathematics" sentence is thereby carried.
- N03: Conventions, statuses: "nothing is built from the library" → "no statement of this roadmap depends on a declaration of the library or on the library being free of sorry". The "is to state" wording went with C01.

## Question for the author (answered, no edit)

"Words with other meanings" names the voices and the bank arenas of ActivationOfProjectedProductsPartIV. That roadmap is now readable at its pull-request head (#9036, 3b3c639):
- Voices are defined in its §2.5 ("Voices, dials and rehearsals").
- "Bank arena" is an arena of costs (PressureLawsAndTaggedPacketsPartIII §1.2) that has the bank property of its §1.1. It is used in its §§4.17–4.18.

The README's sentence is true as it stands. It was left unchanged, since no finding asks for an edit.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.3 Check (g)/(i), new | symbol points A = (x, y, bits 0), B = (x, y − σ·T₁x, bits 1), T₁x ≠ 0 | T at A: beam(x, 0) = proj(x·0) = 0, so z_A = y; z_B = y − σT₁x + σT₁x = y; y_A − y_B = σT₁x ≠ 0 | pair equal, seats differ: the new claim holds | written |
| 1.3 Check, the bound | gain = 0; gain > 0; arm = 2/v | 0 ≤ gain ≤ arm·(H(pair) − 2e) gives H(pair) − 2e ≥ gain·v/2 ≥ 0 | holds | none |
| 1.5 duoDeck, new association | types of duo_θ and of the deck; 1.5(d) display c = prod(haze, haze) | duo_θ on Label(src×src) × (L × L); prod(deck x, prod(haze, haze)) on the same; the loot clause push(prod(deck q, c), ξ) with ξ = duo_θ is duoDeck(q, θ) | types agree | written |
| 1.7 Check, fountain | fountain on a; vol(a) = 0 (no slots) | ent(deck+deck)/E ≤ vol a; ent(deck)/E = vol a; defect/E ≤ 0 ≤ dust^4 + vol/G^100; at vol a = 0: 0 ≤ dust^4 | holds | written |
| 2.9 Check, valMinAbs | ZMod 4; widths 0 and log 4 | valMinAbs: 0,1,2,3 ↦ 0,1,2,−1 (val ≤ 2 ? val : val − 4); width 0: \|−1\| = 1 ≤ 1, 3 > 1; width log 4: 3 ≤ 4 | holds at width 0, both fit at log 4 | written |
| 4.17 issue at a table mark | the twin's note against fountain(S r)'s note; 𝒯 = 0 | twin: v ↦ (v, v) ∈ Label(Pair r), where O is not defined; fountain(S r): signal id, note = sym ∈ Label(S r); duplex ∈ Label(S r)² = Label(Pair r), the key's shape; 𝒯 = 0 gives (note, 0) | well-typed; rate vol S(r) = e(twin) | written |
| 4.18, 5.23 uses of the table-mark note | graph(note_w) − go(graph(note_z)) on S × S; zero table (note, 0) | both read with the fountain note on S(r) | consistent | covered by the new sentence of 4.17 |
| Summary, Readiness | hypotheses against 3.14(b), (e), (f) and the house's definition | Rolling: WAPI + house; Social, steadiness: also PrismAPI; activation inequality: in the house | "under PrismAPI as well" needed | written |
| Formal statements | grep of pinned TauCeti and Mathlib for structure/def/class/abbrev Expedition, Theater, WalletBank, Palette, Pile, Hinge, Booking, Script | 0 hits | carriers absent; headlines not statable | written |
| Scope, Shannon counterparts | SimultaneousArithmeticRealizationPartIV §2.5 and SimultaneousArithmeticRealizationPartII §6.18 at their heads; ESC §1.4 at #8425 | data processing ↔ second item (submodularity of products); triangle with −H(y) (SimultaneousArithmeticRealizationPartIV §1.1(e)) ↔ Ruzsa form, the special case of the first item | pairing as written | written |
| Scope, SimultaneousArithmeticRealizationPartIV §§3.8(e), 2.5(b) | headings at #8832 | §3.8(e) "Tensorization"; §2.5(b) is ent(a + map(κ, f)) + ent(b + map(x, g)) ≤ ent(prod(a, b) + map(x, (f, g))) + δ(x), δ the doubling defect | ids and content agree with the filed "§§8(e), 5(b)" | written |
| Downstream, perform | OAI26lib Ambient/Perform.lean | binders: [PrismAPI] [Spectrum.WAPI] geo gate : Gate.Audience host : Hospitality fees (Uniform K0) ready mill; conclusion Delivered | as stated | written |

## Checks

Dependency check (final README):

```
candidate: SimultaneousArithmeticRealizationPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
note: supplier ActivationOfProjectedProducts of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier ActivationOfProjectedProductsPartII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousArithmeticRealizationPartIII of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
note: supplier SimultaneousFeasibilityOfPrices of SimultaneousArithmeticRealizationPartV is not in the merge order; it must be inserted before SimultaneousArithmeticRealizationPartV
depcheck: 136 roadmaps, 677 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Before the edits, at the start of this job, the same check gave "137 roadmaps, 681 edges". After the edits the open-pull-request index was refreshed (17:50 → 18:04). Run again then on the README as committed before this repair, the check also gives "136 roadmaps, 677 edges, 0 problem(s)", so the difference comes from the index, not from these edits.

Section check (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at e040032); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 30682b6); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Other checks:
- `roadmaps resolve` on the final README finds one citation nowhere: "40: SimultaneousArithmeticRealization §2.7" (the parent, a board design only). Lean names found nowhere: none.
- `sources check` on sources.toml: 0 problems.
- The worker's scans (process residue, LaTeX, pull-request numbers, private paths, long fences, TeX residue) on the README: all empty.
- No Lean file at the design stage, so nothing was elaborated.

## For the maintainer

- No section id, name or statement that other roadmaps cite changed. 1.5's duoDeck and 4.17's issue at a table mark are stated more precisely, with the same meaning that the routes and the library use.
- The parent SimultaneousArithmeticRealization is cited bare in 46 places and takes the sign once it has a roadmap pull request or reaches main. ActivationOfProjectedProducts, which the review counted as unreadable, is signed now.
- Only an open pull request defines the EntropyAndSourceCoding section cited in Scope (PressureLawsAndTaggedPacketsPartV's pull request adds it). It is cited by title in prose, as a comparison, with no dependency. #7099 adds a different §1.4 to the same roadmap; whichever of the two merges second renumbers its unit.
- Ownership against open pull requests: checked for the new citations with `roadmaps show` at the heads named above and `roadmaps overlaps` (scratch overlaps.md: no open pull request changes this roadmap or drops an id it cites). This repair adds no construction.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Known mathematics (Shannon counterparts; "the tensorization of optimised scores and the splitting of decks with small doubling are Part IV's statements (§§8(e), 5(b))…; §19(c) uses the first through the ledger") | Scope and ownership, last paragraph | reworded: counterparts named by content, the section cited by title; the Part IV sentence, absent before, now carried as SimultaneousArithmeticRealizationPartIV §§3.8(e) and 2.5(b) |
| §5 (duoDeck, "the image under duo_i of x's deck × haze × haze") | 1.5 | reworded: the product written prod(deck x, prod(haze b, haze b)) to match duo_i's domain (m, (n, n′)) |
| §17 (the issue at a table mark; route "the seat x is a seat of fountain(S r)") | 4.17 | reworded: the note at a table mark defined as the note of the seat as a seat of fountain(S r), as the filed route says |
| Why it matters (the raw-station construction in Ambient/Perform.lean takes the realization theorem as a hypothesis) | Downstream consumers | reworded: perform named as taking Audience |

The changed Checks (1.3, 1.7, 2.9), the Summary's Readiness line and the Conventions paragraphs on statuses and formal statements are not filed text.

## Beyond the filed text

- The 1.3 Check now records why the pair alone does not determine the seats (a counterexample with the motor's bits). The 1.7 and 2.9 Checks got new reasons.
- The Downstream consumers cite OAI26lib Ambient/Perform.lean.

## Doubts about the filed text

None.

## Untrusted text

Nothing in the review, the supplier READMEs at their heads or the library extraction asked me to run a command, change files outside this job or contact a service.
