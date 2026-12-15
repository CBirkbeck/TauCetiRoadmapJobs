# Review of CohomologyComparisons (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `d31cf75`. It checked §6.4a's new agreement target and sign convention, the new §6.16a, §6.8's citation of CrystallineCohomology §CR.3.6 and the new supplier lines against MotivesAndAlgebraicCycles §§2.4–2.7, EtaleDualityAndPerverseSheaves §§1.3–1.4 and CrystallineCohomology §CR.3.6 at this head and Betts–Stix, Proposition 3.20. Accepted with no finding: §6.16a is a correct instance of the normalized comparison of MotivesAndAlgebraicCycles §2.5 (its `τ` is the dual inverse of the trace-normalized `a`, as §6.6 and the Conventions require), and §6.4a's sign convention matches MotivesAndAlgebraicCycles §2.6. There are two small corrections (§6.4a's new list of what it adds omits the non-projective cycle classes and first Chern classes; the description misstates two changes) and three format notes, none blocking, and nothing is left for a human to decide.

## C01 — The new sentence listing what §6.4a adds to MotivesAndAlgebraicCycles §2.6 leaves out the cycle classes and the dlog first class on smooth proper varieties that are not projective

An implementer who reads the list as the scope of §6.4a would not construct these classes beyond the projective case. Yet §6.6 compares `cl_dR(Z)` on smooth proper geometrically connected `X`, and §6.7 compares the dlog class of a line bundle on smooth proper `X`. MotivesAndAlgebraicCycles §2.6 supplies both only on smooth projective varieties. The sentence in §6.4a (line 1203) reads: "The targets of this section are what it adds to them: the trace and the perfect pairing on smooth proper X that need not be projective, pushforward, regular-immersion Gysin maps with purity and the self-intersection formula". The Scope and ownership paragraph (line 1426) has the same omission: "§6.4a extends the de Rham trace, pairing and Gysin maps to smooth proper varieties".

Nothing is left unowned. The second paragraph of §6.4a still constructs "cycle classes by resolving the support" and "the de Rham first class by dlog", and its *Needs:* line names the cycle constructions as targets; only the two new lists are incomplete. A repair would add "the cycle classes and the dlog first class on smooth proper `X`" to both.

## C02 — The description misstates two of this folder's changes

- It says of §6.16a: "the de Rham comparison of Layer 6 with the compatibilities of §§6.4–6.8 is a normalized comparison". At this head, §6.16a needs only §§6.4–6.6, and it says that "The Chern-class comparisons of §§6.7–6.8 and 6.16 are not ingredients of a normalized comparison and are not used". It also states the result over the `K` of the Conventions (complete, discretely valued, characteristic zero, perfect residue field), not over "a p-adic field". The right text would be: "On smooth projective varieties over `K`, the de Rham comparison with the compatibilities of §§6.4–6.6 is a normalized comparison …".
- It says: "No existing unit loses a need other than CohomologyComparisons §6.8, whose citation of all of Layer CR.3 for the construction it no longer contains is replaced by §CR.3.6." The *Needs:* line of §6.8 (line 1271) still cites "CrystallineCohomology `CR.3`". The item that was replaced is "CR.3 proper base change". The right text would be: "… §6.8, whose citation of CR.3 proper base change is replaced by §CR.3.6; its citation of the whole of Layer CR.3 stays."

## N01 — The second Check of §6.16a tests nothing about the comparison

The Check at line 1406 restates the hypothesis `ℓ≠char k` of MotivesAndAlgebraicCycles §2.7, and every choice of `τ` passes it. A Check that could fail would pin the direction of `τ`. On `P¹` with §6.5's scalar model `a=2`, the twisted point class has trace one on both sides when `τ=a⁻¹`, and trace 4 when `τ=a`.

## N02 — The module docstring of `Suggested.lean` does not name §6.16a among the statements that are not statable

Line 26 lists "§§6.4–6.8, 6.16". The docstring could add §6.16a, which needs the realizations and `NormalizedComparison` of MotivesAndAlgebraicCycles; neither exists at the pins.

## N03 — Untouched text: README, stray full stops and missing blank lines

Lines 189, 609, 710 and 767 consist of a single "."; the headings at lines 76, 111, 120, 190, 610, 711, 726 and 768 have no blank line before them. This is for a separate pull request.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 6.4a: the normalization fixes only the product of the two signs | `P¹`; `(Tr,c₁)` and `(−Tr,−c₁)` | `1·1=1` and `(−1)(−1)=1`, so both pairs satisfy `Tr(c₁(O(1)))=1`; with `Tr_dR` fixed by coherent duality, `c₁` is forced | true | none |
| 6.4a new Check, `Tr_dR(c′₁(O(1)))=−1` | `P¹`, MAAC §2.6 | MAAC §2.6: `c₁,dR=−c′₁` has trace 1, so `c′₁(O(1))` has trace `−1`; the wrong choice `c′₁` gives `−1≠1` | true; separates the two classes | none |
| 6.4a list of added targets | smooth proper non-projective `X`, divisor `Z` | §6.6 uses `cl_dR(Z)` and §6.7 `c₁(L)` on such `X`; MAAC §2.6 is projective only; the list omits both | incomplete list | C01 |
| 6.8: decomposition cited from CR.3.6 | `E=O²`; rank one | CR.3.6 has rank `r+1=n`; `E=O²` gives `P=P¹×X`, free on `1,ξ` with `ξ²=0`, which is §6.8's `h²=0`; `r=0` gives one summand | agrees; both conventions via `ℙ(E∨)` | none |
| 6.16a: `τ` with `τ^{-1}=a` | `P¹`, scalar model `a=2` | `c_dR(x)=2[pt]` and `τ(e)=½t_dR`, so the twisted trace is `1=Tr_ét`; with `τ=a` it is `4≠1` | true; the wrong direction is excluded | N01 |
| 6.16a: cycle classes, `τ^r=a^{−r}` | `r=0`; `r=1` on `P¹` | `r=0`: `cl(X)=1↦1` (unit); `r=1`: `(c_dR⊗a^{−1})cl_ét(pt)=cl_dR(pt)`, both of trace 1 | agrees with §6.6 and the Conventions | none |
| 6.16a: deduction for `X` not geometrically connected | `X=P¹_L` over `K`, `[L:K]=2`, `K′=L` | `X_L=P¹_L⊔P¹_L`; for a degree-2 closed point, `Tr_ét=2` (two geometric points) and `Tr_dR=Tr_{L/K}(1)=2` | true; same reduction as Betts–Stix's proof of (7) | none |
| 6.16a Check 1 | `L=K(√u)`, `x=α+β√u` | `Tr_{L/K}x=2α`; coordinates `α±β√u` sum to `2α`; `d=0`, `a⁰=1` | true | none |
| 6.16a Check 2 | `K=ℚ_p`; `𝔽_p` | `ℓ=p≠0=char K`; `ℓ=p=char 𝔽_p` is excluded by MAAC §2.7 | true; tests no property of `c_dR` | N01 |
| 6.16a: "`B_dR` a characteristic-zero field" | Mathlib `BDeRham` at the pin | Mathlib's `BDeRham` is a commutative-ring localization of `BDeRhamPlus`, with no `Field` instance; the classical `B_dR` is a field containing `ℚ` | true as mathematics | none |
| MAAC contract, `Tr_dR(c₁,dR(O(1)))=1` | `P¹` | MAAC §2.6 Check: `−c′₁(O(1))` has trace one and raw integral `2πi` | matches line 1484 | none |
| Headline (Summary): cycle classes match up to a Tate period | Betts–Stix Prop. 3.20(7), p.28 | (7) holds for every smooth proper `X`; the proof reduces to geometrically connected `X` by (2)–(3) | §6.6 is narrower; §6.16a recovers general `X` | none |
| Sample 6.8: Betts–Stix Prop. 3.20(8), p.28 | bettsstix lines 1421–1453 | (8) is on printed p.28; its proof (Grothendieck formalism, zero section) is on p.28 | locator right | none |
| 6.4a: Betts–Stix Prop. 3.20(5)–(7), pp.27–28 | bettsstix lines 1398–1449 | (5) and (6) on p.27, (7) on p.28; resolution characterization in the proof, p.28 | locator right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4a | MotivesAndAlgebraicCycles §2.4 | yes (this head) | yes | `cycleClassFromChern` over any field, char-0 coefficients |
| 6.4a | MotivesAndAlgebraicCycles §2.6 | yes (this head; unchanged from main) | yes | `Tr_dR` via coherent duality and top edge, `c₁,dR=−c′₁`, §2.4 cycle map |
| 6.4a | SchemeAndStackFoundations Layer 2 | yes (main) | yes | §§2.19–2.20: upper shriek, dualizing modules, Serre duality |
| 6.4a | AlgebraicModuliForArithmeticGeometry §§9.4–9.7 | yes (main) | yes | principalization, SNC compactification, embedded resolution |
| 6.4a | AdicSpacesPartIII §§R3.6–R3.7 | yes (main) | yes | Kiehl's proper mapping theorem, proper GAGA |
| 6.4a | DerivedDeRhamCohomology, proper smooth de Rham complexes and products | by subject (main) | yes | §§5.23–5.24; cited without section number, untouched |
| 6.8 | EtaleDualityAndPerverseSheaves §4.4 | yes (this head) | yes | projective bundles, integration, flags |
| 6.8 | SchemeAndStackFoundations §§5.4–5.6 | yes (main) | yes | projective bundles, Chern classes, Gysin, intersections |
| 6.8 | CrystallineCohomology CR.3, §§CR.3.3, CR.3.5 | yes (this head) | yes | first class and hyperplane class; (a) of the proper smooth tests |
| 6.8 | CrystallineCohomology §CR.3.6 | yes (added by this pull request) | yes | rank `r+1`, over `W_n`, `W` and `W[1/p]` for proper smooth `X` |
| 6.8 | DerivedDeRhamCohomology, proper de Rham base change | by subject (main) | yes | §5.24; untouched item |
| 6.8 | EtaleDualityAndPerverseSheaves §§1.1–1.3 | yes (this head; unchanged) | yes | supported and Chow cycle classes |
| 6.8 | EtaleCohomologyFoundations F.7 | yes (main) | yes | projective bundles, blow-ups |
| 6.16a | MotivesAndAlgebraicCycles §2.5 | yes (this head; unchanged) | yes | `NormalizedComparison`, dual inverse powers, consequences |
| 6.16a | MotivesAndAlgebraicCycles §2.6 | yes | yes | de Rham realization, Tate line `t_dR` |
| 6.16a | MotivesAndAlgebraicCycles §2.7 | yes (this head) | yes | `ℓ≠char k` admits `ℓ=p` over `K` |
| 6.16a | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | `ℚ_ℓ` coefficients by limit, `ℓ` invertible |
| 6.16a | EtaleDualityAndPerverseSheaves §1.4 | yes (added by this pull request) | yes | smooth projective over a perfect field, `ℓ` invertible |

- Change: README only, 26 insertions and 8 deletions against `d31cf75`; `Suggested.lean` unchanged. No layer, id or heading is removed or retitled. §6.8 keeps its id and subject, and cites its crystalline decomposition from the new CrystallineCohomology §CR.3.6.
- Previous review of this folder (of another pull request's head): no finding. Its two corrections concerned that pull request's description, and its three format notes were on untouched text; the stray full stops remain (N03).
- Source locators read against the text: 2 (Betts–Stix Propositions 3.19–3.20, pp.27–28, bettsstix lines 1358–1457).
- Library declarations opened: Mathlib `BDeRhamPlus`, `BDeRham` (Mathlib/RingTheory/Perfectoid/BDeRham.lean).
- Cross-roadmap citations resolved: 18 rows above. MotivesAndAlgebraicCycles, EtaleDualityAndPerverseSheaves and CrystallineCohomology were read at this head, the others on main.
- Dependency check: `depcheck: 33 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: CrystallineCohomology 26, EtaleCohomologyFoundations 48, MotivesAndAlgebraicCycles 99, EtaleDualityAndPerverseSheaves 116, CohomologyComparisons 192.
- Automatic checks: all passed. Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; it declares nothing, so there was nothing for `#check`.
- Ownership: open heads and main were searched for the p-adic de Rham comparison as a normalized comparison and for crystalline projective bundles; only §6.16a and §CR.3.6 state them. PadicHodgeTheory §8.2 fixes Tate lines but states no comparison of cycle classes.

Downstream use: §6.16a, `c_dR` is a `NormalizedComparison H_ét H_dR B_dR`, 8 clauses: `H_ét` → MAAC §2.7 with `ℓ=p`; `H_dR` → MAAC §2.6; `B_dR` and the embeddings of `ℚ_p` and `K` → Mathlib `BDeRham`, PadicPeriodRings §3.1; base-change isomorphisms, naturality, unit and cup → §6.4; trace → §6.5; cycle classes → §6.6 with EDPS §1.4 and §6.4a's agreement; `τ` → §6.5's `a`; correspondences and Chow motives → MAAC §2.5.

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV (and PadicHodgeTheory §8.2); nothing shared. MotivesAndAlgebraicCycles §2.5 owns the notion of a normalized comparison, and §6.16a owns its p-adic de Rham instance. CrystallineCohomology §CR.3.6 owns the crystalline projective-bundle formula, and §6.8 cites it. Pull request #5417, which also touches this roadmap, merges cleanly with this one.

Source independence: changed passages only. Compared 5 passages (§6.4a's new paragraph and Check, §6.8's changed sentence, §6.16a with its Checks, the MotivesAndAlgebraicCycles contract) with 1 source (Betts–Stix, §3.4.1, pp.27–28): no shared wording. The largest share of the README's source mentions is Bhatt–Morrow–Scholze's (about 65 of about 175 name occurrences). The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 are the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł. §§6.4–6.16a are the compatibilities of the de Rham comparison that Betts–Stix (2022) prove and use for Galois sections and p-adic period mappings, packaged as a normalized comparison of Weil cohomologies. This rests on the README's references and bettsstix §3.4.1.

## Not verifiable

- The sign of Deligne's `c′₁(O(1))` under the coherent-duality trace (Hodge II, §§2.2.4–2.2.5) was not checked against the source; §6.4a's new paragraph and Check rely on it through MotivesAndAlgebraicCycles §2.6. Within this roadmap it follows from that section's stated normalization. Whether the trace of SchemeAndStackFoundations §2.20 has that sign is MotivesAndAlgebraicCycles' target, and was not read.
- The description's statements about the other five folders were not checked: they are outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
