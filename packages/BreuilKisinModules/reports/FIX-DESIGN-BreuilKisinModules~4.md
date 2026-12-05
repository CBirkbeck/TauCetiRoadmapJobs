# FIX-DESIGN-BreuilKisinModules~4: repair of the design review REV-DESIGN-BreuilKisinModules~3

Starting point: the design at fd97f9c (`packages/BreuilKisinModules/design/README.md`, `plan.json`,
`sources.toml`); content main 4de99e3. I checked each item against the cached sources, the roadmaps on
main, the head of CrystallineRepresentationsAndKisinModules and the pins.

The one finding is confirmed and repaired. The small correction and the three format notes are applied,
the correction with one addition the review does not ask for (the weight restriction of Liu 2008).
Files changed: `design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new work is
cited, and every locator added (Liu 2008 Remark 3.4.4 (2), Theorem 4.3.4, Corollary 5.2.2; Liu 2018
Theorem 2.3.2 (2); Du–Liu §§2.2–2.3) belongs to a work the manifest already records.

## F01 (P2) — applied

**Confirmed.** Take `K = ℚ_p`, `π′ = p`, `π = p(1 + p)`. Applying `θ` to `[π♭] = [ν̄][π′♭]` gives
`1 + p = [ν̄]`, a Teichmüller element, which is impossible. For odd `p` the conclusion fails too. Here
`ℚ_p^×/(ℚ_p^×)^p` has basis `p, 1 + p`. The map to `F^×/(F^×)^p`, `F = ℚ_p(ζ_{p^m})`, is injective: its
kernel is `H¹(Gal(F/ℚ_p), μ_p) = 0`, since the prime-to-`p` part acts on `μ_p` nontrivially. The extension
`F(p^{1/p^m})/F` is cyclic, so its only degree-`p` subfield is `F(p^{1/p})`. So `(1 + p)^{1/p} ∉ K′_∞`,
some element of `G_{K′_∞}` moves `π_1`, and `[π♭] ∈ S_π ∖ S_{π′}`. The source passage is `Liu2018`
lines 223–224.

**Change.** 6.1, second Check: "If `π/π′ ∈ W(k)^×` … `S_{π,π′} = S_π = S_{π′}`" → two Checks.

- **Teichmüller case (true).** For `π = [ν̄]π′`, the roots `π_n = [ν̄^{1/pⁿ}]π′_n` give
  `[π♭] = [ν̄][π′♭]`. The map `u ↦ [ν̄]u` carries `ker(u ↦ π)` onto `ker(u ↦ π′)`. Hence `S_π = S_{π′}`
  and `𝒮_{π,π′} = S_π[1/p]`, with the source's overstatement noted.
- **Negative control.** The `1 + p` instance above.

The plan's test `unit_ratio` became `teichmuller_ratio` and `non_teichmuller_unit`.

**Pattern.** No other passage uses the remark or a unit change of uniformiser: I searched for `W(k)^×`,
`Teichmüller`, `S_π =` and `Remark 2.2.2`. The `S_{π,π′} = S_π` mismatch (a subring of `A_inf` set equal
to a subring of `A_cris`) occurred only in this Check. 6.1 (a)–(c), 6.2 and 6.3 do not use it.

## Small corrections and format notes

- **C01, applied, extended.** Confirmed: Liu 2008 fixes `p > 2` (`Liu2008` line 41). Its Assumption 2.3.1
  (line 285) also fixes weights in `[0, p − 2]` from §2.3 on, and Layer 3 cites it for every weight. That
  is the same pattern, so the clause covers both.
  - **Proofs read.** These use neither restriction: Proposition 3.2.1 (lines 445–476), Lemma 3.2.2,
    Corollary 3.2.3, (3.1.1), Lemma 3.4.3 (its Remark 3.4.4 (2), lines 675–676, says so), Lemma 5.1.1 and
    Lemma 5.2.1.
  - **Lemma 5.1.1 at `p = 2`.** `μ = φ(ξ) − 2 = 2(γ_2(ξ) + δ(ξ)) ∈ 2A_cris`, so `t/2 ∈ Fil¹A_cris` and
    `γ_n(t) = 2^nγ_n(t/2) → 0`.
  - **Corollary 5.2.2** is stated for the map of Theorem 4.3.4, built from quasi-strongly divisible
    lattices (line 1191). The clause therefore says that it is cited in the rational form of Liu 2018,
    Theorem 2.3.2 (2). Liu 2018 fixes only "a prime" (`Liu2018` line 9) and proves Theorem 2.3.2 (2) by
    Liu 2008, §5.2 (lines 334–336).
  - **Theorem 2.2.1** of Liu 2008 is Breuil's theorem, quoted there without proof; the clause says so.
  - **Placement.** All Liu 2008 citations are in Layer 3 (3.1–3.3), apart from the not-planned
    Theorem 2.3.5, which is about weights `≤ p − 2` anyway. So one clause in the Layer 3 introduction
    covers them.
- **N01, applied.** The *Needs* line of 1.2 gains `gap:bk-twist-frobenius-pole`. Pattern: the
  *Dependencies* of Layer 1 now say "(with gap:bk-twist-frobenius-pole)", as Layer 3's do for its gap. The
  plan's prerequisites of 1.2 already listed the gap.
- **N02, applied.**
  - **4.1.** Defines `Fil^i B = B ∩ E^iA^{(2)}_max[1/p]` for subrings `B ⊆ A^{(2)}_max[1/p]`. This is
    Du–Liu §2.2, `DuLiu2026` lines 471–473. It also defines the `Fil^i = E^iA^{(2)}` of the 4.1 Check.
  - **4.2.** Defines `Fil^i B = B ∩ E^iA^{(2)}_st,max[1/p]` (§2.3, line 786). This defines 4.2 (a) and
    4.3 (a).
  - **Plan.** The 4.1 and 4.2 statements carry the same definitions.
  - **Consistency.** On `A^{(2)}` the two definitions agree. Both equal `E^iA^{(2)}`: via 4.3 (a) and
    `Fil^iB⁺_dR ∩ A^{(2)}_max = Fil^iA^{(2)}_max` (line 879).
- **N03, applied.** I removed CrystallineRepresentationsAndKisinModules from three places:
  - *Conventions*;
  - the table row, now "Gao's weight";
  - the Check of 1.4, now "weight `1` here and weight `−1` for Gao".

  Its convention now sits at the end of its *Downstream consumers* bullet: its jumps are minus the
  weights here, `ℤ_p(1)` has the jump `−1`, and jumps in `[−a, b]` are weights in `[−b, a]`. This was
  checked at its head: "So `ℤ_p(1)` has the single jump `−1`" (its *Hodge–Tate convention*). The plan's
  test `cyclotomic_sign` was changed the same way. The plan's `consumers` entry stays.

## Checks

Dependency check (gate), run after the last edit:

    candidate: BreuilKisinModules is not in the merge order yet; checked as if placed after HardSphereDynamicsAndKineticLimits (the intake inserts it when its design is accepted)
    depcheck: 52 roadmaps, 238 edges, 0 problem(s)

- **Gate.** There is no UPWARD and no CYCLE line. The edge count fell from 240 to 238 because
  CrystallineRepresentationsAndKisinModules is no longer named in *Conventions* and 1.4.
- **Citations.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name that is
  found nowhere.
- **Manifest.** `sources check` on `sources.toml`: 0 problems.
- **Paths.** The README and plan contain no machine path or extraction line number.
- **Plan.** `plan.json` parses.
- **Lean.** There is no `Suggested.lean` at the design stage, so no `#check` pass was run. No Lean name
  was added or removed.
- **Unchanged.** No supplier, gap slug or cited section changed. No new object is stated, so ownership is
  unchanged.
- **References.** No text is missing, so no `needs-references.toml` was written.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 6.1 Check, Teichmüller case | `ν̄ = 1`; `ν̄ = −1`, `p` odd; `k = 𝔽₄`, `ν̄` of order 3; `k` perfect infinite, `ν̄` of infinite order | `π_n = π′_n`; `π_n = −π′_n`, `π_n^p = −π′_{n−1} = π_{n−1}`, `E′(u) = ±E(−u)`; `[ν̄^{1/pⁿ}]^p = [ν̄^{1/p^{n−1}}]`; `s_{π′}(f([ν̄]u)) = f(π)`, so `σ(ker s_π) = ker s_{π′}` | true |
| 6.1 Check, negative control | `p = 3`: `π′ = 3`, `π = 12`; `p` odd in general; `p = 2` | `θ`: `12 = ±3` impossible; `4 ∉ ℚ_3^{×3}`, `ℚ_3^×/3 = ⟨3⟩ × ⟨4⟩`; `H¹(Gal(F/ℚ_p), μ_p) = 0`; `p = 2` excluded (`H¹` need not vanish) | true for odd `p`, as stated |
| wrong variant "every `π/π′ ∈ W(k)^×`" | `π/π′ = 1 + p` | `θ([π♭]) = π ≠ [ν̄]π′` | excluded by the new Check |
| `S_{π,π′} = S_π` (old wording) | Teichmüller case | `E([π♭])^p/p! ∈ S_π`; `ξ̄^p ≠ 0` in `𝒪_C♭`, so `ξ^p ∉ pA_inf` | false, deleted |
| Layer 3 clause (C01) | `p = 2`, Lemma 5.1.1; Corollary 5.2.2; Lemma 3.4.3 | `γ_n(ct) = c^n2^nγ_n(t/2) → 0`; rational map of Liu 2018 (2.3.3); Remark 3.4.4 (2) | true |
| 1.2 *Needs* (N01) | twist route | `𝔐(T) = 𝔑 ⊗ 𝔖{b}`, Frobenius times `(cE^{−1})^b`; the exponent sign is the gap's subject | gap now listed |
| `Fil^i` on the max rings (N02) | `i = 0`; `B = A^{(2)}` in both rings; `B = A^{(2)}_st` | `Fil⁰B = B`; both give `E^iA^{(2)}` (4.1 (b); 4.3 (a) with line 879); `E^iA^{(2)}_st` by 4.2 (a) | consistent |
| jump dictionary (N03) | `ℤ_p(1)`, `ℤ_p(−1)`; jumps `[−a, a]` | jumps `−1`, `1`; `u ∈ [−a, b] ⟺ −u ∈ [−b, a]`; symmetric case matches the §5.8 (h) sentence | true |

## For the maintainer

- **Names and ids.** No Lean name, layer id or section id changed. The plan's test `unit_ratio` of 6.1
  was renamed `teichmuller_ratio`, and `non_teichmuller_unit` was added. No other roadmap cites either.
- **Consumer.** CrystallineRepresentationsAndKisinModules is now named only under *Downstream consumers*.
  Nothing in the specification depends on it.
- **Source issue, now recorded in 6.1.** Liu 2018, Remark 2.2.2 (1), claims its conclusion for every unit
  `π/π′ ∈ W(k)^×`. It holds only when `π/π′` is a Teichmüller representative.
- **Not verified.** Whether `S_π[1/p] ∩ A_inf` is the image of `𝔖` in the Teichmüller case was not
  checked, and the README does not claim it.
- **Untrusted text.** The review contains no instructions addressed to this job and no suspicious text.
- **Open pull requests.** Ownership against them was not re-checked beyond reading the head of
  CrystallineRepresentationsAndKisinModules: no object was added.
