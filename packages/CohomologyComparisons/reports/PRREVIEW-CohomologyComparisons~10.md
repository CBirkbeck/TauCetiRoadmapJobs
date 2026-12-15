# Review of CohomologyComparisons (pull request #6510 at 39a3c85)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `d31cf75`. It checked §6.4a's agreement target and sign convention, the new §6.16a, §6.8's citation of CrystallineCohomology §CR.3.6 and the new supplier lines, against MotivesAndAlgebraicCycles §§2.4–2.7, EtaleDualityAndPerverseSheaves §§1.3–1.4 and CrystallineCohomology §CR.3.6 at this head and against Betts–Stix, Propositions 3.19–3.20. Accepted with no finding: §6.16a is a correct instance of the normalized comparison of MotivesAndAlgebraicCycles §2.5 (its `τ` is the dual inverse of the trace-normalized `a`, as §§6.5–6.6 and the Conventions require), and §6.4a's signs are those of MotivesAndAlgebraicCycles §2.6. The head is the one the previous review read, so its two small corrections and three format notes stand unrepaired and are repeated here; none blocks, and nothing is left for a human to decide.

## C01 — The sentence listing what §6.4a adds to MotivesAndAlgebraicCycles §2.6 omits the cycle classes and the dlog first class on smooth proper varieties that are not projective

An implementer who takes the list as §6.4a's scope would build these classes only in the projective case, yet §6.6 compares `cl_dR(Z)` on smooth proper geometrically connected `X` and §6.7 the dlog class of a line bundle on smooth proper `X`, while MotivesAndAlgebraicCycles §2.6 states both for smooth projective varieties only. The sentence of §6.4a (line 1203) reads: "The targets of this section are what it adds to them: the trace and the perfect pairing on smooth proper X that need not be projective, pushforward, regular-immersion Gysin maps with purity and the self-intersection formula". The sentence in Scope and ownership (line 1426), "§6.4a extends the de Rham trace, pairing and Gysin maps to smooth proper varieties", has the same omission.

Nothing is unowned: the second paragraph of §6.4a still constructs "cycle classes by resolving the support" and "the de Rham first class by dlog". Adding "the cycle classes and the dlog first class on smooth proper `X`" to both sentences makes the lists complete.

## C02 — The description misstates two of this folder's changes

- It says of §6.16a: "the de Rham comparison of Layer 6 with the compatibilities of §§6.4–6.8 is a normalized comparison". At this head §6.16a needs §§6.4–6.6 only and says "The Chern-class comparisons of §§6.7–6.8 and 6.16 are not ingredients of a normalized comparison and are not used"; and it is stated over the `K` of the Conventions (complete, discretely valued, characteristic zero, perfect residue field), which is wider than "a p-adic field". Right text: "On smooth projective varieties over `K`, the de Rham comparison with the compatibilities of §§6.4–6.6 is a normalized comparison …".
- It says: "No existing unit loses a need other than CohomologyComparisons §6.8, whose citation of all of Layer CR.3 for the construction it no longer contains is replaced by §CR.3.6." The *Needs:* line of §6.8 (line 1271) still cites "CrystallineCohomology `CR.3`"; the item replaced is "CR.3 proper base change". Right text: "… §6.8, whose citation of CR.3 proper base change is replaced by §CR.3.6; its citation of Layer CR.3 stays."

## N01 — The second Check of §6.16a tests nothing about the comparison

The Check at line 1406 restates the hypothesis `ℓ≠char k` of MotivesAndAlgebraicCycles §2.7; every choice of `τ` passes it. One that could fail pins the direction of `τ`: on `P¹`, in §6.5's scalar model `a=2`, the twisted point class has trace 1 on both sides for `τ=a⁻¹` and trace 4 for `τ=a`.

## N02 — The module docstring of `Suggested.lean` does not name §6.16a among the statements that are not statable

Line 26 lists "§§6.4–6.8, 6.16". It could add §6.16a, which needs the two realizations and `NormalizedComparison` of MotivesAndAlgebraicCycles, none of which exists at the pins.

## N03 — Untouched text: README, stray full stops and missing blank lines

Lines 189, 609, 710 and 767 consist of a single "."; several headings (for example at lines 190, 610, 711 and 768) have no blank line before them. For a separate pull request.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 6.4a: `Tr(c₁(O(1)))=1` fixes only the product of signs | `P¹`; `(Tr,c₁)`, `(−Tr,−c₁)` | `1·1=1`, `(−1)(−1)=1`; with `Tr` fixed by coherent duality `c₁` is forced | true | none |
| 6.4a new Check: `c′₁(O(1))` has trace `−1` | `P¹`; MAAC §2.6 last-but-one Check | MAAC: `c₁,dR=−c′₁` has trace 1, so `c′₁` has `−1≠1`; wrong class is excluded | true, separates | none |
| 6.4a list of added targets | smooth proper non-projective `X` | §6.6 uses `cl_dR(Z)`, §6.7 dlog `c₁(L)` there; MAAC §2.6 projective only; list names neither | list incomplete | C01 |
| 6.8: decomposition from CR.3.6 | rank 1; `E=O²` | CR.3.6 rank `r+1`: `r=0` one summand, `h=c₁(E)`; `r=1`: basis `1,ξ`, `ξ²=0`, equal to §6.8's `h²=0` | agrees; `ℙ(E^∨)` covers quotient lines | none |
| 6.16a: `τ` with `τ^{(−1)}=a` | `P¹`, scalar `a=2` | étale generator of trace 1 has de Rham trace `a=2` (§6.5); twisted by `τ=a⁻¹`: `1`; by `τ=a`: `4` | true; wrong direction excluded | N01 |
| 6.16a: trace on `H^{2d}(d)` | `d=0`; `d=1` | `τ^d=a^{−d}`: `d=0` no period; `d=1` gives §6.5's `P¹` square twisted by one | agrees with §6.5 | none |
| 6.16a: cycle classes, `τ^r=a^{−r}` | `r=0`; `r=1` on `P¹` | `r=0`: `1↦1` (algebra map); `r=1`: `(c_dR⊗a⁻¹)cl_ét(pt)=cl_dR(pt)`, traces `1=1` | agrees with §6.6, Conventions | none |
| 6.16a: general `X` from geometrically connected | `X=P¹_L`, `[L:K]=2`, `K′=L` | `X_L` two copies of `P¹`; degree-2 point: `Tr_ét=2`, `Tr_dR=Tr_{L/K}(1)=2` | true; Betts–Stix reduce (7) the same way by (2)–(3) | none |
| 6.16a Check 1 | `L=K(√u)`, `x=α+β√u` | `Tr_{L/K}x=2α`; coordinates `α±β√u` sum to `2α`; `a⁰=1` | true | none |
| 6.16a Check 2 | `K=ℚ_p`; `𝔽_p` | `p≠0=char ℚ_p`; `p=char 𝔽_p` excluded | true; tests no property of `c_dR` | N01 |
| 6.16a: EDPS §1.4 applies | `k=K` | §1.4 needs `k` perfect, `ℓ` invertible: `char K=0`, `p∈K^×` | hypotheses covered | none |
| Sample 6.16a ingredients: Betts–Stix 3.19(1)–(4), 3.20(5)–(7) | bettsstix lines 1367–1449 | 3.19 printed p.27; (5),(6) p.27 for geometrically connected `X`; (7) p.28 for every smooth proper `X` | locators of §§6.4–6.6 right | none |
| Sample 6.8: Betts–Stix 3.20(8) | bettsstix lines 1426–1453 | statement and proof on printed p.28 | locator right | none |
| Description vs §6.8 *Needs:* | line 1271; merge base line 1268 | base: "`CR.3`; … CR.3 proper base change"; head: "`CR.3`; … CR.3.6" | description wrong | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4a | MotivesAndAlgebraicCycles §2.4 | yes (this head) | yes | `cycleClassFromChern`, any field, characteristic-zero coefficients |
| 6.4a | MotivesAndAlgebraicCycles §2.6 | yes (this head) | yes | `Tr_dR` from coherent duality via top edge; `c₁,dR=−c′₁`; cycle map of §2.4 |
| 6.4a | SchemeAndStackFoundations Layer 2 (coherent duality and trace) | yes (main) | yes | `Rf_* ⊣ a_f` with counit `Tr_f`; `ω ≅ ∧^d Ω` for smooth `f`; Serre duality with trace `H^d(X, ω_X) → k`; untouched item |
| 6.4a | AlgebraicModuliForArithmeticGeometry §§9.4–9.7 | yes (main) | yes | principalization, SNC compactification, relative embedded resolution; used for the resolution step; untouched item |
| 6.4a | AdicSpacesPartIII §§R3.6–R3.7 | yes (main) | yes | R3.6 Kiehl proper mapping, R3.7 proper GAGA; untouched item |
| 6.8 | CrystallineCohomology §CR.3.6 | yes (added by this pull request) | yes | rank `r+1`, over `W_n`; `W`, `W[1/p]` for proper smooth `X` |
| 6.8 | CrystallineCohomology `CR.3`, §§CR.3.3, CR.3.5 | yes (this head) | yes | first class, hyperplane class; unchanged items |
| 6.8 | EtaleDualityAndPerverseSheaves §4.4 | yes (this head) | yes | projective bundles, integration and flags; untouched item |
| 6.8 | EtaleDualityAndPerverseSheaves §§1.1–1.3 | yes (this head) | yes | 1.1 cycle classes with supports, 1.2 higher étale Chern classes, 1.3 Chow classes; untouched item |
| 6.8 | SchemeAndStackFoundations §§5.4–5.6 | yes (main) | yes | 5.4 projective bundles and Chern classes, 5.5 refined Gysin, 5.6 intersection products on smooth varieties; untouched item |
| 6.8 | EtaleCohomologyFoundations F.7 | yes (main) | yes | projective bundles, blow-ups and weak Lefschetz; untouched item |
| 6.16a | MotivesAndAlgebraicCycles §2.5 | yes (this head; as on main) | yes | `NormalizedComparison H K E`, dual inverse powers, pushforward and correspondences |
| 6.16a | MotivesAndAlgebraicCycles §2.6 | yes | yes | de Rham realization over any characteristic-zero field, `t_dR` |
| 6.16a | MotivesAndAlgebraicCycles §2.7 | yes (this head) | yes | any `k`, `ℓ≠char k`; cycle map is §2.4's for the Kummer class |
| 6.16a | EtaleDualityAndPerverseSheaves §1.3 | yes | yes | integral class, `ℚ_ℓ` by limit, `k` perfect |
| 6.16a | EtaleDualityAndPerverseSheaves §1.4 | yes (added by this pull request) | yes | smooth projective over perfect `k`, `ℓ` invertible |
| Layer 6 Dependencies | EtaleDualityAndPerverseSheaves §§1.1–1.4; MotivesAndAlgebraicCycles §§2.4–2.7 | yes | yes | names only what §§6.4a, 6.16a cite |

- Change: README only (26 insertions, 8 deletions); no layer, id or heading removed or retitled; `Suggested.lean` unchanged. Nothing changed outside the six folders the pull request owns.
- Previous review: no finding to repair; its C01, C02, N01–N03 are unrepaired (same head) and repeated above.
- Source locators read against the text: Betts–Stix Propositions 3.19, 3.20(5)–(8), Remark 3.21 (bettsstix lines 1358–1457).
- Library declarations opened: Mathlib `BDeRhamPlus`, `BDeRham` (Mathlib/RingTheory/Perfectoid/BDeRham.lean); no `NormalizedComparison` or realization at the pins.
- Cross-roadmap citations resolved: 10 rows above, all at this head.
- Dependency check: `depcheck: 33 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Merge order: CrystallineCohomology 26, MotivesAndAlgebraicCycles 99, EtaleDualityAndPerverseSheaves 116, CohomologyComparisons 192.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: exit 0, no output; the file declares nothing, so no `#check` or one-tactic probe applies.
- Ownership: roadmaps on main and open heads searched for `NormalizedComparison` and the crystalline projective-bundle formula: only MotivesAndAlgebraicCycles §2.5 defines the former, only CrystallineCohomology §CR.3.6 (this pull request) states the latter.

Downstream use: §6.16a, `c_dR` is a `NormalizedComparison H_ét H_dR B_dR`, 8 clauses: `H_ét` → MotivesAndAlgebraicCycles §2.7 with `ℓ=p`; `H_dR` → MotivesAndAlgebraicCycles §2.6; `B_dR` with `ℚ_p,K⊂B_dR` → Conventions, Mathlib `BDeRham`; natural base-change isomorphisms, unit, cup → §6.4; trace → §6.5; cycle classes → §6.6, EtaleDualityAndPerverseSheaves §1.4, §6.4a's agreement, and the scalar-extension step of §6.16a; `τ` → §6.5's `a`; pushforward, correspondences, Chow motives → MotivesAndAlgebraicCycles §2.5.

Overlap check: read AInfCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; nothing shared. MotivesAndAlgebraicCycles §2.5 owns the notion of normalized comparison and §2.6 the de Rham trace and classes on smooth projective varieties; §6.16a owns the p-adic de Rham instance; CrystallineCohomology §CR.3.6 owns the crystalline projective-bundle formula. The other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages (§6.4a's new paragraph and Check, §6.8's changed sentence, §6.16a and its Checks, the MotivesAndAlgebraicCycles contract) compared with 1 source (Betts–Stix §3.4.1), none shared; largest share Bhatt–Morrow–Scholze, 65 of about 180 author mentions; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 3–5 state the comparison theorems of Bhatt–Morrow–Scholze (2018), Česnavičius–Koshikawa (2019) and Colmez–Nizioł; §§6.4–6.16a are the compatibilities of the de Rham comparison proved by Betts–Stix (2022) for p-adic period mappings, packaged as a normalized comparison of Weil cohomologies. Rests on the README's references and bettsstix §3.4.1.

## Not verifiable

- The sign of Deligne's `c′₁(O(1))` under the coherent-duality trace (Hodge II, §§2.2.4–2.2.5) was not read in the source; §6.4a's new paragraph and Check take it from MotivesAndAlgebraicCycles §2.6, with whose stated Check they agree.
- The description's statements about the other five folders: outside this folder's review.

## Source issues

- none

## For the human reviewers

- none
