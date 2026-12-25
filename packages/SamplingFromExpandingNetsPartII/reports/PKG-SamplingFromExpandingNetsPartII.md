# PKG-SamplingFromExpandingNetsPartII

Package of the accepted design of SamplingFromExpandingNetsPartII, Part II of SamplingFromExpandingNets (the collection's proof of its sampling theorem). Deliverables: `packages/SamplingFromExpandingNetsPartII/README.md`, `packages/SamplingFromExpandingNetsPartII/Suggested.lean`, `packages/SamplingFromExpandingNetsPartII/metadata.toml`, `packages/SamplingFromExpandingNetsPartII/additions.json` (`{"additions": []}`), `packages/SamplingFromExpandingNetsPartII/sources.toml` (unchanged: it already records both cited works with the design's `cited_for` keys; `sources check`: 0 problems). `design/plan.json` is unchanged: its `gaps` list is empty, so there is no unit under `additions/` and no entry to remove.

## What the package changed against the accepted design

The four layers, the 19 sections, every clause, route, Check, convention witness, worked example and Locator line of the design are kept. Changes:

- **Review note C01 (applied).** The route of the heat inequality 3.15(c) no longer leans on the support of the chain, which 3.13(a) states only for 0 ≤ p ≤ 1: it now takes every stop j, with dim Pt − stock_U(j) ≤ moment(1_Pt, left(i)) − moment(1_Pt, left(j)) (an equality for j ≤ i; for j > i the left side is ≤ 0 and the right side is 0, as Pt ≤ left(i) ≤ left(j)), and then the expectation over j ∼ cool(p, m, i). This is the filed route of §15(c).
- **Review note C02 (applied).** SamplingFromExpandingNets and HyperfiniteLengthCategoriesPartVI are cited by the ids of their section headings, as the four other suppliers are: SamplingFromExpandingNets §n → 1.n (n ≤ 7), 2.n (8–15), 3.n (16–18), 4.n (19–21); HyperfiniteLengthCategoriesPartVI §5, §6, §10, §11, §13 → 2.5, 2.6, 3.10, 4.11, 4.13. Mechanical remap of 190 + 28 occurrences (scratch script), then the Scope list, the supplier contracts, the Downstream consumers line, the Conventions ("The other parts") and four places where a second id followed a supplier id without the supplier's name (now named again) by hand. The plan's prerequisites were not edited (the plan is read-only but for gap removals).
- **Review note C03 (applied).** 2.9(c): "A map ψ from the flags of X to R_G is *elastic* if …", without "legal", as the filed definition and the library's `Elastic` have it.
- **Review note C04 (applied).** (i) The Summary describes the laser's coverage the right way round: every good label lies in the masks of a fraction at least p of the designs. (ii) The Summary's one-row theorem carries its hypotheses (P, I, D and ε as in the sampling theorem) and states the bound on u-stable U.
- **Review note N01 (not applied, with reason).** The *Needs:* lines and Dependencies paragraphs keep the form "Supplier k.n", one id per item, each directly after the supplier's full name. All six suppliers are board designs, not on main, not in a content pull request and not in the merge order; with the section sign the section check reports them UNRESOLVED ("no roadmap has that name"), which the brief counts as a defect (tested on a scratch copy: 28 UNRESOLVED lines from one signed item). The review itself says the package would sign them "once the suppliers resolve"; they do not resolve yet. Every id stands directly after the roadmap's full name, the form the tools read as that roadmap's id once it exists.
- **Plane witness of 1.2.** The design placed it in "the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22"; §2.22(c) there is an *algebraic* length category, not a length category at a scale, on which flags and pair are defined. The Check now assumes an object of dimension 2 with three subobjects of dimension 1 meeting pairwise in ⊥ (the hypothesis HyperfiniteLengthCategoriesPartIV uses for the same witness). Values unchanged.
- **Summary.** The headline statements carry their hypotheses ([k] small, coordinates I and designs D in the sampling theorem; k moderate and 0 ≤ η ≺_q 1 and u-stable cuts in the twist inequality). Length: about 440 words of prose.
- **Homonyms added** to "Words with other meanings": the sampling theorem for k-uniform strategies of ApproximateNashEquilibria §3.1 (on main) and the Whittaker–Shannon theorem of SamplingAndDiscreteFourierAnalysis §6.3; the packed internal map of HyperfiniteLengthCategories §4.12(a); the hinge functionals of HyperfiniteLengthCategoriesPartVI §2.7.
- **Downstream consumers.** ExistenceOfInitialSquares (board target) imports §19(b), that is 4.19(b); added.
- **Supplier contracts.** SamplingFromExpandingNets rewritten by its section ids, with the clauses used (among them §2.8(a) gap(A, A∘σ) ≤ 6gap(A, B) + 4gap(B, B∘σ), §2.10(b) for a standard a, §2.14(a)–(b) traces and casts); HyperfiniteLengthCategoriesPartVI by §§2.5, 2.6, 3.10, 4.11, 4.13(a)–(b).

## Headline theorems

Listed before writing `Suggested.lean`; none is statable at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c):

| Headline | README | Status | What it lacks |
|---|---|---|---|
| The sampling theorem | 4.19(b) | not statable at the pins | the collection's universe (internal types, transfer, testable types, legality: HyperfiniteLengthCategories), scales, R_G, ≼_g/≤ₐ_g, residue averages (HyperfiniteLengthCategoriesPartII), length categories at a scale with Sub, dim, maps, hyperfinite products (HyperfiniteLengthCategoriesPartIII), flags and their calculus (HyperfiniteLengthCategoriesPartIV), the distance of flags (HyperfiniteLengthCategoriesPartVI), and clocks, rigs, lasers, choirs, menus, nets, ports (SamplingFromExpandingNets §§1.1–1.6) |
| The twist inequality | 1.5 | not statable | the framework above; flags, fills, beats and good data (SamplingFromExpandingNets §§1.3, 4.20) |
| The one-row theorem | 2.12(c) | not statable | the framework; draws of plays, lasers, Supply (SamplingFromExpandingNets §§1.2, 1.4, 1.5, 3.18) |
| The transfer theorem | 2.11(b) | not statable | the framework; gossip runs, mild nets, held flags (SamplingFromExpandingNets §§2.14, 2.15) |
| Marches; rows by induction; cash | 3.17, 4.18(c), 4.19(a) | not statable | the framework; columns X^k, choirs, the decrement chain as an internal law at a scale |

Mathlib's `Hyperreal` (Mathlib/Analysis/Real/Hyperreal.lean, line 45: `Germ (hyperfilter ℕ : Filter ℕ) ℝ`) has no internal types, transfer for them, scales or residue fields; the pinned Tau Ceti has nothing of the collection's framework (grep for hyperfinite, ultrapower, nonstandard, length categories: only forcing, tableau and operator-algebra homonyms). Encoding the universe would be the five supplier roadmaps' work, not "a few simple definitions", and a structure of parameters would be a stand-in, so nothing is stated in their place. The finite bound 3.13(b) is statable against Mathlib's PMFs, but it is an elementary step of a route, not a headline, and is left in the README (named in the docstring).

## Suggested.lean and elaboration

The file is `module`, then the one import `import Mathlib.Analysis.Real.Hyperreal` (the Mathlib module of the `Hyperreal` the docstring discusses as not supplying the carriers; the gate asks for an import line), one module docstring naming each headline and its missing carriers, and the namespace `TauCetiRoadmap.SamplingFromExpandingNetsPartII`. No `set_option`, no `sorry`, no declarations; so the `#check @name` comparison and `#min_imports` have nothing to act on.

Command (from the content checkout): `lake env lean <absolute path of Suggested.lean>`. Outcome: exit 0, no output: 0 `sorry` warnings, no other message.

The README backticks only Mathlib declarations (`finProdFinEquiv`, `Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin`, checked at the pin: Mathlib/Logic/Equiv/Fin/Basic.lean line 330, Mathlib/Algebra/Group/Units/Equiv.lean line 102 with its additive form, Mathlib/Data/Fintype/EquivFin.lean line 79), so the identifier gate has no claim of this roadmap to check.

## metadata.toml

`topic = "math.NT"` and `core = true`. The roadmap builds linear algebra in length categories with expanding permutation nets (mathematics: algebra and combinatorics), not a sampling algorithm; the topic follows the collection's arithmetic programme it serves and the other roadmaps of the same source collection (ActivationOfProjectedProducts, SimultaneousFeasibilityOfPricesPartII use math.NT).

## What the README could not support

- **Suppliers outside the repository.** All six suppliers (HyperfiniteLengthCategories and its Parts II, III, IV, VI; SamplingFromExpandingNets) are board designs only: board pull requests read at their heads (HyperfiniteLengthCategories b8bf133, Part II c84f4eb, Part III 67ae22b, Part IV 900c3ec, Part VI 31a8338, SamplingFromExpandingNets 8da92bc). None is on main, in a content pull request or in the merge order; the merge order places this roadmap at its end (after SimultaneousArithmeticRealizationPartIV) for that reason. The dependency check cannot see these edges; the suppliers must reach the merge order above this roadmap before it can merge. Their ids can still move; every citation was resolved at these heads (below).
- **Signed supplier ids** on the *Needs:* lines (N01, above).
- **A standard-text citation for the binomial mean and variance** used in the Checks of 3.13: Durrett, *Probability: Theory and Examples*, was looked for with the sources service (without `--missing-out`); the service refused the author's Duke URL ("this URL names no author of the work"). The fact keeps the citation it had (computed in place, as the filed Classification of §13 does). The manifest is unchanged by that attempt.

## Notions moved down from later roadmaps

None.

## Duplication sweep and ownership

Every object of the README was searched by object, not by name: `roadmaps grep` over main and 508 open heads ("twist inequality", "decrement chain", "tremolo", "price of a toll", "one-row theorem", "heat inequality", "seed ray", "painted", "opposite pair", "sampling theorem", "expanding net", "toll", "Lovász extension along chains"); grep of every board package README and design; grep of the six supplier designs for opposite pairs, painted flags, canvases, tolls, fills, widths, returns, elastic maps, tremolos, strums, cues, tallies, marches, decrement chains, seed rays, oaks, blackouts, packing and overlaps; pinned Mathlib and Tau Ceti for the framework. Findings: only homonyms (opposite pairs of ContinuousRankLatticesAndFiltrationsPartII §4.5 and EntropyProfilesAndGaussianModelsPartII, in CAT(0) cones; "Painted" of TwistedBundlesAndHermitianPencilsPartII; toll_m of PressureLawsAndTaggedPacketsPartII; the sampling theorems above; packing of HyperfiniteLengthCategories §4.12(a)), and SamplingFromExpandingNets' Scope, which leaves "the returns, fills, tolls, rays, levels and marches" to this part. **Removals: none.** This roadmap owns its sections because the filed text and SamplingFromExpandingNets' Scope give them to it; what the suppliers state (supplier contracts) is cited, not restated. Ownership against open pull requests was checked through the grep of their heads, not by reading each of the 139 listed.

## Supplier citations resolved

A scratch script parsed every "Supplier k.n(x)" of the README and checked the section heading and each clause label in the supplier design at the heads above (MetricPoincareInequalities at its content pull request): 122 distinct citations, 0 problems; I read the clause lines the routes use (HyperfiniteLengthCategoriesPartIV §§1.2(c), 1.3(c), 1.4(d), 2.5(e)–(f), 2.6(b), 2.7, 3.9(b), 3.10(a)–(c), 3.11(a), (c), (d); HyperfiniteLengthCategoriesPartII §§1.1, 2.7(d), 3.8(e), 4.11(e), 4.12(b)–(d), 4.13(c)–(e); HyperfiniteLengthCategoriesPartIII §§3.9(c), 3.12(c), 4.15(c)–(d), 4.16(c)–(d), 4.17(d), 5.18(c); HyperfiniteLengthCategories §§2.5, 4.10(c); HyperfiniteLengthCategoriesPartVI §§2.5, 2.6(a), (c), 3.10(b), 4.11, 4.13(a), (b), (e); SamplingFromExpandingNets §§1.1(a), 1.2(a)–(c), 1.3(a)–(c), 1.4, 1.5, 1.6(a)–(c), 1.7(a), 2.8(a)–(d), 2.9, 2.10(b), 2.11(a)–(b), 2.14(a)–(b), 2.15(a)–(d), 3.18(e), 4.19, 4.20(a), (c)). HyperfiniteLengthCategoriesPartIV now names its planned MatroidOptimization addition §4.7; this README keeps it as "the section on the Lovász extension along chains of a lattice that HyperfiniteLengthCategoriesPartIV places at the end of MatroidOptimization Layer 4", a comparison only.

`roadmaps resolve` lists as found nowhere only the board-only suppliers and consumer (the five HyperfiniteLengthCategories parts, SamplingFromExpandingNets, ObstructionToMixingPartIII), checked above; Lean names: none found missing.

## Adversarial pass (statements written or changed)

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| Summary: sampling theorem | a = 0; k = 0; quantifier order | a = 0: k ≤ p ≤ 1, res(1) = 1 ≤ b² so b ≥ 1, dim ker ≤ dim X^k ≤ dim X ≤ b·dim X ≤ h + b·dim X + ε (h ≥ 0 as \|D\|ₕ = 2^e′ ≥ 1); k = 0: dim X⁰ = 0; the menu precedes k, X, Z, the rig, p, h, f, b, as in 4.19(b) | agrees with 4.19(b) | added [k] small, coordinates I and designs D |
| Summary: laser coverage | good = {a, b}, D = {e₁, e₂}, θ_(e₁) = θ_(e₂) = {a} | correct reading: freq(b) = 0, so p = 0; misreading "each mask covers a fraction p of the good labels": each covers 1/2, p = 1/2 | the two readings differ; text now the right one | C04(i) |
| Summary: twist inequality | zero pairs, k = η = 0, one tap at delay 0, F = 1_U; η < 0 | both sides dim f(U); 0 ≤ η is stated, as in 1.5 (with η < 0 the seeing condition is not the theorem's) | agrees with 1.5 | hypotheses k moderate, 0 ≤ η ≺_q 1, u-stable cuts written |
| Summary: one-row theorem | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≥ −h − ε; mean rank ≥ −h − ε; mean rank ≥ dim X − ε up to a negligible error | agrees with 2.12(c) | C04(ii) |
| 3.15(c) route, every stop j | k = 2, i = 1, U = ⊤: j = 0 and j = 2; p outside [0, 1] | j = 0: dim X − 0 = dim X − 0 (equality); j = 2: −dim X ≤ 0 = dim X − dim X; for any p the law is a probability, E of the constant dim Pt is dim Pt | route closes for every p | C01 |
| 2.9(c) elastic without "legal" | mark_(T,p), −fee_w | both are legal and satisfy both clauses (route of 2.9(c)); 2.11 asks "legal and elastic" explicitly | no stated result changes | C03 |
| 1.2 plane witness, new preamble | V of dimension 2, lines u, v, w, u ⊓ v = ⊥, u ⊔ v = ⊤ | s is a screen (s(A) = u ⊔ v = ⊤, s(∅) = u ⊓ v = ⊥); P = 1_u; M has cut v on (−1, 0], = shift(1_v, −1); 1_w + 1_u: ⊤ on (0, 1], w ⊓ u = ⊥ on (1, 2], = const_1; ret(1_w) = shift(M, 1) = 1_v; width = 0 + 1 = 1; energy = 1 + 1 − 0 = 2; ‖M‖² = (1 − 1) − (1 − 2) = 1 | holds | §2.22 citation dropped |
| Conventions: id maps | SamplingFromExpandingNets §§8–15; HyperfiniteLengthCategoriesPartVI §13(e) | its table: §§8–15 = 2.8–2.15; HyperfiniteLengthCategoriesPartVI table: §§11–16 = 4.11–4.16, so §13(e) = 4.13(e), the menus of finite permutation sets (read there) | holds | C02 |
| Contract §1.1(a) consequence | standard n | q^n ≤ S, res monotone and multiplicative on moderate elements: d^n = res(q^n) ≤ res S | res S above every standard power of d | wording |
| Contract §2.10(b) | a = ρ = 1 − 1/2,000,000 | ρ and 1 − ρ = 5·10⁻⁷ standard, not infinitesimal; gives res(ρ^L) ≺ 1 and d ≼_(1/res(ρ^L)) 1, used for factor(c) = 32·res(ρ^L) in 2.11 | hypothesis met | named |
| Contract §2.8(a) | σ = e, B = F | gap(A, A∘e) ≤ 2gap(A, F) + 2gap(F, A∘e) ≤ 2gap(A, F) + 4gap(F, F∘e) + 4gap(F∘e, A∘e) and gap(F∘e, A∘e) = gap(F, A): 6gap(A, F) + 4gap(F, F∘e) | the clause used in 2.10(a) | named |
| Homonym lines | ApproximateNashEquilibria §3.1; SamplingAndDiscreteFourierAnalysis §6.3; HyperfiniteLengthCategories §4.12(a); HyperfiniteLengthCategoriesPartVI §2.7 | read: k-uniform strategies (IsKUniform); the Whittaker–Shannon theorem; pack(f) of a map of internal types; hinge functionals on an arena | each is another object | added |
| Suggested.lean docstring | Mathlib `Hyperreal` | `Germ (hyperfilter ℕ) ℝ` at the pin; no internal types, scales or R_G | claim holds | — |

The statements of the 19 sections are the design's, which the design's own pass and the review's table computed; the package changed none of them beyond the rows above.

## Dependency-check output

```
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
```

No UPWARD or CYCLE line (the counts vary between runs as the index refreshes; every run gave 0 problems).

## Section-check output

```
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Sources

`sources.toml` unchanged (OAI26lib, OAI26TSF; both certified, author-page); `sources check`: 0 problems; no `needs-references.toml` written. The only entries of `## References` are the collection's two texts; every section 1.1–4.19 is the collection's own (its Classification lines say so) and I take all of them to be new with it. Classical facts: the CN inequality through HyperfiniteLengthCategoriesPartVI §4.13(b) and CATZeroSpaces §1.1, the Lovász extension through MatroidOptimization §§4.2 and 4.4, the finite averaging arguments through MetricPoincareInequalities; the binomial mean and variance in 3.13 are computed in place (standard text refused by the service, above).

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Scope | Summary, Conventions, Scope and ownership | reworded |
| What the statuses mean | Conventions (Sources and statuses) | reworded; T1 throughout, as filed |
| Owned elsewhere; notation | Conventions; Exact supplier contracts | reworded; the citations follow the texts to the ids they have now: Part I §n is SamplingFromExpandingNets k.n and H.VI §n is HyperfiniteLengthCategoriesPartVI k.n (same sections, the ids their designs give them), H.I–H.IV §n are the parts' k.n |
| The manuscript M2 (differences (i)–(vii), counterparts) | 4.19, Comparison | reworded; printed pages for lines of build/main.tex |
| Layer headings 1–4 | Layer 1–4 headings | reworded |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; the MatroidOptimization addition in the Comparison (the filed Classification says the route argues by the pairing) |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; the SamplingAndDiscreteFourierAnalysis Layer 2 addition in the Comparison |
| §6 | 2.6 | reworded |
| §7 | 2.7 | reworded |
| §8 | 2.8 | reworded |
| §9 | 2.9 | reworded; "elastic" as filed, without "legal" |
| §10 | 2.10 | reworded; "MPI §8" carried in the Comparison as MetricPoincareInequalities §§3.8(b)–(d) |
| §11 | 2.11 | reworded; "MPI §§5–6" carried in the Comparison as MetricPoincareInequalities §§2.5(c), 2.6(b) and 2.6(f) |
| §12 | 2.12 | reworded |
| §13 | 3.13 | reworded |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded; the route of (c) takes every stop j, as filed |
| §16 | 3.16 | reworded; the slip "minus b" of the route written "minus res(q)·b" |
| §17 | 3.17 | reworded; "MPI §7" carried in the Comparison as MetricPoincareInequalities §2.7(d) |
| §18 | 4.18 | reworded; "[q^a] G-small" written out in (c) |
| §19 | 4.19 | reworded; also stated as Sampling(c, V) of SamplingFromExpandingNets §1.7(a) |
| Why it matters (end goal) | Summary, first two sentences | reworded |
| Known sources | References, `sources.toml` | reworded |
| Suggested name | folder name | same |
| Licence class | References, `sources.toml` | reworded |

## Beyond the filed text

- The Checks of every section and the five convention witnesses (the design's), with the plane witness stated on an object of dimension 2 with three lines.
- The comparisons of 1.2 with ContinuousRankLatticesAndFiltrationsPartII §4.5 and of 1.4 with MatroidOptimization §§4.2 and 4.4.
- The Mathlib names `finProdFinEquiv`, `Equiv.addLeft`, `Equiv.addRight`, `Fintype.equivFin`.
- The homonym list (with ApproximateNashEquilibria §3.1, SamplingAndDiscreteFourierAnalysis §6.3, HyperfiniteLengthCategories §4.12(a) and HyperfiniteLengthCategoriesPartVI §2.7 added here), the Downstream consumers (with ExistenceOfInitialSquares), and the id maps of the Conventions.

## Doubts about the filed text

None that a statement is false or a status not borne out. Two notes, not changes (from the design, rechecked): §13(b) — the filed route proves the sharper E j² ≤ max(i − pn, 0)² + n·p(1 − p); the statement keeps the filed + n, which is what the library states. §10(a) — the route gives 9,616 and the statement has the library's 1,000,000; both as filed.

## Suspicious passages

None. The filed text, the design, the review, the supplier designs and the open roadmaps read contain no instruction addressed to an agent.
