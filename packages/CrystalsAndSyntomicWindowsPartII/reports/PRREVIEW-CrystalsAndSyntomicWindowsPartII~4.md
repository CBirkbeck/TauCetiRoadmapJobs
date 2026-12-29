# Review of CrystalsAndSyntomicWindowsPartII (pull request #9836 at 4e128d6)
**Verdict:** accepted

**Summary.** Accepted: no blocking findings remain in this incremental re-review. The changed biextension contract has the correct map and agrees with its supplier; both previous small corrections are repaired, and the title and description agree with this head. There are no small corrections and one carried format note, none blocking. The existing licence question remains for human review.

## N01 — Some *Needs:* lines give supplier section ids only through the layer Dependencies

In `TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/README.md`, lines 378–386, 568–574, 668–674, 783–786 and 984–988, the supplier references still use descriptions or refer to the Dependencies paragraph for the ids. As previously suggested, the signed section ids could appear directly on these lines.

## Deferred findings

- D01 — stands

## Previous findings

- C01 — repaired: the contract at lines 1297–1299 now specifies `(1 × g)^*B → (f × 1)^*C` and `(f : X → X′, g : Y′ → Y)`, matching §A4.15(b).
- C02 — repaired: the description now identifies the changed fingerprint of GaussManinAndKatzPCurvature §2.4 and explicitly says the record has no entry for it.
- N01 — not repaired: the section ids remain in the Dependencies paragraphs; the nonblocking suggestion is repeated above.
- N02 — repaired: the description retains the merge order with #9810 and specifies which §A2.12 text survives; this was already settled at `719b22f`, with no further change requested.

The previous report had no R-numbered findings.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Supplier contract, §A4.15(b), lines 1297–1299 | Trivial biextensions; `R = 𝔽₃`, `Y′ = 𝔾_a²`, `Y = 𝔾_a`, `g(u,v) = u+2v`, `φ(z)=2z` | `φ ∘ dg = (2,1)`; `(dg)ᵗφ = (2,1)`; both evaluate to `2` at `(1,0)` | Correct transpose and direction | Earlier C01 repaired |
| Same contract, degenerate maps | Trivial biextensions; `g=id`, `g=0`, and `Y=Y′=0` | Identity: `φ∘id=φ=idᵗφ`; zero: `φ∘0=0=0ᵗφ`; rank zero: unique map `0→0` | Holds in each case | None |
| §3.5(d), step 6, use of the contract | Bend over `(F_c,V)`; one-dimensional tangent coordinates `dV(v)=hv`, `φ(v)=cv` | `φ(dV(v))=chv`; transpose gives coefficient `hc`; `c=2,h=1` gives `2=2`, `h=0` gives `0=0` | Existing use remains valid | None |

The rows for untouched statements stand as in the previous review, of `719b22f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Changed supplier contract; 3.5(a), 3.5(d) step 6 | AbelianSchemesAndArithmeticModuli §A4.15 | This head, lines 2443–2491 | Yes | Splitting extension, pullback along `dg`, transpose on vector parts |
| §A4.15(b), underlying row identification | AbelianSchemesAndArithmeticModuli §A2.12(2) | This head, lines 1215–1220 | Yes | Row of `C` at `fx` is the pullback of the row of `B` along `g` |
| 3.5(d), bend used in step 6 | AbelianDualityAndLifting §3.6(b), (c) | #9810, lines 762–775 | Yes | A bend is precisely the biextension morphism now written in the contract |

- Changed passages: one supplier-contract paragraph; its use in 3.5(a) and 3.5(d) checked. No seeded-sample statement or source locator changed; the affected sampled section is 3.5.
- Source locators newly checked: zero external locators; the change cites the supplier's §A4.15(b), whose row-pullback derivation was read. No new library declaration is asserted by the change.
- Cross-roadmap citations resolved: three rows above; §A2.12 also compared with #9810, which contains both §§A2.11 and A2.12. The description accurately identifies the citation-key, prerequisite and two Check differences.
- Automatic checks at this head: targeted build, dependency, section and supplier-gap checks reported no failure; the sole reported outside-folder objection is set aside below. Fresh dependency output: `depcheck: 169 roadmaps, 1170 edges, 0 problem(s)`; no UPWARD or CYCLE.
- Fresh section output: `sections: 0 finding(s) against 9839cf057eb4`; its note resolves AbelianDualityAndLifting against #9810 at `f7d698f`. Fresh Lean elaboration succeeds with only four `declaration uses sorry` warnings; all eight `#check @name` signatures retain their required binders. No Lean declaration changed.
- PR text: title, opening summary block and prose checked against the head and merge-base diff; new-folder status, four supplier additions, retained targets and four Lean theorems agree. The GaussManinAndKatzPCurvature diff confirms that the thematic break now follows §2.5.
- Outside-folder diff after the stated exclusions: empty; the long inter-head file list consists of incorporated base changes outside the PR's own folders. No fingerprint unit of this folder changes; metadata retains `math.AG` and `core = true`.
- Filed text: one paragraph compared, Addition 2(b) of board issue 45402; departures: none. The contract spells out the same biextension morphism and its two homomorphisms, without changing its data or conclusion.

Overlap check: the previous scope readings of AbelianDualityOnToriPartII, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartV, AbelianDualityOnTori, PCurvature and GaussManinAndKatzPCurvature stand. No object is added by this change. The reread §A4.15 owns the vector-extension functoriality; §3.5 consumes it. The shared §A2.12 has an explicit integration order; §A4.15's other adder remains D01.

Source independence: changed passages only; one contract paragraph compared with its supplier §A4.15(b) and filed Addition 2(b), with no external-source prose added. No new source or reuse is introduced. The previous locator count stands: OAI26lib has the largest share, 59 of about 73 locators. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: the headline targets are the characteristic-`p` inputs of OpenAI's 2026 formal route to finite `Ш` and the Birch and Swinnerton-Dyer formula over global function fields (README Summary; OAI26TCD §13.2); the Cartier sequence parallels Milne (2006), III 5.6 and 5.9, and 2.8 rests on Gabriel, SGA 3 VII_A §§4.3, 6.1, 6.2. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and importance tests for the Cartier class, notes and pulses that OAI26lib carries; 2.8 is their general form, from SGA 3 VII_A (SMF, 2011). The field is algebraic geometry in characteristic `p`, and no cited author or owner matches CBirkbeck.

## Not verifiable

- None within the changed passages and PR-text check.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its folder rejects AbelianSchemesAndArithmeticModuli §A2.12 for skipping §A2.11. That folder is explicitly part of this pull request and separately reviewed; #9810 contains both ids and is explicitly ordered first, with one integrated §A2.12 retained.

## Source issues

- none

## For the human reviewers

- Licence: `HasUnitPBasis` (`TauCetiRoadmap/CrystalsAndSyntomicWindowsPartII/Suggested.lean`, line 62) plays the part of the formal library's structure `PB` (OAI26lib, Apache-2.0; used in `CartierSpec.lean` line 38), and the four theorems state fields of its class `Cartier` in another form.
