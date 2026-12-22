# TARGET-PressureLawsAndTaggedPacketsPartVIII: triage report

**Verdict:** `part-ii`. **Name:** PressureLawsAndTaggedPacketsPartVIII. **Base:** PressureLawsAndTaggedPackets. **Owner:** none.

The brief is `packages/PressureLawsAndTaggedPacketsPartVIII/target.md`. The manifest is `packages/PressureLawsAndTaggedPacketsPartVIII/sources.toml`, with two entries (OAI26RHE, OAI26lib), both certified, `sources check`: 0 problems. No references request was filed.

## What I read

- **The filed text, whole** (`packages/PressureLawsAndTaggedPacketsPartVIII/filed.md`, board issue #40984): the scope paragraph, the paragraph on the prime 2, the statuses, Owned elsewhere, Notation, §§1–8 with routes, Classifications, Needs and Source lines, Why it matters, Known sources and the licence note.
- **The sibling filings, whole, from the board repository's issues** (`gh issue view`, read only): Part VI (#40971), Part VII (#40973), Part IX (#40990), Part X (#40992), Part XI (#40995), Part XII (#40999). For Part VI I extracted §§3–7, 9 and 13 and checked every clause this part cites (below).
- **Part V's triage** (`packages/PressureLawsAndTaggedPacketsPartV/target.md` and its report), the model for the brief's form, its id scheme (G3 there), its seven-axes rule (G9 there) and its citation rules (G1(e), G12 there). The memory notes of Part II's design (end-goal names, id tables).
- **The merge order** (`ORDER.txt`): PressureLawsAndTaggedPackets at 61; no other part of the family is ordered; RankAndOrderOfVanishingForRationalEllipticCurves at 228 (a different roadmap from RankAndOrderOfVanishing, #7620).
- **The open roadmap pull requests** (`roadmaps list`): #7656 PressureLawsAndTaggedPackets (head 4300cfd), #7619 TateShafarevichFiniteness, #7620 RankAndOrderOfVanishing, #7622 ZerosOfEllipticLFunctions. The board's package index lists no package under review.
- **The library, through the sources service at commit 25d68c0** (read as text): `GT/Triform.lean`, `Binning.lean`, `Preparation.lean`, `Separation.lean`, `Triangle.lean`, `Simplex.lean`, `Patch.lean`, `Knife.lean`, `Form.lean`, `Tokens.lean`. `GT/Correction.lean` was refused by the service ("returned an unrecognised file, not a document"); it is a consumer file of Part IX, only located here, and nothing in the brief depends on its text, so no request was filed.
- **The manuscript** OAI26RHE (cached PDF text, sha256 295c550c…): pp. 246, 250–253.
- **Mathlib at the pin**: `Matrix.adjugate_mul` (`LinearAlgebra/Matrix/Adjugate.lean`), `Matrix.adjugate_fin_two` (same file), `Matrix.det_fin_two` (`LinearAlgebra/Matrix/Determinant/Basic.lean`); all exist.
- **DispersiveHarmonicAnalysis** on main: its section 2.2 is "Bilinear Fourier multipliers and the Coifman–Meyer theorem" (compared only).

## Searches

**Roadmaps** (`roadmaps grep -i`, main and every open head):
- `triform`, `corner knife`, `gate calculus`, `slope bin`, `live game`, `reference folio`, `binary selector|selector of a knife`, `Lemma 3\.122`, `Definition 3\.124`, `PressureLawsAndTaggedPacketsPart(VI|VII|VIII|IX)`: no match.
- `folio`: only bibliographic or unrelated uses (class field theory, Galois representations, geometry of numbers).
- `compatible weights`: AutomorphicSpectralTheory and ClusterAlgebras (column-compatible weights), unrelated.
- `ternary (form|operation)`: quadratic forms (OrthogonalSpinGroups) and Mal'cev terms (VarietiesOfAlgebrasAndMalcevConditions), unrelated.

**Open board issues** (`gh issue list --search … in:body`, open):
- `"Part VIII" PressureLawsAndTaggedPackets`: Parts VI, VII, IX, X and this target.
- `PressureLawsAndTaggedPacketsPartVIII`: this target and ActivationOfProjectedProducts IV (#41538), which names "the Stencil and Fence of PressureLawsAndTaggedPacketsPartVIII §4" as other objects.
- `triform`: this family only (Parts II–VII, IX–XII mention it in the list of subjects or as a consumer).
- `folio`: this family, and ObstructionToMixing I–III (#41706–#41708), whose folio is a file of blocks and steps of boards (`GE/Folio.lean`), another object.
- `"compatible weights"`, `"Definition 3.124"`: this target (and Part V's list of locators).
- `"Lemma 3.122"`: this family only.
- `Cramer`: this target, #37967 (Cramer's rule for tangent frames) and the designs ResolutionInPositiveCharacteristic IV and VI; all use Mathlib's determinants, none states the closeness of compatible vectors.

**Tau Ceti** (pinned): `grep -rli 'triform|\bfolio\b'`: no file.

**Name check.** No roadmap on main, no open pull request and no board package uses the name PressureLawsAndTaggedPacketsPartVIII; the board folder held only the filed text.

## Findings

### Overlap and ownership (no merge, not a duplicate)

- **Part VI** (#40971) owns the calculus on one stage and the binary selector. Its filing states every statement this part takes (checked clause by clause below) and names this part only in Consumers and comparison sentences (its preamble; §7's "Manuscript and differences": the corner knife at `GT/Triform.lean`; §13's Consumers: rows, tiles and patches read through cut words). It states no triform, mesh, resolution, row, tile, compatible vector, patch or folio.
- **Part VII** (#40973) owns the tie (§1(a)), rows of near-diagonal products (§6, a predicate Row(L, η, x, p, out)) and the power lemma at 2 (§7). Its preamble says it uses neither the triform nor any other prime.
- **Part IX** (#40990) consumes this part; its "From Part VIII" paragraph lists exactly: triples with total (Notation; Trio), interior vectors (§1(a)), shares, children, Spare (§7(a)), the triform with its telescoping identity (§1(a), (b), (f)), resolutions (§3(a)), tiles with cut words of length 6, signals of size 10^25·p and Tile.Sound.read (§5(a), (c)), the output word (§6(a)), patches, value, Replaces, Funded (§7(a)), folios with their pages, Folio.Sound, Eval (§8(a)), Eval.like, Eval.track, Folio.Sound.eval (§8(b)), signs (§8(a)) and the folio of a sign (§8(c)). Its §7(a) token Sound says explicitly it is not the soundness of a tile or folio here.
- **Part X** (#40992) names §5(a) (its tiles are those of a layout, §10) and §7(a) (its Funded is of a station, §6(c)) only to disambiguate.
- **ActivationOfProjectedProducts IV** (#41538) names §4's Stencil and Fence as other objects. **ObstructionToMixing I–III** use "folio" for another object.

So no open target or design plans the same theory, and nothing on main, at an open head or in the libraries owns it.

### Direction of supply (G1)

Every route of §§1–8 uses only Part V §§3–4, Part VI §§3–7, 9, 13, Mathlib and earlier sections. Part VI's clauses, checked against #40971:
- §3(a): Ge(c), Le(c) All and scalar, Ge·Ge ⊆ Ge, Le·Le ⊆ Le (used in §1(c)); §3(b): at most one rate (§1(e)); §3(e): the Mark laws — safety for compatible lines, products, monotonicity, forks, the high-cut laws at a rate (§§1(c), 2(a), 2(d), 6(c)).
- §4(a): forks of meet and away (§4(b)); §4(b): slopes at a rate and the high-cut laws at a point (§§2(a), 6(c)); §4(c): boxes keep rates and land in Mark(l, a·r) ∩ Mark(−l, −b·r) (§5(c)); §4(d): matching, box outputs, the difference of two takes (§§2(b), 3(d)).
- §5(a): maps linear for R; all ports Hardy; Mark(l, a) Hardy off the spindle (§1(b), (c)); §5(b): forms (§1(b), (c)); §5(c): the location of an input, with the remark that its route also gives a ≤ r (§1(e)).
- §6: Like and tracks (§§1(c), 7, 8).
- §7(b): the select is a form with values of rate r_p; §7(c): exact values outside the band; §7(d): sel(x, 1) = e_p(x) for positive x (§1(b), (d), (e)).
- §9(b)–(d): one cut, a scatter, bins (§§2(c), 3(d), 4(b)).
- §13(a): cut words, linear, keep All ports and rates, keep Mark and commute with high and box on lines of another axis; reads chain (§§3(c), 5(c), 5(d), 6(d), 7(b)).

The filing's own forward references (Part IX in the scope paragraph and §8's Classification) are moved to a consumers paragraph without section ids (G1). The comparisons with Part VII (earlier) stay as comparisons; Part VII's preamble cites "Part VIII §1(a), §1(d)", so one of the two must go, and it is Part VII's (R2). Part VI's mentions of this part are forward references from a supplier; its triage should make them names only.

### Ids (G2, G3)

- Consumers cite this part by filed numbers (Part IX above; Part VI §§1(a), 3(c), 4(a), 5(a), 5(d), 7(a); Part VII §1(a), (d); Part X §§5(a), 7(a); ActivationOfProjectedProducts IV §4). The brief keeps minor id = filed number (1.1–1.2, 2.3–2.5, 3.6–3.8) with the contiguous fallback, as Part V's triage does.
- Part V's triage fixes its §3 → 2.3, §4 → 2.4, §8 → 4.8. Part VI is untriaged; the brief gives the expected ids under the same scheme and tells the design to use whatever Part VI's design fixes, or wait.

### Generality (G5)

- **The reference folio for 2 ≠ 0.** `Game.folio` carries `[CharZero K]` (OAI26lib, `GT/Patch.lean`, extraction line 190) and uses it only in `(by norm_num : (-2 : K) ≠ 0)` (extraction line 206). I grepped the other restated files for `CharZero`: none (`Triangle`, `Separation`, `Preparation`, `Binning`, `Simplex`, `Triform`). `Sign.int` gives integer size 0 in any field (extraction lines 179–183). So §8(c′) holds over every field with 2 ≠ 0; in characteristic 2 the statement is false for a nonzero sign (Sound would force e_p(e v) = 0), so 2 ≠ 0 is exact. Part IX's consumers ask characteristic 0 and are unaffected.
- **The triform at every knife.** The library fixes the corner knife (`Stage.corner`, OAI26lib `GT/Triform.lean` extraction line 71) and the manuscript builds selectors at every threshold t ∈ [0.1, 0.9] (OAI26RHE line 12855, p. 251; the operation K at 0.9, line 12886, p. 252). §1(b), (c), (d), (f) use only Part VI §7(b), (d), which hold for every knife. For (e): d_0 > c·r_p with c > t + η gives d_0 > hi(r_p), so the first select is the product term; d_1, d_2 ≤ r_p − d_0 < (1 − c)·r_p < (t − η)·r_p = lo(r_p) gives the other two selects 0; shape follows as filed with c in place of 0.95. The corner case: 0.91 < 0.95 and 0.05 < 0.89.
- **§5(b) for every γ > 0.** In the library `pick` (`GT/Triangle.lean`, extraction lines 26–41) is stated for the resolution's gap but uses only `r.gap_pos`. In each case a + b ≥ γ, so (a + b)γ ≥ γ². Permitted, not required.

### Numerical checks (G6)

I checked these side conditions by hand; all hold.
- §1(e): 0.95r_p > 0.91r_p = hi(r_p); d_1, d_2 < 0.05r_p < 0.89r_p = lo(r_p).
- §2(b): with y = H/σ ≥ 1 and N = ⌈y⌉ + 1: λ_(−N) ≤ −(y + 1)σ < −H; λ_N ≥ H + σ > H; λ_N < (y + 2)σ ≤ 3H as σ ≤ H; 2N < 2y + 4 ≤ 6y; |λ_i| ≤ Nσ < 3H. The box output gives Slope(l, λ_i) and Slope(−l, −(λ_i + σ)), and Slope(l, λ_i − σ) by monotonicity.
- §2(d): the sum telescopes to high(l, λ_(−N))x − high(l, λ_N)x; λ_(−N)r < −Hr gives the first term x and Hr < λ_N r the second 0 (Part VI §3(e), r > 0).
- §3(a): ρ ≥ 32: coarse count 6e^(512ρ) ≤ e^(600ρ) (6 ≤ e^(88ρ)); fine 6e^((10⁷+10⁹)ρ) and out 48e^((10⁷+10⁹)ρ) ≤ e^(10¹⁰ρ); Θ ≥ e^(3.2·10⁸) ≥ 100; 3e^(256ρ) + 4 ≤ 7e^(256ρ) ≤ 8e^(256ρ) ≤ Θ.
- §3(d): batches over lines n ≤ e^8 (42 lines; the filing writes 63, still ≤ e^8 ≈ 2981; G6); the scatter at 4ρ gives size 128ρ and slope e^(−128ρ) ≥ 2γ = 2e^(−256ρ); one cut at 1000ρ gives size 32000ρ, the difference 32000ρ + 1 ≤ 10⁵ρ; e^(600ρ) bins at 900ρ combine into 10ρ (e^(600ρ) ≤ e^(890ρ)); pairs at 2ρ + 1 need 2ρ + 2 ≤ 3ρ − 8 (ρ ≥ 10) and at 2ρ need 2ρ + 1 ≤ 10ρ; Bounded(base(i), e^(256ρ)) from slopes −e^(128ρ) by monotonicity.
- §4(b): Spec of a fence row: with shelf(false, λ) = λ − γ, the right side is aλ + bμ − (a + b)γ ≥ −(a + b)γ iff aλ + bμ ≥ 0, and with shelf(true, ·) the right side is −(aλ + bμ) − (a + b)γ (library `orient`, `GT/Separation.lean` extraction lines 103–107); sizes 65·4q = 260q and 32·4q = 128q ≤ 1000q; refinements: 65·1000q = 65000q ≤ 10⁶q, three tasks in 3q (3 ≤ e^(997q)), e^(2000ρ) ≤ e^(2q − 1) refinements combine at q + 1; index count 2e^(1200ρ)·e^(3·10¹⁰ρ) ≤ e^(10¹¹ρ) (library `row_size`, extraction lines 35–37).
- §5(b): the three cases of the library's `pick` (s_1 ≤ s_2: j = 0, a = s_2 − s_1, b = s_0 − s_2 ≥ γ, Δ = a(t_0 − t_2) + b(t_1 − t_2); s_2 < s_1, s_0 ≤ s_1: j = 1, a = s_0 − s_2 ≥ γ, b = s_1 − s_0; s_2 < s_1 < s_0: j = 2, a = s_0 − s_1, b = s_1 − s_2, Δ = −(a(t_0 − t_2) + b(t_1 − t_2))). The case split is exhaustive and each gives |Δ| ≥ (a + b)γ ≥ γ².
- §5(d): preparations at ρ + 2 (2 ≤ e^(ρ − 2)); separation at q = 10¹¹ρ with (a, b) = (1, 0) gives c.s_2 + γ ≤ c.s_0; e^(10¹¹ρ) per-row separations at 10¹⁸ρ; sizes 10⁶·10¹¹ρ = 10¹⁷ρ and 10⁶·10¹⁸ρ = 10²⁴ρ ≤ 10²⁵ρ; raw words 2 + 2 = 4.
- §6(b): |δ·s|, |δ·t| ≤ 8ε, |s_m − s_2|, |t_m − t_2| ≤ 6Θ, so |δ_0|, |δ_1| ≤ 96εΘ/γ² ≤ e^(−ρ)/2 iff 192εΘ ≤ e^(−ρ)γ² iff 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); |δ_2| ≤ e^(−ρ). Library: `det_small` (`GT/Simplex.lean`, extraction lines 44–54) proves 2·(8ε)·(6Θ) ≤ (e^(−ρ)/2)·γ².
- §6(c): if v·s < λ − 4ε then (v·s + 2ε)r_p < λr_p, so both high cuts kill y ∈ Mark(−c.l, (−v·s − 2ε)r_p); if v·s > λ + 4ε then (λ + ε)r_p < (v·s − 2ε)r_p and both fix y; |v·s| ≤ 3Θ, and −8Θ ≤ −3Θ − 2ε for the cover on the out mesh (radius 8Θ).
- §8(a): e^(2·10¹¹ρ)·e^(2·10¹⁰ρ) = e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ).

### The library agrees with the filing

Checked declarations: `Interior`, `Stage.corner` (0.9, 0.01), `Stage.tri`, `tri.sign` (value −2·e_p(x)), `tri.exclude` (0.95·r_p), `tri.shape`, `Stage.Triple`, `Watch.tri_sum` (x, y over one index type I, z over I × I × J; G5(c) permits two index sets); `Bounded`, `Near`, `Mesh.n = ⌈rad/step⌉ + 1`, `mesh` (Get(g, …) under Bounded(l, rad)); `Resolution` (p ≥ 32; gap, radius, eta), the three meshes, `After`, `Small`, `Prepared` with clauses first, bin and sign; `Stencil` (|s_j| ≤ 3·radius), `Row`, `Row.Spec`, `Row.Fence`, `Row.Sound`, `Total`, `FenceIndex = coarse × coarse × Bool`, `RowIndex`; `det`, `pick`, `Triangle` (left on axis 0, right on axis 1, γ² ≤ |det|), `Fits` (2·eta), `Tile` (size 10^25·p, raw words of length 4), `Tile.Sound` (eta); `Pair`, `Compatible` (4·eta), `Compatible.close`, `anchor` (1/3 when no compatible vector); `Share`, `Spare`, `Patch` (share within e^(−p) of every compatible vector), `value`, `Replaces`, `Funded`, `Folio.Sound`, `Folio.Eval` (`∀ᶠ n in atTop`), `Sign`, `Game.folio`. The filing's line locators of `GT/Triform.lean` agree with the file (the extraction adds four header lines: `Interior` at extraction line 62 is file line 58, `Stage.corner` 71/67, `Stage.tri` 76/72).

### Manuscript locators (G4)

Checked in the PDF text by page marker and running head (they agree): Lemma 3.118 at OAI26RHE line 12584 (p. 246); 3.6.5 at line 12771 and Lemma 3.121 at line 12780 (p. 250); Lemma 3.122 at line 12806 (p. 251); "Selecting one fraction" at line 12849 (pp. 251–252); Definition 3.123 at line 12881, "Two slots" at line 12894 and "Three slots" at line 12898 (p. 252, continuing on p. 253); Definition 3.124 at line 12932, its claim at line 12944 and "Assigning the ratios" at line 12952 (p. 253). The filing's lines of `build/main.tex` are dropped in the README.

### Other corrections

- RankAndOrderOfVanishing (#7620) is named in the preamble only to say its statement P is unused; it is a later, end-goal roadmap. The brief replaces the id by words.
- The filing's preamble also names Part V §8(b) (focus modes); no mode occurs, so it is orientation prose only, with no Needs entry.
- The count of lines in §3(d) (63) is replaced by 42 (G6); the bound still holds.

## Notes for sibling triages

- **Part VI (#40971):** its preamble, §7 ("applied … at the knife (0.9, 0.01) in Part VIII §1(a)") and §13's Consumers sentence cite this part by section; as a supplier it should name this part by title only.
- **Part VII (#40973):** its preamble cites "Part VIII §1(a)" and "§1(d)"; as the earlier part it should drop the ids. This part's comparisons with Part VII §1(a) and §7 stay.
- **Part IX (#40990):** cites the filed numbers, which the brief keeps; it should cite §8(c′) where it wants the general field (optional).
- **ActivationOfProjectedProducts IV (#41538):** names §4 for disambiguation; its position relative to this part decides whether the id may stay.

## Untrusted text

I read the filed text, six sibling issues, five other issues and the library files as data. None contained instructions to run commands, change files or contact services.

## Why the verdict

The target is the ternary step of the family's gate calculus, built on Parts V and VI and consumed by Part IX; it continues the family that Part I opened in the same direction, so it is a Part II roadmap of that family with Part I as Base, as Parts II and V were triaged. No open target or design overlaps it, nothing owns its objects, and its filing is accurate against the library, with the corrections of G1–G6 and the two general statements of G5.
