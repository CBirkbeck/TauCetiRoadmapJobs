# FIX-RT-CrystalsAndSyntomicWindowsPartIV~1: repair of red-team round 1 (passes a and b)

Both passes raise one blocking finding, the same one: the README carried the filed status of 3.4(h)
as "the repository's own account". It is settled once below. The small corrections and format notes
were applied, except the four listed with their reasons after it.

## RT-CrystalsAndSyntomicWindowsPartIV~1a/F01, RT-CrystalsAndSyntomicWindowsPartIV~1b/F01 (P1) — applied

The finding holds. The filed §4(h) says that the class of weak universality is proved in the
collection's Lean development by a term without hypotheses, that the assembly file defines one crystal
theory from it, and "this definition is closed". Its only caveat, in the paragraph on statuses, is that
the proofs were consulted as text and nothing was built. The README had added an attribution the filed
text does not make. That breaks the rule that statuses are carried as filed. The package's doubt
(nothing was built) belonged in its report, not in the roadmap.

I opened the named development at the manifest's commit (`OAI26lib`,
`Assembly/BirchSwinnertonDyer.lean`, read as text, extraction lines 369–377, which are file lines
365–373 as the filed locator gives them):
- `…MonskyWashnitzer.WeakUniversality.functionBSD` is a `theorem` with no binder whose type is the
  class itself, proved by the term `weakUniversality`.
- `Crystal.Theory.functionBSD` is a `noncomputable def` that applies `Crystal.theoryInst` to that term
  and to nothing else.

So the filed status is borne out as text.

Changes:
- 3.4(h): "this definition is closed, by the repository's own account." → "this definition is closed."
- Conventions, *Rings and universes*: "That the collection's Lean development proves a statement is the
  repository's own account; this roadmap reads that development as text." → "This roadmap reads the
  collection's proofs as text and does not build them." This is the filed caveat, in present tense:
  the reviewers' past-tense wording would be process narrative.

Pattern: I searched the README and `Suggested.lean` for "account", "Lean development", "asserts",
"according" and "proves". There is no other hedged status. The references entry for OAI26lib ("read as
text for definitions and routes") hedges no status and stays.

## RT-CrystalsAndSyntomicWindowsPartIV~1a/C01, RT-CrystalsAndSyntomicWindowsPartIV~1b/C02 (small correction) — disputed

Both say that the signed ids belong on the *Needs:* lines once the four family suppliers are readable
as roadmaps ("at the latest when this package is ported"). That condition does not hold yet.
CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartII, CrystalsAndSyntomicWindowsPartIII and
AbelianDualityAndLiftingPartII are board designs or packages, and none is on main. At the package
stage the section check reports a signed id of such a roadmap on a *Needs:* line as
`UNRESOLVED … no roadmap has that name`, which is a blocking defect. So the ids stay where both
reviewers found and verified them, in the Layer `### Dependencies` paragraphs. The change is due at
the port, as both corrections themselves say.

## RT-CrystalsAndSyntomicWindowsPartIV~1a/C02 (small correction) — disputed

The correction asks for "is planned to use" in `## Downstream consumers` and "are planned to state" in
Scope. Each consumer named there does cite the sections the README names:
- CrystalsAndSyntomicWindowsPartV (accepted design on the board) cites 3.4(e) and 3.4(g).
- CrystalsAndSyntomicWindowsPartVI (design) cites 3.4(d) and 3.4(e).
- The filed targets of CrystalsAndSyntomicWindowsPartVII (§4(e), the package and (N)),
  FunctionFieldLeadingTermsPartIII (§4(g), (h)) and FunctionFieldLeadingTermsPartIV (§4(g), (h),
  `Crystal.Theory`) cite the rest.

The reviewer agrees the sentences are true as plans. A roadmap is written in the timeless present. A
"planned" qualifier records the state of the board on one day and becomes false once those roadmaps
land, so it is not added.

## RT-CrystalsAndSyntomicWindowsPartIV~1a/N03 (format note) — disputed

`## Exact supplier contracts` lists what each supplier provides to a statement or a route here.
AbelianSchemesAndArithmeticModuli §§A4.2, A4.6, A4.7 and A4.CR.7.2 feed none: 3.4(i) sets them against
the crystal as counterparts. Scope already lists them under "Comparisons only, used by no route". A
contract entry for them would list as consumed something nothing consumes.

## RT-CrystalsAndSyntomicWindowsPartIV~1a/N04 (format note) — disputed

1.5 and 3.6 each already say "Route, written here", with the inputs of the route named (1.1(e), 1.1(g),
3.4(a)–(d), 1.5). The Conventions bullet *Routes and statuses* says that the routes of 1.5, 3.6 and 3.7
are written here. The proposed sentence "no source states this" is a claim about the whole literature
that this brief's rule on sweeping claims excludes. Nothing was added.

## Small corrections and format notes applied

- **1b/C04.** The first Check of 1.1(a) now says "for `p ≠ 1`", with the witness `ℤ[x] → (ℤ/p)[x]`
  (it was `𝔽_p[x]`, which presumes `p` prime). It adds that for `p = 1`, `pR = R` and every
  surjection qualifies. Pattern: the other Checks of 1.1 that write `𝔽_p` or `ℤ_p` are instances at a
  prime, and their claims are made only there.
- **1b/C01.** The Check of 3.4(g) on the direction of (C4) now says that `c_(x,y)(V)` is defined only
  when `r_y = r_x`, and that the type of `V` pins the direction whenever `r_y ≠ r_x`. For `T = ℤ_p`,
  `S = 𝔽_p` and `σ = id`, `y = x` and both readings are `c_(x,x)(V)`.
- **1b/C03.** `TauCeti.DisplayFrame.Tilde` (pin: RingTheory/DisplayFrame/Tilde.lean) is now named in
  four places:
  - the Conventions bullet *Acceptance test*;
  - the module docstring of `Suggested.lean` (crystal headline);
  - the Scope bullet on frames;
  - a new contract bullet under `### From Tau Ceti`, with `TauCeti.DisplayFrame.tildeBasis`, which
    needs finite bases (`[Fintype ι] [Fintype κ]` at the pin).

  3.4(d) gains one sentence: the map `τ M₁ → M`, `[y]₁ ↦ F₁(y)`, `[x] ↦ F(x)`, is well defined by the
  second display law and has matrix `P` in the basis `[e]₁` (vector unit vectors), `[e]` (Lie unit
  vectors), so it is an isomorphism. Both names are added to the *Needs:* line of 3.4. The
  docstring's conclusion stands: Tau Ceti has no display structure.
- **1a/N01.** The Conventions bullets *The family's suppliers* and *Numbering* no longer speak of
  "filed" sections. They explain the family's short ids instead (`§N(x)` is section `N` of the layer
  that holds it; this roadmap's `§1`–`§4` are 1.1, 2.2, 2.3, 3.4; 1.5, 3.6, 3.7 have no short form).
  In Scope, "cited where the filed text has them" → "cited at the sections that use them".
- **1a/N02.** The Layer 2 Dependencies for 2.2 now add CrystalsAndSyntomicWindowsPartII §1.1(c) (the
  edge map `1 + εδ` of Step 4 of 2.2(d)) and AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b) (test
  rings; the reductions of (S4), (S5) and Step 1). The *Needs:* line of 2.2 now also names
  CrystalsAndSyntomicWindowsPartII.
- **1b/N01.** 3.4(d): "Lau states over every frame" → "… over every frame as the laws of his windows"
  (Lau14 §2.1 calls them `F`-windows, Lau14 line 522).
- **1b/N02.** Contract for AbelianDualityAndLiftingPartII §3.5(e): "`i`, `r` with `r∘i = id`" →
  "homomorphisms of fibres `j`, `r` with `r∘j = id` (written `i`, `r` there)". This matches 2.3(c);
  that supplier's 3.5(e) writes `i : A → B_k` over `(id_k, π)`.

## Questions for the author (answered here, no edit)

- **1a, on `1 − pa`.** AbelianDualityAndLiftingPartII §1.1(a), at its design text on the board, states
  that `1 − pa` is a unit and that `p` lies in the Jacobson radical of a weakly complete ring. 1.1(f)
  cites that section for the sum of `(aⁿ)`, and its two-line route is a route, not a restatement. The
  Scope phrase lists what is cited, which is true. No change.
- **1b, on 3.7(a).** The source category has as objects the triples `(X, H, s)`: a base, an initial
  shell on it, and `s : R_X → T`. Its morphisms are the homomorphisms of fibres
  `(A_X, s_ρ) → (A_Y, t_ρ)`, and functoriality is (C1), (C2) of 3.4(a). No edit was made: a question
  is not a finding.

## Adversarial pass (statements written or changed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 3.4(h) status sentence | the named development at commit 25d68c0 | `WeakUniversality.functionBSD : WeakUniversality` with no binder; `Crystal.Theory.functionBSD := theoryInst <that term>` | filed status borne out as text | hedge removed |
| 1.1(a) Check, factorisation clause | `p = 0, 1, 2, 4`; `ℤ → ℤ/p²`; `ℤ[x] → ℤ`, `x ↦ 0` | `p = 0`: `0 ⊆ 0`; `(x) ⊄ 0`, `(ℤ/0)[x] = ℤ[x]` kills `0`, not `x`. `p = 1`: `pR = R ⊇ (x)`, the only ring with `1 = 0` is `0`. `p = 2`: `(x) ⊄ 2ℤ[x]`. `p = 4`: `x ≠ 0` in `(ℤ/4)[x]` | true as restated; the old Check was false at `p = 1` | `p ≠ 1` clause; `(ℤ/p)[x]` |
| 3.4(g) Check, direction of (C4) | `r_y ≠ r_x`; `T = ℤ_p`, `S = 𝔽_p`, `σ = id` | `V ∈ Hom((A, r_y), (A, r_x))`, so `c_(x,y)(V)` needs `r_x = r_y`; `σ = id` is a Frobenius lift (`x^p ≡ x` mod `p`); `s_y = s_x`, `r_y = Frob∘r_x = r_x` (`a^p = a` in `𝔽_p`), so `y = x` | true as restated | restated |
| 3.4(d), map out of `τ M₁` | relation `[pa′·y]₁ = σ(a′)[y]`; `n = 1`, `p = 3`, `P = [[0,1],[1,0]]`, `σ = id` | `F₁(pa′·y) = σ(a′)F(y)` (second law). `[e₂]₁ ↦ F₁(De₂) = Pe₂ = (1, 0)` and `[e₁] ↦ Ve₁ = PEe₁ = (0, 1)`: matrix `P`. `(3, 1) = 3e₁ + e₂`, `[(3,1)]₁ = φ₁(3)[e₁] + [e₂]₁ ↦ (0,1) + (1,0) = (1,1) = F₁(3,1)`, as in the Layer 3 Example. `[e₂] = 3[e₂]₁ ↦ Ve₂ = (3,0) = 3F₁(e₂)` (`F = θF₁` on `M₁`) | true; the wrong model "`P` is `F₁`" gives `P(3,1) = (1,3)` | new sentence |
| `### From Tau Ceti`, tilde module | Tilde.lean at the pin | `Tilde F M₁ : Type u` for `M : Type u` over `S : Type u`; relations `[a • y]₁ = φ₁ a • [y]` for `a ∈ I`; `tildeBasis` under `[Fintype ι] [Fintype κ]` | matches | "finite bases" |
| contract, AbelianDualityAndLiftingPartII §3.5(e) | its text on the board | `i : A → B_k` over `(id_k, π)`, `r : B_k → A` over `(π, id_k)`, `r ∘ i = id`; here `j : (A, id_k) → (B, π)`, `r∘j = id` (2.3(c)) | same data, renamed | letter `j` |
| 2.2 Dependencies | Step 4; (S4), (S5), Step 1; 2.2(a) | `1 + εδ` is the edge map of CrystalsAndSyntomicWindowsPartII §1.1(c) (`x ↦ x + εDx`); test rings at AbelianDualityAndLiftingPartII §1.1(a), reductions at §1.1(b), both found | the list now matches the text | three ids added |

`Suggested.lean` declares nothing (only its docstring changed), so there is nothing for `#check @name`
to compare. The file was elaborated after the change.

## Citation table

The changed sections that cite other roadmaps are 1.1 (a Check), 2.2 (its *Needs:* line and
Dependencies) and 3.4 (Checks of (g), the text of (d) and (h), and its *Needs:* line). The family
suppliers were read at `packages/<Name>/design/README.md` on the board, and
FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII on main. Each heading and clause was found by a
script and read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(d), 2.3(e), 2.3(g) | yes | yes | (l) Frobenius lifts and `D`, `E`; 1.2(a) finite projective algebras over a test ring, the dual numbers among them |
| 1.1 | CrystalsAndSyntomicWindowsPartII §1.2 | yes | yes | its paragraph on dual numbers |
| 1.1 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.1(c), 1.2(b), 1.2(c) | yes | yes | weak completeness, reductions, homomorphisms after base change, vector extensions, universality |
| 2.2 | CrystalsAndSyntomicWindows §§1.2(i), 2.3(d), 2.3(e), 2.3(g) | yes | yes | 1.2(i) lifting points along a kernel in the radical of `pR` |
| 2.2 | CrystalsAndSyntomicWindowsPartII §1.1(c) | yes | yes | edges `x ↦ x + ε·Dx`, a ring map; added this round |
| 2.2 | CrystalsAndSyntomicWindowsPartIII §§2.2(b), 2.2(c), 2.2(f), 4.4(a), 4.4(c), 4.4(d), 4.4(e), 4.4(f), 4.4(g) | yes | yes | tiny points, congruence subgroups, the logarithmic derivative, the weak logarithm, arcs, interpolation, values |
| 2.2 | AbelianDualityAndLiftingPartII §§1.1(a), 1.1(b), 1.2(b), 1.2(c) | yes | yes | §§1.1(a), 1.1(b) added this round: test rings, reductions |
| 3.4 | CrystalsAndSyntomicWindows §§1.1(l), 1.2(a), 2.3(a), 2.3(b), 2.3(e), 2.3(g), 2.3(h), 2.3(i) | yes | yes | 2.3(b) `Fr`, `V` with their naturality, the direction (C4) uses |
| 3.4 | CrystalsAndSyntomicWindowsPartII §§1.1(c), 1.1(d), 1.1(e) | yes | yes | edges, fixed points, logarithmic derivative |
| 3.4 | CrystalsAndSyntomicWindowsPartIII §1.1 | yes | yes | the class of weak universality of (h) |
| 3.4 | AbelianDualityAndLiftingPartII §§1.1(b), 3.5(e) | yes | yes | reductions; models (`i`, `r` there) |
| 3.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII §§0.3, 0.6, 0.11 | yes (main) | yes | display frame, normal pairs, displays over the Dieudonné–Witt frame, read over `F_σ` |

## Checks

Elaboration (`lake env lean` on `packages/CrystalsAndSyntomicWindowsPartIV/Suggested.lean`, from the
content checkout): exit 0, no messages. The file imports Mathlib modules only.

Dependency check:

    depcheck: 161 roadmaps, 1008 edges, 0 problem(s)

No UPWARD, CYCLE or moved line for this roadmap.

Section check:

    sections: 0 finding(s) against 077d7d351524 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The worker's README scans (`scan_latex`, `scan_layer_ids`, `scan_pr_numbers`, `scan_private_paths`,
`scan_process_residue`, `scan_set_option`, `scan_target_ids`, `scan_tex_residue`, the Lean residue
scans) are clean.

## For the maintainer

- No name that other roadmaps cite changed. Section ids, clause letters and labels are unchanged. The
  *Needs:* line of 2.2 now names CrystalsAndSyntomicWindowsPartII, already a supplier of 1.1 and 3.4,
  so no new edge between roadmaps.
- When the four family suppliers reach main (at the port at the latest), put the signed ids of the
  Dependencies paragraphs on the six *Needs:* lines (1a/C01, 1b/C02).
- `sources.toml`, `metadata.toml`, `additions.json` and `design/plan.json` are unchanged. No source was
  added. The assembly file was read under the existing key `OAI26lib` without changing the manifest.
- Ownership: the tilde module is Tau Ceti's and is cited, not restated. Nothing new is owned here.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §4 (h), the construction and its status | 3.4(h) | same: the status is restored to the filed wording ("this definition is closed"), no hedge |
| §4 (d), the display | 3.4(d) | same statement; one sentence added on Tau Ceti's tilde module (below) |
| §4 (g), the class | 3.4(g) | same; only a Check was corrected |
| §1 (a), bases | 1.1(a) | same; only a Check was corrected |
| §2, the lifted case | 2.2 | same; only its dependency list was completed |
| filed paragraph on statuses ("consulted as text; nothing was built") | Conventions, *Rings and universes* | reworded in present tense |

## Beyond the filed text

- 3.4(d): the reading of `P` as the matrix of the isomorphism `τ M₁ → M` on Tau Ceti's tilde module,
  with `TauCeti.DisplayFrame.Tilde` and `TauCeti.DisplayFrame.tildeBasis` in the *Needs:* line, the
  Scope and the Tau Ceti contracts.
- The witness `T = ℤ_p`, `S = 𝔽_p`, `σ = id` in the Check of 3.4(g), and the `p = 1` case in the Check
  of 1.1(a).

## Doubts about the filed text

- None. The package's doubt on 3.4(h) is settled above: the named development's assembly file at the
  manifest's commit bears the filed status out, read as text.
