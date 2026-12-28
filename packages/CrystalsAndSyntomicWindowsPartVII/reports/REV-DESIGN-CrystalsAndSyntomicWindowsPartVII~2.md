<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48210#issuecomment-8138888232 -->
Review (claude) of 2ec52f7

Verdict: needs_changes

**Source independence:** 6 passages compared with 2 sources this round (14 in the first round), none shared; largest share OAI26lib, all but one of about 40 locator groups; contents compared with the module list of OAI26lib and the contents of OAI26TCD: independent.

**Research link:** the deep tails discharge the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш; README Summary and OAI26lib Package.lean. Lang's theorem (Lang, 1956) is the classical input, as OAI26TCD §13.2.2 cites it.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of fit for the OpenAI collection, whose Package.lean and ExactResolution.lean carry the headline. The field is arithmetic geometry. No cited author matches the pull request's author. The lowest layer rests on native completions, the projective line and complete filtrations.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.8(a) lets Frobenius act on a graded piece through an isomorphism that the planned section gives only "as groups".

   An implementer of 2.8(a) is stuck at the step "so `G(φ^d)` acts on it as `1 ⊗ φ^d`" (lines 660–664): the route takes `level_j/level_(j+1) ≅ Lie(G) ⊗_O (u^j R/u^(j+1) R)` from clause (iii) of the section this roadmap adds to NeronModelsAndSemistableAbelianVarieties and calls it natural "in maps of `O`-algebras", but clause (iii) (lines 1308–1311, and the `gaps` entry of `design/plan.json`) states the isomorphism "as groups" and nothing about maps of rings. An isomorphism of groups alone does not give the step. For `G = 𝔾_a`, `p = 2`, `d = 1`, the graded piece is `k̄`; compose the evident identification with multiplication by `α ∈ 𝔽_4 ∖ 𝔽_2`. Through that isomorphism, which is one "as groups", Frobenius acts as `z ↦ α·φ(α⁻¹z) = (α/φ(α))·φ(z) = α²·φ(z)`, not as `φ`; at `z = 1` the two sides are `α²` and `1`. For an arbitrary additive bijection nothing at all is known of the transported operator, so the Lang property of `k̄` cannot be applied. Neither NeronModelsAndHeights' addition (A3), which is about `Lie` alone, nor any other cited section supplies the compatibility.

   The compatibility is true and visible in the route of (iii): the isomorphism is `x ↦ (x* − ε)|_(𝔦_e)`. The smallest change is one sentence in clause (iii), in the README and in the `gaps` entry: the isomorphism is the one induced by `x ↦ (x* − ε)|_(𝔦_e)`, and it commutes with the maps induced by a local homomorphism `R → R′` carrying `w` to `w′` (with `G` replaced by its base change, and `Lie` by (A3)). On the instance above this gives `φ` on `k̄`, as 2.8(a) uses. If the planned section is to stay word for word as filed, state the equivariance as a step of 2.8 instead, proved there from the explicit map. This adds to the filed addition (§1, Needs, of board issue 45407) and removes nothing from it.

2. **F02** (P2) The filed citation of CrystalsAndSyntomicWindows §1.2(a) is dropped, and with it the reason the tube probe of 3.4(d) is a probe.

   The filed text (board issue 45407, "Owned elsewhere") takes from Part I "finite projective algebras over test rings (§2(a))", which is CrystalsAndSyntomicWindows §1.2(a) in that roadmap's accepted design (`packages/CrystalsAndSyntomicWindows/design/README.md`, line 455: a finite projective algebra over a weakly complete test ring is one, `p` stays regular under flat maps, "in particular the dual numbers"). The design cites that roadmap only for §§1.1(a), 1.1(c), 1.1(f)–(l) and 2.3(g): in the Dependencies of Layer 3 (lines 1098–1111), in Scope and ownership (lines 1152–1154), in the contract (lines 1239–1245) and in the plan's `suppliers` and the prerequisites of 3.4.d. The citation is a departure from the filed text, and it is not idle: 3.4(d) asserts that `Pair(w)` over a good test ring carries a probe and that the kiss map lands in a Frobenius lift of `F[ε]`, and a probe requires a good test ring (CrystalsAndSyntomicWindowsPartVI §2.2(a)). The route of (d), "computations in `Pair(w)` after `start` and `stop`" (line 814), does not give that. The formal library proves it exactly from the dropped statement: OAI26lib, OverconvergentLifts/Tube.lean, `Pair.good` (OAI26lib extraction of that file, lines 49–50: weak completeness of a projective algebra, regularity by flatness), used for the tube probe at line 137, and OverconvergentLifts/Kiss.lean, `goodDual` (line 93), both of which the README's locator list for (d) names. The supplier's own consumer line for this part (its design, lines 1190–1191) does not list 1.2(a) either, so the edge is at present recorded nowhere.

   Restore the citation: add CrystalsAndSyntomicWindows §1.2(a) to the Dependencies of 3.4, to the list in Scope and ownership, to the contract, and to the plan (`suppliers`, and the prerequisites of 3.4.d); and add to the route of 3.4(d) the clause that `Pair(w)` and `F[ε]` are good test rings by that section, being free of rank two over good test rings.

**Summary.** Changes are needed, and they are small. All ten remarks of the first round are repaired, and the repaired passages hold up under recomputation. Two findings remain, both found by reading the family's supplier designs, which the first round could not open: the route of 2.8(a) uses a Frobenius-equivariance of the graded-piece isomorphism that the planned congruence-filtration section does not state, and the design drops the filed citation of CrystalsAndSyntomicWindows §1.2(a), which is what makes the tube probe of 3.4(d) a probe. There are two small corrections and one format note, none blocking.

Line numbers below are those of `packages/CrystalsAndSyntomicWindowsPartVII/design/README.md` unless a file is named. OAI26lib paths are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD` at commit 25d68c0.

## Earlier findings, one by one

| earlier remark | repaired passage | state |
| --- | --- | --- |
| F01, negative Checks over the zero ring | 1.1(a) Check, lines 167–170: "With `ι_0` in its place and `R` nonzero … (Over the zero ring every element is `0`, and this negative control says nothing.)"; 1.1(f) Check, lines 296–300: "`k` a nonzero ring … Over the zero ring every module here is `0` and every gap, `0` included, holds." | repaired |
| F02, the arithmetic disk may be zero | 2.3 Check, lines 636–641: "when `A` has positive relative dimension, so that the index set `I` of `b` is nonempty … For the zero family both disks are `0` and `0 → 0` is onto" | repaired |
| F03, the correction at `n + 1 = 1` | 3.5(b) Check, lines 875–878: "The precision must drop by one: in `W_1 = k̄`, `3·1 = 0` while `1 ≠ 0` … At `n + 1 = 1` the statement holds, its conclusion lying in `W_0 = 0`." | repaired |
| F04, orders only superadditive | 3.5(b) route, line 868: "lower bounds for orders add under products"; new Check, lines 879–881; "`δ` keeps lower bounds for orders", line 862 | repaired |
| F05, plan prerequisites of 2.2.e and 2.8.a | `design/plan.json`, targets 2.2.e and 2.8.a: `roadmap:NeronModelsAndHeights (A3)`; 1.1.g and 2.2.e also carry `roadmap:AbelianDualityAndLifting Addition 8` | repaired |
| F06, the Lang correction equation | 3.7(d) route, lines 1006–1009: "`f^d(x) − x ∈ A′ ∩ ker g`, so it is `i(z)` for some `z ∈ B′`; choose `w ∈ B′` with `w − α^d(w) = z` and replace `x` by `x + i(w)`" | repaired |
| F07, complete filtrations are Tau Ceti's | 2.2(a), lines 385–399: "This is Tau Ceti's `TauCeti.IsCompleteFiltration` for the shifted filtration `n ↦ F(n + i)` … This is `TauCeti.IsCompleteFiltration.surjOn` … applied to `n ↦ F(n + i)` and `n ↦ B ∩ G(n + i)`"; the acceptance-test paragraph, lines 134–137, no longer lists the graded-onto criterion | repaired |
| C01, consumer wording for 3.9 | lines 1119–1120: "its constant depending on the pair chosen" | repaired |
| C02, a Check that tested nothing | 2.2(a) Check, lines 419–422: multiplication by `3` on `ℤ_3` | repaired |
| N01, filing terminology | Conventions, lines 113–124: "In the family's numbering of this part" | repaired |

The repaired patterns were looked for in the rest of the text: the other negative Checks (1.1(b), 1.1(d), 2.2(b), 2.2(c), 2.2(f), 2.8, 3.4(c), 3.4(d), 3.7(d), and those of the planned section) are over nonzero rings or nonzero objects; no other sentence says that orders add or are kept exactly; and the pattern of F07 has one more occurrence, C01 below.

## C01 — The route of 2.2(d) proves again a completeness statement that the pinned Tau Ceti has.

The route says "the multiples of `wⁿ` form a filtration of `R` complete from `0`" (lines 477–478, with the locator names `multiples`, `complete_multiples`). At the pin this is `TauCeti.isCompleteFiltration_pow_smul_top` (TauCeti/RingTheory/AdicCompletion/CompleteFiltration.lean: for an `I`-adically complete module `M`, `n ↦ Iⁿ • ⊤` is a complete filtration), with `I = (w)` and `M = R`. It is a step of a route and not a target, so nothing is planned twice; citing the declaration there, and in the Tau Ceti contract beside the three already named, tells the implementer not to rebuild it.

## C02 — Tail vectors are defined at the opening of CrystalsAndSyntomicWindowsPartVI §3.7, not in its §3.6.

The contract (lines 1262–1263) and the Dependencies of 3.7 (lines 1107–1108) give §3.6 for "the tail of order `j` and the tail vectors". In that roadmap's accepted design §3.6 defines `tail(n, j) ⊆ L_c/pⁿ` (its line 918) and the tail vectors come in the opening paragraph of §3.7 (its lines 1037–1038), where they are "of depth `j`". A reader who looks in §3.6 finds half of what is promised. Say "§3.6 (the tail of order `j`) and §3.7 (tail vectors, tail sides and the tail hypothesis)".

## N01 — The line of needs of 3.9 lists 1.1, 2.3 and 3.7, while its route reruns 3.4–3.6 and quotes 3.4(c), and its Check uses 2.2(e).

All of these are needs of 3.7 already, so no order changes; listing 3.4, 3.5, 3.6 (and marking 2.2 as used by the Check) would make the line say what the route says.

## Questions for the author

- CrystalsAndSyntomicWindowsPartIV §3.4(e) and TransferToTheTorus §1.1 are cited by the ids the family expects. The Part IV design, read at its submitted head, has packages with the laws (L4), (L5) and (N) at 3.4(e); TransferToTheTorus has only its filed text, whose §1(a) defines families as 1.1(g) describes them. Is §1.1 the id its design will give that section?

## Verified sound

### What was read this round

The six accepted family designs that the first round could not open were read on the board's main branch (CrystalsAndSyntomicWindows, its Parts III and VI, NeronModelsAndHeights, AbelianDualityAndLifting, AbelianDualityAndLiftingPartII), the Part IV design at its submitted head, and the filed text of TransferToTheTorus. Every family citation of the README was resolved against them:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| conventions, 2.3, 3.4, 3.7 | CrystalsAndSyntomicWindows §§1.1(a), (c), (h), (i), (j) | yes | yes | returning elements and `ℓ`; `GW`; `G_c`, `L_f`; `L_c`; order bound and supports |
| 2.3(e), 2.8, 3.5(a) | CrystalsAndSyntomicWindows §1.1(f)(ii) | yes | yes | "for every `d ≥ 1`, `x ↦ x − φ^d(x)` is onto `k`, and `x ↦ x − φ_W^d(x)` is onto `W_n`" |
| 3.7(d) | CrystalsAndSyntomicWindows §1.1(k) | yes | yes | the tail of order `j` in `L_c/pⁿ` |
| Layer 3, 3.6(a) | CrystalsAndSyntomicWindows §1.1(l) | yes | yes | `D = diag(p, 1)`, `E = diag(1, p)`, so the Check of 3.6(a) names the right matrix |
| 1.1(g) | CrystalsAndSyntomicWindows §2.3(g) | yes | yes | tangent bases |
| 3.4(d) | CrystalsAndSyntomicWindows §1.2(a) | section exists | — | not cited by the design: R02 |
| 1.1(d), (e), 2.2(b), conventions | CrystalsAndSyntomicWindowsPartIII §§1.1(a), 2.2(a), 2.2(c), 2.2(e) | yes | yes | probes as affine covers; gluing along two quotients; congruence subgroups; first-order parts |
| Layer 3 | CrystalsAndSyntomicWindowsPartIV §3.4(e) | yes, at the submitted head | yes | (L4) `d(ins x) = Dx − P(σ∘x)`, (L5) `θ(ins x) = ∇(Dx)`, (N); that design is under repair |
| 1.1(h), 3.4, 3.5, 3.7 | CrystalsAndSyntomicWindowsPartVI §§1.1(g), 2.2(a), 2.2(f), 2.3, 2.3(c), 3.6, 3.7(a), 3.7(e) | yes | yes | conditions (base change into `geo`, `φ`-stable, as 1.1(h) proves); probes; local lifts `L_c`; `Q̄`, `bot̄ = x − V·σ(x)`; `Tail` reads "only the geometric half"; tail vectors are in §3.7: C02 |
| conventions, 1.1, 2.2(e), 2.8 | NeronModelsAndHeights §§1.1(a), 1.1(b), 2.2, (A3), (A2) | yes | yes | (A3): `Lie(G)` finite locally free, commuting with every base change, end of Layer 1 of the supplier; (A2) is planned at the end of its Layer 2 after §2.9, as line 1297 says |
| conventions, 1.1(g), 2.2(e) | AbelianDualityAndLifting §§1.1(a), 1.1(g), Addition 8 | yes | yes | Addition 8 is tangent modules of a group scheme over a base |
| 3.4(b), Layer 3 | AbelianDualityAndLiftingPartII §§1.1(a), 1.2(c), 3.5(e) | yes | yes | weak completeness relative to a subring; universality; models |
| 1.1(g) | TransferToTheTorus §1.1 | filed text only | yes, in the filed §1(a) | see the question above |
| 1.1(b), (c) | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes, at its open head | yes | clause (b): `Ô_v` is a complete discrete valuation ring |
| 1.1(g), 2.2 | NeronModelsAndSemistableAbelianVarieties §§1.11, 2.6, Layer 2 | yes, on main | yes | Layer 2 is "special fibres and component groups", its last unit §2.9; the planned section is the provider of its clauses, except the naturality of R01 |

### Sources: the seeded sample

No locator was flagged as unverified. All 447 declaration names in the README's OAI26lib locators were looked up in the cached files they are attributed to (45 files); each is declared there. For the nine sampled sections the following were read at the declaration, beyond the first round's table:

- 1.1: SelmerFiltrations/Cell.lean, `Grid`, `At`, `Gap` (fields `up`, `down`), `Hits` (matching at `u^(j−c)` with natural subtraction), `cell`: as 1.1(f) states them.
- 2.2: SelmerFiltrations/Depth.lean, `Matches.level_add` (`n ≤ l`), `level_double` (`0 < l`, `(n : k) = 0`), `cell_dec` (`c ≤ j`), `Gap.exists_hit` (`c < j`), `Gap.mem_iff`, `Gap.level_le_cell`, `Gap.complete`, `Gap.next`, `Gap.cell_bij` (each `3c < j`; the last `(n : k) ≠ 0`): the hypotheses of 2.2(f).
- 2.3: SelmerFiltrations/Disk.lean, `slack_spec` (`[Finite I]`), `disk_complete`, `signal_surj`, `disk_bij`, `disk_fixed` (`BothGaps`, `3c < j`), `disk_lang` (geometric gap alone, `0 < d`): as 2.3(c)–(e). OAI26TCD: Lang's theorem with the reference [45, Theorem 1] is in the proof of Lemma 13.7 of §13.2.2 (OAI26TCD lines 3229–3335, the sentence at line 3321), on the page whose running head prints 67; [45] is Lang, Amer. J. Math. 78 (1956), 555–563 (line 3857).
- 2.8 and 3.9: written here, as the README says; checked as derivations (rows below; R01 for 2.8(a)).
- 3.4: OverconvergentLifts/Tube.lean, `Pair.good`, `sig'`, the probe structure (R02); Kiss.lean, `goodDual`, `kissσ_eps`, `kissFrob`.
- 3.5, 3.6: the inequalities of 3.5(b) and 3.6(c) recomputed (rows below); names present in Row.lean, Waves.lean, Picture.lean, Error.lean, Launch.lean, Coherence.lean.
- 3.7: OverconvergentLifts/Return.lean read whole: `per_extension` has the torsion hypothesis `N • x = 0` on `ker g` and both "exactly when" hypotheses; `per_lang` chooses `z ∈ B` with `i z = f^d x − x`, then `w ∈ B` with `w − a^d w = z`, as the repaired route does. OverconvergentLifts/Package.lean read whole: `TailPackage.tail` is `∃ C, ∀ n, 0 < n → ∀ j, C*n ≤ j → Syn.Tail c (f.deep c.aBasis j) n j`, the headline of 3.7(e) with its quantifiers.

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.2(a) "complete from `i`" against `TauCeti.IsCompleteFiltration` | the three fields of the structure at the pin; `i = 1`, `d = 3` | `antitone` of `n ↦ F(n+i)` is `F(n+1) ≤ F(n)` for `n ≥ i`; `exists_limit` is `L − x n ∈ F n`; `comp_add_right 3` of `n ↦ F(n+1)` is `n ↦ F(n+4)` | same notion | none |
| 2.2(a) (onto) against `surjOn` | hypotheses `hG`, `hf`, `h` of the theorem with `G′(n) = B ∩ G(n+i)` | `hG`: separated only; `hf`: `f(F(n+i)) ⊂ B ∩ G(n+i)` since `f(X) ⊂ B`; `h`: residual `y − f(x) ∈ B`; conclusion `SurjOn f (F i) (B ∩ G i)` | the filed (onto) | none |
| 2.2(a) Check, times 3 on `ℤ_3` | `x ∈ 3ⁿℤ_3` | `3ⁿ − 3x ≡ 3ⁿ` modulo `3^(n+1)`, valuation `n < n+1`; `1 = 3x` has valuations `0` and `≥ 1` | Check true and tests the hypothesis | none |
| 1.1(e) Checks | `𝔾_a`; `w = 0`; `w` a unit | path `βω`, `wβ = x`, `β ≡ t (w)`: `x − wt ∈ w²R`; `w = 0`: `x = 0`, path `y = t ∈ R[ε]` works for every `t`; unit: only the zero ring kills `w` | true | none |
| 1.1(f) Check | `e = u⁻¹`, `j = 0, 1, 2, 3` | `t = u^(j+1)a`; gap `γ` needs `u^(γ−1)t ∈ O`: `γ ≥ 1`; cells `O, O, u²O, u⁴O` | true for `k ≠ 0` | none |
| 2.2(b) Check | `R = k[s,t]_(s,t)/(st)`, `w = a = s` | `β = t + sc`, `sβ = s²c = 0` at `c = 0`; `0 ∈ U(s²)`; `t ≠ 0` in `R/s = k[t]_(t)` | domain hypothesis needed | none |
| 2.2(f) lattices, cells | gap `γ`, `3γ < j` | `uⁿt ∈ L_j` from `n − γ − j ≥ 0`; membership uses `j − γ ≥ 2γ`; next step uses `j + 1 + γ ≤ 2(j − γ)`, that is `3γ + 1 ≤ j`; cofinality `cell(m) ≤ level(m − γ)`, `level(n + γ) ≤ cell(n)` | routes close | none |
| 2.3 Checks | constant elliptic family; `p = 2`, `z = (α)`, `α ∈ 𝔽_4 ∖ 𝔽_2` | arithmetic Lang map is `0` on a disk with a point of nonzero signal; `φ(α) = α² ≠ α`, so the point is not fixed, hence no base change | true for `I` nonempty | none |
| 2.8(a) | `𝔾_m`; `ℤ/2`; twisted identification (R01) | `(1 + u^j z)/φ^d(1 + u^j z) ≡ 1 + u^j(z − φ^d z)`; `level_0 = ℤ/2`, map `0`; through `z ↦ αz`: `α²·φ(z)` against `φ(z)`, `α²` against `1` at `z = 1` | statement true; route needs naturality | R01 |
| 2.8(b) | `𝔾_a`; closed point of a fixed point | fixed ring of coefficientwise `φ^d` on `k̄[[u]]` is `𝔽_(p^d)[[u]]`; `𝔽_(p^d)[[u]]/u^j → k̄[[u]]/u^j` injective | true | none |
| planned section, (iii) and (iv) | `𝔾_m/ℤ_2`, `j = 1`; `w = 0`; `ℤ/2`; `i ≤ j` | `(1+2a)(1+2b) = 1 + 2(a+b) + 4ab`; `w = 0`: `G_j = 1` and `(w^j)/(w^(j+i)) = 0`; `(w^j)² ⊂ (w^(j+i))` iff `i ≤ j`; `(−1)² = 1` in `1 + 2ℤ_2` | true; general (not affine, not commutative) | R01 for naturality |
| 3.4(c) | ticks `(n, Cn)` | `2ⁿ ≤ Cn` fails for large `n`; `C(n+1) ≤ 2Cn ≤ j`; `Cn ≤ ⌊j/2⌋` iff `2Cn ≤ j` | true | none |
| 3.4(d) Checks | any `w` | `(w^(p−1)ω)² = w^(2p−1)ω = w^p·w^(p−1)ω`; with `σ(ω) = ω`: `wω` against `w^pω`; `δ(ω²) = 2λwω = δ(wω)` | true | none |
| 3.5(b) | `j = 16, 17, 18, 19, 5`; `p = 3` | `2⌊3j/4⌋`: `24, 24, 26, 28, 6` against `j + 1 + ⌊j/4⌋`: `21, 22, 23, 24, 7`; `(3 + u)² = 6u + u²` in `W_2((u))` | holds from `j ≥ 16`, fails at `j = 5` as the bound allows | none |
| 3.6(c) | `h_i ≥ j − b′` | `h_i − Cn ≥ 3j/4` iff `4(Cn + b′) ≤ j`; `2h_i − Cn ≥ j + 1` iff `2b′ + Cn + 1 ≤ j` | true | none |
| 3.7(d) (Extension), (Lang) | shear on `ℤ²`; general | `f^d(1, 0) = (1, d)`; with `F = f^(de)`: `F^N(x′) = x′ + N·c′ = x′`; `f^d(x + i(w)) = x + i(z) + i(α^d w) = x + i(w)` | true; `N` needed | none |
| 3.9 Check | lattice `Λ = M·O^I` | gap `γ` iff `u^γO^I ⊂ Λ` and `u^γΛ ⊂ O^I`; `M·k̄[[u]]^I ∩ 𝔽_p((u))^I = M·𝔽_p[[u]]^I` since `M⁻¹x ∈ 𝔽_p((u))^I ∩ k̄[[u]]^I`; gaps upward closed | same gaps at `ar_v` and `geo_v` | none |
| 3.7(e) headline | `TailPackage.tail`; zero family | quantifier order `∃ C ∀ n > 0 ∀ j ≥ Cn`; all groups `0` | as the source | none |

### Libraries and duplication

Opened at the pins: `TauCeti.IsCompleteFiltration`, `.comp_add_right`, `.surjOn` and `.comap` (TauCeti/LinearAlgebra/Submodule/CompleteFiltration.lean); `TauCeti.isCompleteFiltration_pow_smul_top` (TauCeti/RingTheory/AdicCompletion/CompleteFiltration.lean; C01); `AddSubgroup.toIntSubmodule` (Mathlib/Algebra/Module/Submodule/Lattice.lean), `AddMonoidHom.toIntLinearMap` (Mathlib/Algebra/Module/LinearMap/Defs.lean). Every other Mathlib and Tau Ceti name of the two contracts was found at its file (26 names, among them `Function.IsPeriodicPt.mul_const`, `ZMod.pow_card`, `QuadraticAlgebra`, `AlgebraicGeometry.SpecToEquivOfLocalRing`, `AlgebraicGeometry.Smooth`, `LaurentSeries.ratfuncAdicComplRingEquiv`, `Polynomial.toLaurent`, `TauCeti.AlgebraicGeometry.projectiveLine`, `.polynomialChartι`, `.torusInclusion`, the four `TauCeti.HopfAlgebra` names and `kerReduction`). The cofinality, image and extension lemmas that stay targets of 2.2(a) are not in the library: `comap` goes the other way (preimages under an injection whose range contains `F 0`).

The comparison sections were opened on main: ReductiveGroupsPartII §§RG2.0.3 and RG2.3.7 (Lang for a smooth connected group over `𝔽_q` and for directed inverse limits of smooth geometrically connected affine groups, as line 627 says), HeightsRationalPointsAndObstructions §1.15b (commutative, complete discrete valuation ring), AlgebraicCurves §5.7, NeronModelsAndSemistableAbelianVarieties §§1.11 and 2.6. None states the planned section.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, ExtractionOfGaussianFlagsPartVI, SimultaneousFeasibilityOfPricesPartIV (the one non-empty list; the other two are empty); bases, places and the completions `Ô_v` are owned by DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and cited here; nothing else is shared (the "trays" and "collar spots" of ActivationOfProjectedProductsPartV are homonyms for objects over `ℤ/2^k`, not these).

### Supplier order

The dependency check printed:

```text
candidate: CrystalsAndSyntomicWindowsPartVII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1068 edges, 0 problem(s)
```

The section check printed:

```text
sections: 0 finding(s) against e04de636b03f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The one planned addition is declared in the plan, its supplier is on main, its layer exists there, the README lists it under that supplier as a section the package adds, and it is general; it is no gap at this stage.

### Downstream use

Downstream use: deep tails (3.7(e)), 9 clauses: prime and family → TransferToTheTorus §1.1 (filed text); universal vector extension and model → AbelianDualityAndLiftingPartII §§1.2(c), 3.5(e); package and its tangent basis → CrystalsAndSyntomicWindowsPartIV §3.4(e); `deep_b(j)` → 1.1(h); `Tail` → CrystalsAndSyntomicWindowsPartVI §3.7(a); tail side fields → 3.7(b)–(d), 3.5(b); Lang inputs → 2.3(e), 3.5(a); tube probes are probes → CrystalsAndSyntomicWindows §1.2(a), not cited (R02); one `C` for both ends → 3.4(c).

Downstream use: Lang on congruence levels (2.8(a)), 5 clauses: `G` smooth separated commutative of finite type over `𝔽_q[[u]]` → conventions; levels complete from 1 → planned section, clause (ii); graded pieces → planned section, clause (iii), with (A3); Frobenius on graded pieces → no provider as stated (R01); Lang on `k̄` → CrystalsAndSyntomicWindows §1.1(f)(ii).

Downstream use: deep local disk package for FunctionFieldLeadingTermsPartII, 6 clauses: end completions → 1.1(c); matching and realisation → 1.1(e), 2.2(b), (d); tangent lattice and gaps → 2.2(e), (f); complete disks, signals → 2.3(c); descent → 2.3(a), (d); Lang → 2.3(e).

There is no Lean file at the design stage; elaboration is not available in this lane and nothing was elaborated.

### Filed text

Compared section by section with board issue 45407, statements, hypotheses, statuses and citations: §1(a)–(h) ↔ 1.1(a)–(h); §2(a)–(f) ↔ 2.2(a)–(f); §3(a)–(e) ↔ 2.3(a)–(e); §4(a)–(f) ↔ 3.4(a)–(f); §5(a)–(b) ↔ 3.5(a)–(b); §6(a)–(e) ↔ 3.6(a)–(e); §7(a)–(e) ↔ 3.7(a)–(e). The two route sentences the first round corrected (§5(b), orders; §7(d), the correction equation) are carried as corrected, and §2(a) is carried as the citation of Tau Ceti's declarations for the definition, the tail clause and (onto); none of these is a departure. The end goal of the filed "Why it matters" is the Summary's opening. The one departure is the dropped citation of Part I §2(a).

Filed text: 7 sections compared; departures: R02

### Beyond the filed text

Uniqueness in 1.1(c); 2.8; 3.9 with its Check; the Checks; the dictionary of 2.2(a) to Tau Ceti. Each was checked above; R01 concerns the route of 2.8(a).

### Source independence, research link, scope

Six passages were set beside the sources this round (the definitions of grid, gap, hit and cell against Cell.lean; the two lemmas of 3.7(d) against Return.lean; the headline against Package.lean; 2.2(f) against the statements of Depth.lean; 2.3(c)–(e) against Disk.lean; the remark on Lang against OAI26TCD §13.2.2). The sources are Lean statements with one-line comments and a paragraph of a proof; the README is prose in its own terms and shares no sentence with them. The layers are forced by the needs 1.1 → 2.2 → 2.3 → 3.4 → 3.5 → 3.6 → 3.7, and 2.8 and 3.9 have no counterpart in the library's module list.

Source independence: 6 passages compared with 2 sources this round (14 in the first round), none shared; largest share OAI26lib, all but one of about 40 locator groups; contents compared with the module list of OAI26lib and the contents of OAI26TCD: independent.

Research link: the deep tails discharge the tail hypothesis of the syntomic window comparison in the formal proof (OpenAI, 2026) that the Birch–Swinnerton-Dyer formula over function fields follows from finiteness of one primary part of Ш; README Summary and OAI26lib Package.lean. Lang's theorem (Lang, 1956) is the classical input, as OAI26TCD §13.2.2 cites it.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published and personal mathematics and of fit for the OpenAI collection, whose Package.lean and ExactResolution.lean carry the headline. The field is arithmetic geometry. No cited author matches the pull request's author. The lowest layer rests on native completions, the projective line and complete filtrations.

## Not verifiable

- TransferToTheTorus has no design; its citation was compared with its filed text only.
- The CrystalsAndSyntomicWindowsPartIV design is not accepted; it was read at its submitted head, and its ids may move in its repair.
- Lang's 1956 article was not opened; the attribution is the manuscript's.
- Nothing was built: the formal library was read as text.

Automatic checks set aside as false positives: the eight "found nowhere" citations of family roadmaps; each was resolved by hand against the board designs as tabulated above.

## Source issues

- none

## For the human reviewers

- **Not tested.** Two family suppliers have no accepted design: TransferToTheTorus (filed text only) and CrystalsAndSyntomicWindowsPartIV (design under repair). Neither is in the board's merge order; the citations follow the filed text.
- **Licence.** The source repository's Apache-2.0 LICENSE has an unfilled copyright placeholder (the filed text records this); the manifest classes both sources as `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2ec52f74c2b428308d37fa880e4c4c2d8de6ea28", "job": "REV-DESIGN-CrystalsAndSyntomicWindowsPartVII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
