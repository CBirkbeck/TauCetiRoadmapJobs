# Review of BirmanHildenTheory (pull request #7183 at 48471db)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is correct. Item 2 of §2.2 now assumes full ramification and essential disjoint curves, its new route (a Riemann–Hurwitz count showing that preimage components of essential curves are essential, then Epstein's annulus lemma and a second count) was recomputed step by step and holds, and the two new negative-control Checks are true. There are no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "if the cover is fully ramified, `α` and `β` are essential in `X° ∖ B` and disjoint, and `α̃` and `β̃` are isotopic, then `α` and `β` are isotopic in `X° ∖ B`"; route and both counterexample Checks added.
- C01 — repaired: the description's sources sentence no longer names Wolpert; it now also reports the gap in Winarski's Lemma 4.5 and that §2.2 item 2 assumes both hypotheses.
- N01 — repaired: the reference gives the published title, "Braid groups and mapping class groups: The Birman–Hilden theory", and names the arXiv version's title.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 item 2, statement | hyperelliptic `S_2 → S²`, peripheral `α`, `β`; simple 3-fold cover, `(12),(23),(23),(12),(12)^{2g}` | first excluded by essentiality; second by full ramification; hypothesis "α, β disjoint" equals "α̃, β̃ disjoint" | holds | none |
| 2.2 route, step 1 (preimage components essential) | disc `Δ` over `Y` of genus `h`, `r` branch points, `n_b ≤ m/2`; with and without a puncture | `1 ≤ m(1 − 2h) − rm/2` gives `h = 0`, `r ≤ 1`; punctured: `0 = −2hm − Σ(m − n_b)` gives `h = r = 0` | holds | none |
| 2.2 route, step 1, `Y` has one boundary circle | `α` nonseparating | cut surface has `χ ≤ 0` minus corrections, `1 ≤ 0` impossible; also `int Δ` has one end, `X ∖ α` two | holds | none |
| 2.2 route, step 2 (annulus downstairs) | `Ã` over `Y`, two boundary circles, genus `h`, no puncture | `χ(Y) = −2h`; `0 = −2hm − Σ(m − n_b)`, each term `≥ m/2 > 0`, so `h = 0`, no branch point | holds | none |
| 2.2 Check, essential curves needed | hyperelliptic `S_2`, discs about two branch points | preimage of each disc: `χ = 2·1 − 1 = 1`, a disc; partitions `{b_1} | 5` and `{b_2} | 5` differ | true | none |
| 2.2 Check, full ramification needed | product of monodromies; genus; discs | `(12)(23)(23)(12) = 1`, `(12)^{2g} = 1`; `χ = 6 − (2g + 4) = 2 − 2g`; `(12)(23)` a 3-cycle, `χ = 3 − 2 = 1` | true | none |
| 2.2 older Check on item 2 | annulus with `r ≥ 1` branch points, degree `d` | `χ = −dr + |p⁻¹(B ∩ A)| < 0` since each fibre has fewer than `d` points; agrees with the new route | true | none |
| 2.3 route (cites item 2) | `α̃`, `β̃` isotopic, disjoint case | curves there are essential (isotopy projection property, §2.1), cover fully ramified, `α`, `β` disjoint since preimages are | item 2 applies as stated | none |

The rows for the untouched statements stand as in the previous review, of `4d93ec2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | GeometricTopology §9.3 | yes | yes | bigon criterion, item 7; unchanged since the previous review |
| 2.2 | TeichmullerGeometry §0.0d | yes | yes | read on main: disjoint homotopic two-sided loops bounding no disc cobound an embedded annulus (Epstein, Lemma 2.4), among the section's homotopy lemmas; used on the compact surface with discs removed, where essential curves bound no disc |
| 2.2 | TeichmullerGeometry §0.0g | yes | yes | read on main: `riemannHurwitz` for compact connected surfaces with boundary, `p⁻¹(∂Y) = ∂X`; covers both uses (disc over `Y`, annulus over `Y`) |

- Previous findings checked: R01, C01, N01, each against the text at this head.
- Changed passages reviewed: §2.2 (opening sentence, item 2, route, `*Needs:*`, two new Checks), the TeichmullerGeometry entry of the supplier contracts, the Margalit–Winarski reference; §2.3, which cites item 2, read against the new statement.
- Seeded sample: of the sampled targets only §2.2 falls in the changed passages; its locators (Winarski, Lemmas 4.4 and 4.5) are unchanged and were verified against the text in the previous review; the source was not opened again.
- Cross-roadmap citations resolved: 3 rows above, against main.
- Automatic checks: all passed at this head; nothing set aside. Dependency check: `depcheck: 50 roadmaps, 174 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged since `4d93ec2`.
- No file outside the folder is changed by the pull request.
- Pull request text against this head: title and description agree with it (adds a roadmap; the description states the changed hypotheses of §2.2 item 2 and that its route is the roadmap's own).

Overlap check: no layer, target or object added since `4d93ec2`; as in the previous review, read SurfaceBundlesAndMappingClassGroupsOfSpheres, TeichmullerGeometry, MappingClassGroupsAndCanonicalRepresentations; the annulus lemma and Riemann–Hurwitz formula the new route uses are TeichmullerGeometry's (§§0.0d, 0.0g) and are cited, not restated.

Source independence: changed passages only — 3 passages (item 2, its route, the two Checks) set against Winarski's Lemma 4.5 as recorded in the previous review; the route is a different argument (Riemann–Hurwitz counts in place of the source's alternation argument) and the Checks are not in the source; largest share MargalitWinarski, about 20 of 52 locators; no layer added, removed or reordered, arrangement not compared again.

Research link: Layers 2–4 are the Birman–Hilden theorem and its braid-group embeddings, used by Bigelow–Budney and Korkmaz for the linearity of `Mod(S_2)` and by Brendle–Margalit–Putman (2015) for the hyperelliptic Torelli group; Layer 5 is Ghaswala–Winarski's correction of Birman–Hilden 1973, Theorem 5 (rests on MargalitWinarski §§5, 6, 11, read).

Scope: mainstream mathematics — headline targets in Winarski, Geom. Dedicata 177 (2015); Margalit–Winarski, Bull. London Math. Soc. 53 (2021); Aramayona–Leininger–Souto, Geom. Topol. 13 (2009); Ghaswala–Winarski, Michigan Math. J. 66 (2017); venues verified from Crossref records and the arXiv texts' bibliographies. No author matches the pull request's.

## Not verifiable

- Birman–Hilden 1971 and 1973, Maclachlan–Harvey 1975, Perron–Vannier 1992, Kerckhoff 1983: not openly available; the README cites them through texts that were read.
- Farb–Margalit, *Primer* (Propositions 2.8 and 7.7, Theorems 8.8 and 9.2): a book with no open copy; cited by locator alone.
- The published versions of Margalit–Winarski and of Winarski: only the arXiv versions the README names were read (in the previous review).

## Source issues

- **Error** in Winarski at Lemma 4.5, printed p. 15: the source says disjoint isotopic preimages force isotopic curves, for any finite cover and any simple closed curves; it should be assumed that the curves are essential and their preimage components essential, as under property NU; affects a stated result.
- **Misprint** in MargalitWinarski at §4, the genus-two presentation, printed p. 6: the source says the commutation relations hold for `|i − j| > 2`; it should be `|i − j| ≥ 2`, the braid relations of `B_6`; affects nothing.

## For the human reviewers

- none
