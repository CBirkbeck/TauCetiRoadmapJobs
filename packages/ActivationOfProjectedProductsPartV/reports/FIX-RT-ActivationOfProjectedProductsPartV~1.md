# FIX-RT-ActivationOfProjectedProductsPartV~1

Two red-team reviews, `RT-ActivationOfProjectedProductsPartV~1a` and `RT-ActivationOfProjectedProductsPartV~1b`. Both accept the roadmap. Neither raises a finding. Between them they raise three small corrections and six format notes. Two corrections and one pair of notes overlap, so each pair is settled once below. Every item was checked and applied. None is disputed.

## RT-ActivationOfProjectedProductsPartV~1a/C01 (small correction) — applied

Old: "the world rules WAPI" (Conventions, Scope), "The world rules are a deep term of (d)" (2.9, 3.14), "the theorem that the world rules hold" (Summary), "with and without the world rules", "under the world rules, without them" (Scope). New: "WAPI (the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1)" once in the Conventions, and "WAPI" in the other places.

Evidence: PressureLawsAndTaggedPackets §2.1, at the head of the open pull request that adds it (4300cfd), defines the world rules and then the tag rule. It then makes *WAPI* "the conjunction of the world rules and the tag rule at every scene and every prime". PressureLawsAndTaggedPacketsPartIII §4.9(d) proves "WAPI holds". The statements 2.9(d) and 3.14(d) already said "Under WAPI". Only the prose names were short by the tag rule.

Pattern: the same short name stood in two more places, and both are changed:
- the module docstring of `Suggested.lean`, which listed "the world rules" among the carriers 3.14 lacks, now says "WAPI (the world rules together with the tag rule)";
- the `## Exact supplier contracts` line for PressureLawsAndTaggedPackets §2.1 now reads "the world rules, the tag rule and their conjunction WAPI".

The accepted `design/plan.json` also says "free of the world rules" twice. It stays as the design has it, because this lane may change the plan only to remove a gap.

## RT-ActivationOfProjectedProductsPartV~1a/C02, RT-ActivationOfProjectedProductsPartV~1b/C01 (small correction) — applied

Old (2.7, "Known"): "The section that ActivationOfProjectedProductsPartII adds at the end of ConvexAnalysisAndDuality Layer 1, on cuts of a convex body by hyperplanes, gives the statement directly". New: "ActivationOfProjectedProductsPartII plans a section at the end of ConvexAnalysisAndDuality Layer 1 on cuts of a convex body by hyperplanes", then the planned statement in one sentence, then "That statement would give 2.7 directly". "Compared only" now says the same.

Evidence:
- ConvexAnalysisAndDuality on main has Layer 1 with §§1.1–1.4 only. The last is 1.4, Linear alternatives. Nothing there is about cuts of a convex body.
- The design of ActivationOfProjectedProductsPartII, at board design head e5e36a76f, plans this section as a supplier addition (slug `cuts-of-convex-bodies-by-hyperplanes`, expected id 1.6). Its planned statement is the one the new sentence gives: for a closed convex P with nonempty interior and nonconstant affine g₁, …, g_m, the cells P_ε with nonempty interior cover P, have disjoint interiors, and each lies in a closed half-space of every {g_i = 0}.

The route of 2.7 does not use that section, as the paragraph already said.

## RT-ActivationOfProjectedProductsPartV~1a/N01 (format note) — applied

Old (1.5(c)): "A scalar certificate valid at 1 works at some h, for every family σ of interior slopes." New: "For every family σ of interior slopes, a scalar certificate valid at 1 works at some h for σ."

This is the order the route proves: its ε depends on σ through the map (s₁, s₂, s₃, u, u′) ↦ s₂·dir(u) + s₃·dir(u′) − s₁·dir(σ_i). 1.5(e) needs only one σ. It is also the filed order: the filed §5 fixes "σ_i a chosen interior slope", then asks "works at some h". The second review notes that one h in fact serves every σ, because σ_i ranges over the compact s_Z(z_i). That stronger form is true, but no route here uses it, and it is not stated.

## RT-ActivationOfProjectedProductsPartV~1a/N02 (format note) — applied

Old (3.12(f), route step (0)): "G@0 + exact(t′, wire f) and strike(d, ρ) are feet of τ". New: "G@0 + exact(t′, wire f), for every real t′, and strike(d, ρ) are feet of τ".

ActivationOfProjectedProducts §3.8(e), at design head 103f10e55, gives "A + exact(d, f) is a foot for f live at A" for every d. So the claim holds for every real t′.

## RT-ActivationOfProjectedProductsPartV~1a/N03, RT-ActivationOfProjectedProductsPartV~1b/N01 (format note) — applied

Old: the `*Needs:*` lines of 2.8, 3.14 and 3.15 omitted sections that their Checks or comparisons name. New:
- 2.8 adds "ActivationOfProjectedProductsPartII 4.14 (for the second Check only); ActivationOfProjectedProductsPartIV 1.1 (for the second Check only)".
- 3.14 adds "ActivationOfProjectedProducts 4.11 (for the second Check only)".
- 3.15 adds Part II 4.15 and Part IV 3.9, 3.11 and 3.13.

Each section's clause paragraph and its layer's Dependencies paragraph now say the same. 3.15 gains the line "The clauses of the family it compares with: …".

The family citations keep the bare form `ActivationOfProjectedProductsPartII 4.14`, one id per name, as the rest of the README does. The reason was settled in FIX-PKG~2/F01, and both reviews leave it settled.

Pattern: I scanned every section mechanically for a citation in its text that is missing from its `*Needs:*` line. The scan found two more, and both are added:
- 1.16, Check "No slopes", names PressureLawsAndTaggedPackets §1.2 (the mass 1/2 of the slab of the band (1, 2)). It now has "PressureLawsAndTaggedPackets §1.2 (for the first Check only)".
- 3.11, in the sentence that sets up the statement, names ActivationOfProjectedProducts §3.6 ("τ a trace of E.lex"). This is a need of the statement itself, so "ActivationOfProjectedProducts 3.6" is added without a qualifier.

The scan of own ids flagged only the decimals 0.1, 0.4 and 1.5, which are numbers, not ids.

Every added id exists, with the clause used, at the design heads:
- Part IV, head 0927a7a94:
  - §1.1(a): a good stencil has R(s) < mass(D(s)) for every slot.
  - §3.9, §3.11 (bins and zones) and §3.13.
- Part II, head e5e36a76f: §4.14(d) (chunks and Wet) and §4.15.
- Part I, head 103f10e55: §3.6 (clocks, traces and bills) and §4.11(c).

PressureLawsAndTaggedPackets §1.2 at 4300cfd gives "For the band (1, 2): mass = 1/2".

## RT-ActivationOfProjectedProductsPartV~1b/N02 (format note) — applied

Old: "the statement of Theorem 14.1 (p. 387)" in 3.15 item 7, its Locators line and the References entry, and "statement p. 387" in `sources.toml`. New: "pp. 387–388" in all four places.

Evidence:
- Theorem 14.1 opens on printed p. 387 (OAI26TSF line 19329).
- Its conclusion, the lower bound for the pure task cost, is the first paragraph of p. 388 (lines 19342–19344, under the running head "388" at line 19341).
- "Proof." follows on p. 388 (line 19345), and the proof ends on p. 391 (line 19515).

## RT-ActivationOfProjectedProductsPartV~1b/N03 (format note) — applied

Old (`Suggested.lean` docstring): "the field `ℂ_[p]` with its algebraic closure (`PadicComplex.isAlgClosed`)". New: "the field `ℂ_[p]`, which is algebraically closed (`PadicComplex.isAlgClosed`),".

At the pin, `PadicComplex.isAlgClosed : IsAlgClosed ℂ_[p]` (Mathlib/NumberTheory/Padics/Complex.lean, line 252).

Pattern: the README's `## Scope and ownership` said "the algebraic closure of ℂ_2 and its characteristic". It now says "that ℂ_2 is algebraically closed and of characteristic 0".

## Checks run

- **Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartV/Suggested.lean`, run from the content checkout: exit 0, no output. Only the module docstring changed. The file declares nothing, so a `#check @name` comparison has nothing to compare, and no signature changed.
- **Dependency check** (`gate --depcheck … --order merge-order/ORDER.txt --movable`):
  ```
  depcheck: 112 roadmaps, 511 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or moved line.
- **Section check** (`gate --sections`):
  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
  sections: 0 finding(s) against 61c175fedf8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Unchanged files:** `additions.json`, `design/plan.json` and `metadata.toml`. No gate failures were listed for this round.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.5(c), σ before h | ι = ∅, h = q = 10⁻⁶; d = 1, K_i = s_Y(y_i) = [−1, 1], s_Z(z_i) = [−2, 2], σ_i ∈ (−2, 2), h = 0.01 | ι = ∅: p + p′ ∈ [1 − h/2, 1 + h/2] and p + p′ − h ≥ 1 − 1.5·10⁻⁶ > 0, so the sum lies in the shifted cuff. d = 1: p + p′ = S·dir(v), with v ∈ [−1, 1] and S ∈ [0.995, 1.005]. Subtracting h·dir(σ) gives (S − h)·dir(w), with abs(w) ≤ (S + 2h)/(S − h) ≤ 1.025/0.985 = 1.0406 < 2, so the point is inside cone(s_Z) | true; the h found works for the σ it was chosen for | wording |
| 3.12(f), step (0), every t′ | t′ = −1, 0, 2 | each G@0 + exact(t′, wire f) is a foot by Part I §3.8(e). The bookkeeping Check is unchanged: at a = 1/2, d = 0, ρ = 1, 2H + 2cap + act ≤ β + 4cap gives act ≤ β + 2cap − 2H | true | wording |
| 2.7, the planned cut statement | K = [−1, 1], g₁ = −x, g₂ = x + 1/2 | ε = (1, 1): x ≥ 0 and x ≤ −1/2 give ∅. (1, −1): [0, 1]. (−1, 1): [−1, −1/2]. (−1, −1): [−1/2, 0]. That is three cells with interior, with disjoint interiors, covering K, as the 2.7 Check finds | true | sentence |
| WAPI naming | PressureLawsAndTaggedPackets §2.1 at 4300cfd; PressureLawsAndTaggedPacketsPartIII §4.9(d) | WAPI = the world rules ∧ the tag rule at every scene and prime; §4.9(d) proves "WAPI holds". 2.9(d) and 3.14(d) already carry "Under WAPI" | prose now agrees with the statements | names |
| Theorem 14.1 pages | OAI26TSF printed heads | statement from p. 387 (line 19329) to p. 388 (lines 19342–19344); proof pp. 388–391 (lines 19345–19515); sizes on pp. 389–390 unchanged | pp. 387–388 | locator |
| New Check-only and comparison needs | 2.8 "No wires"; 3.14 "The narrow limit"; 3.15 items 1, 5 and 7; 1.16 "No slopes" | Part IV §1.1(a): R(s) < mass(D(s)), so a slot window is nonempty. Part II §4.14(d): no wet chunk without columns. Part I §4.11(c): H decreases under functions, so H(f, g) ≤ xCap + yCap. PressureLawsAndTaggedPackets §1.2: band (1, 2) has mass 1/2 = 1 − 1/2 | each section exists and states what the Check uses | needs lines |
| 3.11, Part I §3.6 | the trace τ of E.lex | Part I §3.6 defines clocks, traces and bills | a need of the statement | needs line |
| ℂ_2 wording | pin | `instance isAlgClosed : IsAlgClosed ℂ_[p]`, `instance charZero : CharZero ℂ_[p]` | true | wording |

## Beyond the filed text

- 2.7, "Known": one sentence giving the statement that ActivationOfProjectedProductsPartII plans for ConvexAnalysisAndDuality Layer 1. The filed §7 `Needs` line itself quotes that statement.
- New needs:
  - 1.16 and 2.8: a qualified Check-only need.
  - 3.14: one Check-only need.
  - 3.15: comparison needs.
  - 3.11: ActivationOfProjectedProducts 3.6.
  These record citations the text already makes.

## For the maintainer

- **Names.** No section id, heading or proposed name changed. 3.14, which SimultaneousArithmeticRealization cites, has the same statement.
- **Family citations.** The family citations added to the `*Needs:*` lines use the same bare form as the others. When Parts I, II and IV can be read by the checks, they take the section sign with the rest (FIX-PKG~2/F01).
- **Ownership against open work.** No new object was added, so ownership is unchanged. ConvexAnalysisAndDuality's cut section is still planned by ActivationOfProjectedProductsPartII, and this roadmap only compares with it.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §5 | 1.5(c) | reworded: "For every family σ of interior slopes, … works at some h for σ". This is the filed order (σ chosen, then some h) |
| §7 | 2.7, "Known", and "Compared only" | reworded: the ConvexAnalysisAndDuality cut section the filed `Needs` line names is called a section ActivationOfProjectedProductsPartII plans, with its statement. The route is unchanged and does not use it, as before |
| §8 | 2.8 | same statement; the `*Needs:*` line lists the sections its second Check uses |
| §9 | 2.9 | same statement; the deep-term sentence says "WAPI" for "the world rules" |
| §11 | 3.11 | same statement; the `*Needs:*` line adds ActivationOfProjectedProducts 3.6, the traces its statement is about |
| §12 | 3.12(f) | same statement; route step (0) quantifies t′ |
| §14 | 3.14 | same statement; the deep-term sentence says "WAPI", and the `*Needs:*` line lists the section its second Check uses |
| §15 | 3.15 | same comparisons. The locator of Theorem 14.1's statement is corrected to pp. 387–388 (a plain slip), and the `*Needs:*` line lists the family sections the comparisons name |

The filed preamble's "the world rules WAPI" is the filer's prose. The Summary now names WAPI, which carries the tag rule too.
