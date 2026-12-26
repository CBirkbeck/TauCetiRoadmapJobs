# Review of RestrictionSpacesOfStationsPartIII (pull request #9112 at cd41dea)
**Verdict:** accepted

**Summary.** Accepted: the empty-purchase Check now restricts its height bound to clients and correctly computes the negative-height counterexample. The Galois qualifications and both earlier small corrections are repaired; no findings, small corrections or format notes remain. The previously recorded supplier-availability and source-licence questions remain for human reviewers.

## Previous findings

- R01 — repaired: the Check of §2.9, README line 396, separates buying zero at every quote from its height bound at clients, and computes height 0 > −1 for a nonclient.
- C01 — repaired: the description explicitly names RestrictionSpacesOfStations, its Part II and HyperfiniteLengthCategories Parts I–III as prerequisites that must precede this roadmap.
- C02 — repaired: README lines 19, 68, 74 and 561, Suggested.lean line 15 and the description distinguish the Galois inertia criterion from the general discriminant identity.

## Verified sound

Incremental re-review of 12 changed lines since ada686a; no section, target or source added. The changed seeded passages are §0.14 and the Check of §2.9.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.9, empty purchase | Slot (1,2), thickness 1; x=0, y=−1; A=0 | Buys=true; OkB=true; htB=0; 0≤−1=false | Correctly excludes the height bound here | R01 repaired |
| §2.9, client height bound | Same slot; x=y=floorWide; A=0 | Buys=true; htB=0; y=floorWide>1; 0≤y=true | Client hypothesis supplies positivity | R01 repaired |
| §0.14(a)(ii), qualified guide | ℚ; ℚ(i) at p=2,5 | Inertia cardinalities 1;2,1 equal ramification indices 1;2,1 | Galois cases agree | Qualification repaired |
| §0.14(a)(iii), qualified guide | ℚ(i) at 2,5; cubic x³−x−1 at 23 | Nondivisibility/trivial inertia: false/false, true/true; cubic false/true, discriminant −23 | Cubic excluded by Galois hypothesis | Qualification repaired |
| §0.14(b), generality retained | ℚ, empty sum; ℚ(i), prime set {2} | 0=log(1); 2 log(2)/2=log(4)/2=0.693147 | Discriminant identity remains general | No theorem changed |

Rows for untouched statements stand as in the previous review of ada686a.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.14 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.2 | main, under ShortGRH | yes: (e) identifies the prime and equivalent valuation | README lines 253–256 |
| 0.14 | PressureLawsAndTaggedPacketsPartIII §3.6 | #8415, head 2c122f3 | yes: (a) gives Unram iff e_p=1 for Galois K | README line 298; Layer 3 also retains its stated subject |
| 0.14 | PressureLawsAndTaggedPackets (Conventions) | #7656 | yes: R_K=log abs(d_K)/n_K | README lines 47–50 |
| 2.9, Check | RestrictionSpacesOfStationsPartII §§1.1, 1.2 | board design; no supplied repository head | design gives floorWide>1, OkB(0), htB(0)=0 | Source independently confirms the zero and client cases |

- Source checks: 3 OAI26lib files at commit 25d68c0 opened: Rebase/Offer.lean (QuoteData, Client, Buys), Rebase/Budget.lean (Buys.ok, Buys.ht), Place/Inertia.lean (Galois binder, card_padInertia, unram_iff_inertia); Mil20 Theorems 3.35, 7.58 and Proposition 8.10 also opened.
- Pinned declaration opened: Mathlib/NumberTheory/RamificationInertia/Galois.lean:354, Ideal.card_inertia_eq_ramificationIdxIn; the change preserves the embedding comparison and both Galois binders.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent dependency output: `depcheck: 142 roadmaps, 709 edges, 0 problem(s)`.
- Independent section output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)`; `sections: 0 finding(s) against d72692a4c207 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Lean: direct elaboration and targeted build passed with exactly two sorry warnings; independent `#check @` on all 3 declarations passed, with no lost binders. No signature or proof body changed.
- Filed text: 1 section compared, §9 of board issue 41562; departures: none. Its client hypothesis remains unchanged; the repaired Check is additional. Layer 0's qualification changes no filed target.
- Repository checks: exact head verified; no outside-folder diff, no existing-unit fingerprint changes; metadata retains math.NT and core=true. The title and revised description agree with the head.

Overlap check: read RestrictionSpacesOfStations (#9131), RestrictionSpacesOfStationsPartIV (#9137), SamplingFromExpandingNetsPartII (#9109), SimultaneousArithmeticRealizationPartIII (#8995), SimultaneousArithmeticRealizationPartII (#8905). Part I owns station parameters and row heights; Part IV owns prism lattices; Part III consumes the former and owns this quote/client Check. The other roadmaps' tolls, reels and grids are distinct constructions. No ownership changed in this repair; the other two closest-roadmap lists are empty.

Source independence: changed passages only — 6 changed passages compared against 2 sources, OAI26lib and Mil20; no copied source prose or reused material found. OAI26lib remains the largest share, 18 of 33 source-key-bearing paragraphs as counted in the previous review. No layer was added, removed or reordered; the earlier arrangement comparison stands.

Research link: the README and OAI26TSF §16.1 and OAI26BSD §3.4.1 connect these conditional evaluation and rebasing statements to the OpenAI (2026) arithmetic programme on Tate–Shafarevich finiteness and BSD. The number-field foundation is classical ramification theory, represented by Milne (2020), Theorems 3.35 and 7.58.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the unrefereed OpenAI collection's published-mathematics, personal-mathematics and importance tests. The field is number theory; source ownership is OpenAI, not CBirkbeck. Place/Inertia, Rectangle/Eval and Rectangle/Gap carry the headlines. The lowest layer uses pinned Mathlib ramification and number fields.

## Not verifiable

- RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories Parts I–III remain board designs in the supplied context; full repository resolution of their citations remains unavailable. RestrictionSpacesOfStations now has open PR #9131.
- The downstream consumers' eventual interfaces remain unverified where no heads were supplied.
- OAI26lib was read as source text, not rebuilt; its transitive proof dependencies were not certified.

## Source issues

- none

## For the human reviewers

- Four family suppliers named in README lines 612–630 remain board designs: RestrictionSpacesOfStationsPartII and HyperfiniteLengthCategories Parts I–III. The earlier repair records why their citations remain in Dependencies; the section check does not certify those interfaces.
- Licence: the filed source description reports Apache-2.0 for openai/math. The present review inspected its statements and proofs but did not independently settle adaptation rights for the Lean signatures.
