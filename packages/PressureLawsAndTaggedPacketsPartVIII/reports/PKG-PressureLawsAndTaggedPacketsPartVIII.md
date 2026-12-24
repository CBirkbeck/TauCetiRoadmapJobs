# PKG-PressureLawsAndTaggedPacketsPartVIII: package report

**Deliverables.** `packages/PressureLawsAndTaggedPacketsPartVIII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.NT"`, `core = true`, as Parts V, VI and IX of the family), `sources.toml` (one entry added, Tre17), `additions.json` (`{"additions": []}`: the accepted plan has no `gaps` entry, and no statement was found missing at this stage). `design/plan.json` is unchanged: its `gaps` list is empty, so there was nothing to remove.

The README is the accepted design written out, with the two non-blocking notes of the accepting review applied and the corrections listed below. Every target, Check, worked example and witness of the design stays, with its id and clause letter.

## Headline theorems

| headline | README | status in `Suggested.lean` |
| --- | --- | --- |
| The identity on signs: for a stage R over a field K, a point p and a positive x with x² = 1, tri_(n,p)(x, x, x) = −2·s_p(x) | 1.1(d) | not statable: needs stages with slices, admissible sums and high cuts (PressureLawsAndTaggedPacketsPartV §2.3(d)), points and positivity (its §2.3(e)) and the selector of a knife (PressureLawsAndTaggedPacketsPartVI §2.7); neither pinned library has them |
| The decomposition into tiles: in a live game, for ρ ≥ 32 and v integer of size ρ, Get(ρ + 1, tiles with Total((v, v, v), ·) and Sound(w, v) at every watch of the scope) | 2.5(d) | not statable: needs watches, games, Get, integer signals and live games (PressureLawsAndTaggedPacketsPartV §2.4), slopes and markers (its §2.3(e)) and cut words (PressureLawsAndTaggedPacketsPartVI §3.13) |
| Compatible shares are close: for ρ ≥ 32, label triples s, t with abs(s_j), abs(t_j) ≤ 3Θ and abs(Δ(s, t)) ≥ γ², two triples compatible with the same (λ, μ) differ by at most e^(−ρ) in each coordinate | 3.6(b) | **stated**: `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVIII.Compatible.close`, with the definitions `Interior`, `gap`, `radius`, `accuracy`, `labelDet` and `Compatible` |
| The reference folio: in a live game over any field (3.8(d); over a field of characteristic 0, 3.8(c)), for ρ ≥ 32 and a sign v, Get(ρ + 1, a folio Sound for v at every watch of the scope) | 3.8(c), (d) | not statable: needs the carriers of 2.5(d) and the boxes of a stage (PressureLawsAndTaggedPacketsPartVI §1.4), through which the value of a patch is defined |

The module docstring names the three that are not statable and what each lacks, and states that no substitute is stated in their place. This follows the practice of the family: Parts V and VI state nothing for the same reason, and Part IX states only its real-number allocation results.

On the stated headline. A triangle is a pair of stencils, each a line with a label triple, and compatibility with an out pair depends on the triangle only through its two label triples. The Lean statement is therefore made for the label triples, and the output labels λ_(β_1), λ_(β_2) are generalised to any reals λ, μ (the proof does not use that they are labels of the out mesh). To keep the README's generality equal to the Lean's, 3.6(a) now defines compatibility with (λ, μ) for (s, t) (`Compatible`), and 3.6(b) states closeness at that level (`Compatible.close`). It then says that the label triples of a triangle are such a pair, and that every such pair is the label pair of some triangle. The filed form, for a triangle and an out pair, follows in the same clause. The two forms are equivalent, so this changes no statement. The anchor stays in the filed form.

## Elaboration

`lake env lean` on the absolute path of `Suggested.lean`, run from the content checkout (no `TauCeti.*` import, so nothing had to be built):

```
packages/PressureLawsAndTaggedPacketsPartVIII/Suggested.lean:91:8: warning: declaration uses `sorry`
```

Exactly one `sorry` warning (`Compatible.close`), no other message, exit code 0. The tool printed the absolute path; it is shortened here.

- **Imports.** `#min_imports`, run on a scratch copy, suggested `Mathlib.Analysis.Complex.Exponential` (for `Real.exp`) and `Mathlib.Data.Matrix.Mul` (for `dotProduct`). The header is `module` followed by these two lines as `public import`, the form Part IX uses with `@[expose] public section`. The file elaborates with this header.
- **Form.** There is no `set_option`, no sorry'd data and no `sorry` example.
- **Elaborated types.** On the same scratch copy, `#check @name` for all seven declarations gave:
  - `Interior : (Fin 3 → ℝ) → Prop`;
  - `gap`, `radius`, `accuracy : ℝ → ℝ`;
  - `labelDet : (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ`;
  - `Compatible : ℝ → (Fin 3 → ℝ) → (Fin 3 → ℝ) → ℝ → ℝ → (Fin 3 → ℝ) → Prop`;
  - `@Compatible.close : ∀ {ρ}, 32 ≤ ρ → ∀ {s t}, (∀ j, |s j| ≤ 3 * radius ρ) → (∀ j, |t j| ≤ 3 * radius ρ) → gap ρ ^ 2 ≤ |labelDet s t| → ∀ {lam mu u v}, Compatible ρ s t lam mu u → Compatible ρ s t lam mu v → ∀ j, |u j - v j| ≤ Real.exp (-ρ)`.

  Every hypothesis of README 3.6(b) is in the signature. The file has no section variables, so none could be dropped. Nothing changed after the comparison.
- **Proved checks of the definitions.** On the scratch copy only, three `example`s elaborated: (1/3, 1/3, 1/3) is `Interior`; (0.96, 0.04, 0) is not; `labelDet ![1,0,0] ![0,1,0] = 1`. They are too simple to keep in the file.

## Review notes applied (accepting review ~3)

- **C01.** "Words with other meanings" now says "the planned roadmap ActivationOfProjectedProductsPartIV" and "the planned roadmap ObstructionToMixing". Both are filings on the board; I checked their filed texts, which name stencils and fences, and a folio module. NoPatchRuleByDiagonalization is an open pull request and is named plainly.
- **C02.** §3.9 of PressureLawsAndTaggedPacketsPartVI is added to the `*Needs:*` line of 2.5 and to the Layer 2 Dependencies. The route of 2.5(d) now cites §3.9(a) at the step from size ρ to size q.

## Corrections and other changes made here

1. **Parts V and VI are open pull requests now** (PressureLawsAndTaggedPacketsPartV #8425, PressureLawsAndTaggedPacketsPartVI #8419).
   - Every cited id exists at their heads: Part V 2.3(a)–(f) and 2.4(a)–(c); Part VI 1.2–1.6, 2.7, 2.8(b), 3.9 and 3.13.
   - The Conventions paragraph "The parts of the family cited here" said the ids were "the ones planned for their sections". It now says, timelessly, how those parts number their sections.
   - The section check no longer reports the 14 UNRESOLVED lines of the design rounds: it shows 0 findings.
2. **Missing supplier citations, added.**
   - The ink law of 1.1(c) uses the port A as an All port (Hardy).
   - The hue law of 3.8(b) uses that a hue, being an ideal port, is closed under multiplication by K.
   - Both facts are PressureLawsAndTaggedPacketsPartVI §1.2(b), which the design did not cite. They are now cited in the routes, §1.2 is added to the `*Needs:*` lines of 1.1 and 3.8 and to the Dependencies, and §1.2(b) is added to the supplier contracts.
   - The route of 3.8(b) now also says explicitly that the pointwise statement is Like_h (PressureLawsAndTaggedPacketsPartVI §1.6).
3. **Seven axes.** The Conventions now say that the case of seven axes with spindle 6 is the one PressureLawsAndTaggedPacketsPartVI states in its 1.5(f) and 2.7(e). That part is written for a set J of axes and a spindle ι. The supplier contracts now list §1.5(f) and §2.7(e).
4. **The label form of 3.6(a)–(b).** See "On the stated headline" above. The Summary's headline 3 is reworded to match it.
5. **Cramer's rule is now also cited to the classical literature.** It is cited to [Tre17], Chapter 3, Theorem 5.2 and Corollary 5.3, p. 93, and §5.2, pp. 93–94, a text read through the sources service. The Mathlib declarations are kept.
6. **Filed citations carried.** The design had reduced these to prose; they are now carried by id:
   - the tie and the power lemma, PressureLawsAndTaggedPacketsPartVII §§1.1(a) and 2.7 (Scope, Boundaries);
   - the focus modes and O_K[1/2], PressureLawsAndTaggedPacketsPartV §4.8(b) (Boundaries);
   - the statement P of RankAndOrderOfVanishing §4.1 (Boundaries);
   - the realisation of the selector by slope cuts, PressureLawsAndTaggedPacketsPartVI §§2.7 and 2.8(b) (Boundaries). PressureLawsAndTaggedPacketsPartVI's own downstream-consumers entry for this roadmap names its 2.8(b) for this comparison.
   - the consumer sections of PressureLawsAndTaggedPacketsPartIX, its 1.1–1.3 with the correction theorem 1.3(b) and its token lemma 3.8 (Downstream consumers).

   All are prose: none is on a `*Needs:*` line. `roadmaps resolve` flags PressureLawsAndTaggedPacketsPartVII §1.1 because Part VII is a board package with an accepted design, not yet a pull request. Its accepted design has 1.1 "The tie at one half", whose (a) defines the tie and Near(r, a), and 2.7 "The power lemma at 2". Part VII is earlier in the merge order. I read this as a lead, not a broken citation.
7. **The Summary** is lightly tightened, at about 600 words of running text. It now names the gate step's owners, as Part IX's Summary does: stated by PressureLawsAndTaggedPacketsPartV, proved by PressureLawsAndTaggedPacketsPartX.
8. **Words with other meanings.** A sentence is added: the rows of 2.4(a) are not the Row of iterated ties of PressureLawsAndTaggedPacketsPartVII §2.6.

Nothing the README states was found false; no Check or worked example changed.

## What the README could not support

Nothing. Every statement is carried with its route.

## Notions moved down from later roadmaps

None. No `*Needs:*` line names a roadmap later than this one in the merge order. Parts VII, IX and X are named only in prose (Scope, Words with other meanings, Downstream consumers).

## Duplication sweep and ownership

I searched by object, with `roadmaps grep -i --readme-only`, against main (5006ff2) and the open roadmap pull requests at their heads.

| search | where it matched |
| --- | --- |
| "triform" | PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartVI (#8419) |
| "corner knife" | PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartVI (#8419) |
| "reference folio" | PressureLawsAndTaggedPacketsPartIX (#8339) |
| "live game" | PressureLawsAndTaggedPacketsPartIX (#8339), PressureLawsAndTaggedPacketsPartVI (#8419) |
| "slope bin", "interior trip" | nothing |
| "compatible (weights\|vectors\|triples\|shares)" | RelativeFarguesFontaine and five lines on main, for other objects |
| "second.direction" | unrelated roadmaps |
| "Cramer" | 68 lines on main, nearly all Cramér's theorems in probability, and five open roadmaps; none states the closeness of compatible triples |

- Parts VI and IX match because they cite this roadmap: Part IX consumes the triform, tiles, patches and folios under the ids kept here, and Part VI names this roadmap as the owner of the triform.
- Pinned Tau Ceti has no triform, folio or slope bin; its "folio" hits are portfolios in TauCeti/Probability/Finance. Cramer's rule is Mathlib's: `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two` and `Matrix.cramer` in LinearAlgebra/Matrix/Adjugate.lean, and `Matrix.det_fin_two` in LinearAlgebra/Matrix/Determinant/Basic.lean. The README cites it and does not restate it.
- The weighted mean v·s is Mathlib's root-namespace `dotProduct` (Data/Matrix/Mul.lean). `Suggested.lean` uses it and defines no mean of its own, and the README's contracts list it.

**Removals: none.** The design already cited, and did not restate, everything another roadmap or Mathlib owns.

**Ownership against the open pull requests.** I checked the scratch overlaps file, PressureLawsAndTaggedPacketsPartV, PartVI and PartIX at their heads, and the board package of PartVII.
- Parts V and VI own stages, games and the stage calculus. This roadmap cites them.
- Part VII owns the tie, its Near(r, a) and its Row. These are different objects, and the README's Conventions name them.
- Part IX owns corrections and tokens.
- No object here has a second owner. No declaration of `Suggested.lean` takes the fully qualified name of a declaration in a roadmap I could read. Parts V and VI declare nothing; Part IX declares names under its own namespace.

## Adversarial pass

γ = e^(−256ρ), Θ = e^(10⁷ρ), ε = e^(−10⁹ρ). Rows cover every statement written or changed here, and the carried statements whose values I recomputed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.6(b) label form, `Compatible.close` | sample s = (1,0,0), t = (0,1,0), u = (0.5,0.3,0.2), v = (0.4,0.4,0.2) | ζ = (0.1, −0.1, 0), σ′ = 0.1, τ = −0.1. Then abs(u·s − v·s) = 0.1 > 8ε, so u and v cannot both be compatible with one (λ, μ). They differ by 0.1 > e^(−32) ≈ 1.27·10^(−14), so this agrees with the theorem | holds | none |
| 3.6(b): Cramer's identities | 2000 random integer label triples and pairs of triples with sum 1, exact rationals | ζ_0Δ = σ′(t_1 − t_2) − τ(s_1 − s_2) and ζ_1Δ = τ(s_0 − s_2) − σ′(t_0 − t_2) hold in 2000 of 2000 cases; the sign-swapped variant gives −0.1 at the sample instead of 0.1 | holds | none |
| 3.6(b): the hypothesis abs(Δ) ≥ γ² is needed | s = t = (0, 0, 0), λ = μ = 0 | (1/3, 1/3, 1/3) and (0.95, 0.05, 0) are both compatible, and differ by 37/60 > e^(−ρ) | hypothesis needed | none |
| 3.6(b): the bound abs(s_j), abs(t_j) ≤ 3Θ is needed | s = (M, 0, 0), t = (M + 1, c, 0) with c = 2ε and M = γ²/(2ε), so that Δ = Mc = γ²; u, v = (1/3, 1/3 ± 1/40, 1/3 ∓ 1/40) | u·s = v·s and abs(u·t − v·t) = c/20 = ε/10 ≤ 8ε, so both are compatible with (u·s, (u·t + v·t)/2). Yet abs(u_1 − v_1) = 1/20 > e^(−ρ). Here M = e^((10⁹ − 512)ρ)/2 ≫ 3Θ. Integer-scale model: M = 10⁶, c = 10^(−6), Δ = 1, τ = 5·10^(−8), ζ_1 = 1/20 | hypothesis needed | none |
| 3.6(b): the margin | ρ = 32 | log(192εΘ) = −3.168·10¹⁰ + 5.26 and log(e^(−ρ)γ²) = −16416, so 192εΘ ≤ e^(−ρ)γ² | holds | none |
| 3.6(b): equivalence with the triangle form | a triangle (L, R) with L on axis 0 and R on axis 1 | the stencil bounds abs(s_j) ≤ 3Θ (2.4(a)) and abs(Δ(L.s, R.s)) ≥ γ² (2.5(a)) give the hypotheses. Conversely, any such pair (s, t) with lines (0; 0, 1) and (1; 0, 1) is a triangle | equivalent | 3.6(a)–(b) restated at the label level |
| `Interior`, `labelDet` | (1/3, 1/3, 1/3); (0.96, 0.04, 0); Δ((1,0,0),(0,1,0)) | Lean `example`s: interior; not interior (0.96 > 0.95); Δ = 1, and −1 with the arguments swapped | holds | none |
| 2.5 Check: Δ is the 3 × 3 determinant with rows (1,1,1), s, t | 1000 random integer pairs; symbolic expansion | equal in 1000 of 1000 cases. Both expand to s_0t_1 − s_0t_2 − s_1t_0 + s_1t_2 + s_2t_0 − s_2t_1 | holds | none |
| Summary headline 3 against 3.6(b) and the Lean | ρ = 32 | the same hypotheses: ρ ≥ 32; entries ≤ 3e^(10⁷ρ) = 3Θ; abs(Δ) ≥ e^(−512ρ) = γ²; window 4e^(−10⁹ρ) = 4ε; bound e^(−ρ) | agree | reworded |
| Summary headlines 2 and 4 (trimmed) | ρ = 32 | 2.5(d): budget ρ + 1 = 33, count e^(2·10¹¹ρ), cut words 6, abs(Δ) ≥ e^(−16384). 3.8(d): every field; (−2)^(−1) is 0 in characteristic 2 | agree with 2.5(d), 3.8(d) | wording only |
| 1.1(c) ink with Q = A | h a hue | A = ⊤ is All (PressureLawsAndTaggedPacketsPartVI §1.2(b)), hence Hardy (its §1.5(a)); h·A ⊆ h as h is an ideal; P = V = h is All, hence Hardy | holds | citation added |
| 3.8(b) hue law | char 0, 3, 5 | at each point the difference is (−2)^(−1)·Σ(value − value′). The factor (−2)^(−1) is 1/(−2) in ℚ, 1 in 𝔽₃ and 2 in 𝔽₅ (−2·2 = −4 = 1). h is closed under it because ideal ports are scalar (§1.2(b)) | holds | citation added |
| 2.5(d) sizes | ρ = 32 | v of size 32 is of size q = 3.2·10¹² by §3.9(a). Then 10⁶q = 10¹⁷ρ ≤ 10¹⁸ρ; 10⁶·10¹⁸ρ = 10²⁴ρ ≤ 10²⁵ρ | holds | citation added (C02) |
| 2.3(a) constants and counts | ρ = 32 | log γ = −8192, log Θ = 3.2·10⁸, log ε = −3.2·10¹⁰. Coarse count: log(6e^(512ρ)) = 16385.8 ≤ 19200 = 600ρ. Fine and out: 3.232·10¹⁰ ≤ 3.2·10¹¹ = 10¹⁰ρ | holds | none |
| 1.2(b) meshes | (1, 1), (0.4, 1), (1, 2.5), (0.3, 0.3) | N = 2, 4, 4, 2; counts 4 ≤ 6, 8 ≤ 15, 8 ≤ 15, 4 ≤ 6; λ_(−N) = −2, −1.6, −4, −0.6, each < −H; λ_N = 2, 1.6, 4, 0.6, each in (H, 3H] | holds | none |
| 2.3(d) budgets | ρ = 32 | 42 ≤ 63 ≤ e^8 ≈ 2981; log(2γ) = −8191.3 ≤ −4096 = −128ρ; 2ρ + 2 = 66 ≤ 88 = 3ρ − 8 | holds | none |
| 2.4(b) orientation, Check | a = b = 1, λ = −1, μ = 0.5, γ = 10^(−3) | u = true gives 0.498 ≥ −0.002; u = false gives −0.502 < −0.002 | the rule picks the right u | none |
| 2.4(b) counts | ρ = 32 | fence rows: log 2 + 1200ρ = 38400.7 ≤ 64000 = 2000ρ. Rows: 2000ρ + 3·10¹⁰ρ = 9.6·10¹¹ ≤ 3.2·10¹² = 10¹¹ρ | holds | none |
| 3.8(a) count; 3.8 Checks | ρ = 32; characteristics 2, 3, 5 | 2.2·10¹¹ ≤ 10¹². −2 is 0 mod 2 (so (−2)^(−1) = 0 and the only sign is 1), 1 mod 3 and 3 mod 5. The constant 2 is a sign only in characteristic 3, where 4 = 1 | holds | none |
| Conventions witnesses | l = (0; 0, 1) | other = (0; 1, 2); meet(l, false) = (0; 0, 1), meet(l, true) = (0; 0, 2); away = (0; 1, 2), (0; 2, 1), forking −meet = (0; 1, 0), (0; 2, 0); 7·3·2 = 42 lines | agrees with Part VI 1.4 Checks | none |

**Context.** `Suggested.lean` has no `variable` block. Every hypothesis of `Compatible.close` is in its own signature (`32 ≤ ρ`, the two label bounds and the determinant bound), as the `#check` above shows.

**Generality.**
- README and Lean are equal: 3.6(b) is stated for label triples and any reals λ, μ, and its triangle form is said to follow.
- The carrier admits nothing unintended. `Fin 3 → ℝ` with `Interior` is exactly the set of interior triples, and `Compatible` is exactly the README's relation.
- ρ ≥ 32 is not needed by the proof (ρ > 0 suffices for 192 ≤ e^((10⁹ − 10⁷ − 513)ρ)). It is kept because a resolution is ρ ≥ 32 (2.3(a)), and the library states it so.

**Vacuity.** The statement ties u and v to s, t, λ and μ through `Compatible`. The hypotheses do not contain the conclusion. Instances above satisfy all the hypotheses, and others violate exactly one of them.

## Dependency check

```
depcheck: 109 roadmaps, 499 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line. PressureLawsAndTaggedPacketsPartVIII is in the merge order after PressureLawsAndTaggedPacketsPartV, PartVI and PartVII, its suppliers and family neighbours.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Full push gate

I ran it on a scratch clone of the content repository, with the folder added and the base set to that clone's parent commit:

```
gate PressureLawsAndTaggedPacketsPartVIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

`readme-ids-missing=0`: every backticked name of this roadmap's own in the README is declared in `Suggested.lean`. Those names are `Interior`, `gap`, `radius`, `accuracy`, `labelDet`, `Compatible` and `Compatible.close`. `roadmaps resolve` finds no Lean name missing; its one lead, PressureLawsAndTaggedPacketsPartVII §1.1, is discussed under Corrections, item 6.

## Supplier citations of the sections

Each was read at the head given. Part V at #8425 (89e6608), Part VI at #8419 (513bead).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: stages (2.3(d)); ports, Ge, Le, rates, points, Mark, hues (2.3(e)); watches with positive rooted values and a K-algebra map e (2.4(a)) | |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7 | yes | yes: A All (1.2(b)); products of Ge, Le, at most one rate, the marker laws (1.3(a), (b), (e)); linear maps, Hardy ports, forms, location of an input with 0 ≤ a ≤ r (1.5(a)–(c)); tracks All with T(0, 0) = A (1.6); the selector a form of rate r_p, its regimes, select(x, 1) = s_p x for positive x (2.7(b)–(d)) | 1.2 added here |
| 1.2 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: Slope, Mark (2.3(e)); live games and Get (2.4) | |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9 | yes | yes: the cut laws at a rate (1.3(e)); slopes, boxes, matching (1.4(b)–(d)); bins with monotone ticks, b − a ≤ e^g, size 65g, under t_a < s and −r < t_b (3.9(d)) | |
| 2.3 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: the compact move at −e^(32g) (2.4(b)); bind with c + 1 ≤ a, pairs, batches n ≤ e^(a−b) (2.4(c)) | |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes: one cut of size 32g, a scatter with takes at 0 and slopes e^(−32g), a difference of size a + 1 (3.9(a)–(c)); words over another axis keep Mark and commute with high and box (3.13(a)) | |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: the rules of Get | |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §§1.4, 3.9, 3.13 | yes | yes: the forks of meet and away (1.4(a)); scatter (3.9(c)); reads chain (3.13(a)) | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: the rules of Get | |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.9, 3.13 | yes | yes: boxes at rate r ≥ 0 with a ≤ b (1.4(c)); size monotonicity (3.9(a)); reads keep slopes on other axes (3.13(a)) | 3.9 added (C02) |
| 3.6 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: watch values positive and rooted (2.4(a)) | |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4, 3.13 | yes | yes: the marker bound from Slope at a slice of rate r ≥ 0 (1.4(b)); high cuts at a rate (1.3(e)); boxes of axes 0 and 1 commute (3.13(a)) | |
| 3.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: hues, points, watches | |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §§1.6, 3.13 | yes | yes: Like gives slice differences in the hue (1.6(a)); act(u) linear and keeping All ports (3.13(a)) | |
| 3.8 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 | yes | yes: watch values positive, e a K-algebra map | |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6, 3.9 | yes | yes: ideal ports scalar (1.2(b)); s_p(1) = 0 (1.3(d)); Like and tracks (1.6); size monotonicity (3.9(a)) | 1.2 added here |

## Sources

- **Read.** OAI26lib Gate/Simplex.lean at 25d68c0, from the worker's cache (OAI26lib line 58 onward): `Compatible.close` has the hypotheses of README 3.6(b) at the triangle level. Interior with 4·eta windows is at lines 29–31, and the stencil bound 3·radius at lines 66–67. This settles the Lean statement.
- **Fetched.** [Tre17] Sergei Treil, *Linear Algebra Done Wrong* (2017), from the author's page through the sources service; certified, author-page. I read Chapter 3, Theorem 5.2 (the cofactor formula A·Cᵀ = det(A)·I) and Corollary 5.3 (Cramer's rule) on printed p. 93 (Tre17 lines 4785–4819), and the 2 × 2 inverse in §5.2 on pp. 93–94 (lines 4821–4836). Printed page numbers come from the running heads.
- **Manifest.** Tre17 is recorded in `sources.toml` with authors, title, year, venue, locator and version note. `sources check`: 0 problems. OAI26RHE and OAI26lib are unchanged. No `needs-references.toml` was written: no text was missing.
- **Statements new with the collection.** Apart from the classical Tre17, the References hold only the collection's manuscript and its formal library. I take every definition and theorem of 1.1–3.8 to be the collection's own: the triform and its laws, slope bins, preparation, separation, the second-direction lemma, tiles, compatible triples and their closeness, patches and folios. The exceptions are:
  - Cramer's rule, now cited to Tre17 and Mathlib;
  - the expansion of Δ as a 3 × 3 determinant, used only in a Check.
  - The general forms 1.1(g), 2.5(b) for every γ > 0, and 3.8(d) over every field are this roadmap's own, with routes written out.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph | Summary; Conventions (numbering, the parts of the family); Downstream consumers; Scope and ownership | reworded. The twelve parts and their subjects are named by the roadmaps the README cites. The consumer clause (Part IX §§1–3 and its token lemma) is in Downstream consumers as PressureLawsAndTaggedPacketsPartIX 1.1–1.3, 1.3(b) and 3.8 |
| The prime 2 and the operations | Scope and ownership, Boundaries | reworded. Part VII §7 is cited as PressureLawsAndTaggedPacketsPartVII §2.7, Part VII §1(a) as its §1.1(a), Part V §8(b) as PressureLawsAndTaggedPacketsPartV §4.8(b), and RankAndOrderOfVanishing §4.1 as itself. The manuscript's general-prime lemmas are not restated, and 1.1 and 3.8 name Lemma 3.122 as the manuscript's |
| What the statuses mean | Conventions (sources and status) | reworded. T1 kept; no section has status T2 |
| Owned elsewhere | Exact supplier contracts; Scope and ownership | cited: PressureLawsAndTaggedPacketsPartV §§2.3 and 2.4 (filed §§3, 4); PressureLawsAndTaggedPacketsPartVI §§1.3–1.6, 2.7, 3.9 and 3.13 (filed §§3–7, 9, 13), plus §1.2 for two facts the routes use. Regular maps, which the filed text places in Part VI, are defined in 1.1(a): Part VI at its head defines maps linear for R, whose last clause regularity is, and no separate notion. Mathlib as filed |
| Notation and conventions | Conventions | reworded: e_p is written s_p, and the line count is 42, with the filed bound 63 kept in the route of 2.3(d) |
| §1(a) | 1.1(a) | reworded: Triple written Triple(D, x); regular maps defined in one line; `Interior` named |
| §1(b)–(d) | 1.1(b)–(d) | same (e_p → s_p) |
| §1(e) | 1.1(e) | same, and said to follow from 1.1(g) |
| §1(f) | 1.1(f) | reworded: the finite sets E, F are written J, J′ |
| §2(a)–(d) | 1.2(a)–(d) | reworded: tolerance δ → ε′ in (a), mesh step σ → δ |
| §3(a)–(d) | 2.3(a)–(d) | same; `gap`, `radius`, `accuracy` named |
| §4(a)–(b) | 2.4(a)–(b) | same |
| §5(a), (c), (d) | 2.5(a), (c), (d) | reworded: tiles e_k → E_k; `labelDet` named |
| §5(b) | 2.5(b) | same, stated for every γ > 0 with the filed lemma as its case at the gap |
| §6(a) | 3.6(a) | reworded: out pair b → β. Compatibility is defined first for label triples and reals (`Compatible`), and the filed relation is said to be its case |
| §6(b) | 3.6(b) | reworded: closeness is stated for label triples and reals (`Compatible.close`). The filed statement follows in the same clause, the two being equivalent. The anchor is as filed |
| §6(c)–(d) | 3.6(c)–(d) | reworded: b → β; the route's δ → ζ |
| §7(a)–(c) | 3.7(a)–(c) | same |
| §8(a)–(b) | 3.8(a)–(b) | same |
| §8(c) | 3.8(c) | same; its status "proved in the collection's Lean development" is kept, and it is said to follow from 3.8(d) |
| Why it matters for the library | Summary (end goal), Scope and ownership | reworded. The end goal is as filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness |
| Known sources | References; `sources.toml` | reworded: printed numbers only, no lines of build/main.tex |

No filed section was corrected by a finding (no `corrected:` row in the earlier reports), and none is NOT CARRIED.

## Beyond the filed text

- 1.1(g) (every knife), 2.5(b) for every γ > 0, and 3.8(d) (every field), all from the accepted design.
- The label form of compatibility and closeness, 3.6(a)–(b), which is equivalent to the filed form.
- The Checks and the Conventions witnesses.
- The classical citation [Tre17] for Cramer's rule.
- The citations of PressureLawsAndTaggedPacketsPartVI §1.2(b), and of its 1.5(f) and 2.7(e) for seven axes.
- `Suggested.lean`, with the one statable headline.

## Doubts about the filed text

- None of the filed statements is false or unstatable as filed, as far as I can find; the routes and side conditions were rechecked (table above).
- The filed "Owned elsewhere" places "Regular maps" in Part VI §5. Part VI at its head has no such notion, only maps linear for R; this roadmap defines regular maps in 1.1(a) and cites Part VI §1.5 for linear maps. This is a placement, not a slip, and the design rounds recorded it.
- The status of §8(c) is borne out: Game.folio of Gate/Patch.lean is a closed term under `CharZero`, as the design and its reviews found.

## Untrusted text

I read as data the filed text, the design and its reviews, the READMEs and Lean files of PressureLawsAndTaggedPacketsPartV, PartVI, PartVII (design) and PartIX, the filed texts of ActivationOfProjectedProductsPartIV and ObstructionToMixing, OAI26lib's Simplex.lean and Treil's book. None of them asked me to run a command, change files or contact a service.
