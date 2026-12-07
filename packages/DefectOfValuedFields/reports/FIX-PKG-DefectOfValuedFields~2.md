# FIX-PKG-DefectOfValuedFields~2

One review (`REV-PKG-DefectOfValuedFields`), one finding (F01, P1), three small corrections (C01–C03) and
two format notes (N01–N02). All applied; none disputed.

## F01 (P1) — applied

The finding is right. Verified on the counterexample and against KR23 Lemma 2.1 (KR23 line 462: `Σ⁺ = H⁻`
iff `−Σ = {α > H}` *and* `vK/H` has no smallest positive element) and the proof of KR23 Proposition 3.9
(KR23 lines 1106–1114, which treats `v(ϑ − K) = vK^{≤0} ∖ H` with a smallest positive element of `vK/H`
as dependent). The old justification ("an element of `Γ̃_K` below `H` has a multiple in `Γ_K` below `H`")
goes the wrong way for negative elements.

Recomputed counterexample: `k = 𝔽_p(t, sᵖ)` (`t`-adic `v̄`), `K = k((π))`, `v` the composite, `Γ_K = ℤ ×ₗ ℤ`,
`ϑᵖ − ϑ = sᵖ/πᵖ`. `ϑ′ = πϑ` satisfies `ϑ′ᵖ − π^{p−1}ϑ′ = sᵖ`, residue `s`; `k(s)/k` is purely inseparable,
of degree `p` and immediate for `v̄`, since `s ∈ 𝔽_p((t)) = k̂`. For `c ∈ K`: if `w(c) < −1` then
`v(ϑ − c) = v(c)`, which takes every value with `m < −1`; if `w(c) ≥ −1` then `v(ϑ − c) = (−1, v̄(s − d))`,
which takes every `(−1, n)`. So `v(ϑ − K) = {m ≤ −1}`. Also `(ϑ′ − s)ᵖ = π^{p−1}ϑ′`, so `w(ϑ − s/π) = −1/p > −1`,
and the extension is dependent. `Γ_K/H ≅ ℤ`, with `H = {0} × ℤ`.

Changes:
- README §5.2: "the set of elements of `Γ_K` below a proper convex subgroup `H`" → "… below a proper
  convex subgroup `H` such that `Γ_K/H` has no least positive element". The justification is replaced
  by both directions (cited to KR23 Lemma 2.1). Sufficiency uses halving in `Γ_K/H`. Necessity:
  `−γ/2` lies strictly between `v(ϑ − K)` and `H⁻`. For the height-one form, the README now says why
  the clause holds automatically: `v(ϑ − K)` has no largest element.
- README §5.2: new Check with the counterexample (prose). §5.6 is added to the *Needs:* line, marked
  "used by the Checks only".
- `Suggested.lean`, `not_isDependentArtinSchreier_iff`: the conjunct
  `∀ α, (∀ h ∈ H, α < h) → ∃ β, (∀ h ∈ H, β < h) ∧ ∀ h ∈ H, α < β * h` is added. This is the
  multiplicative form of "no least positive element", the same conjunct as `HasIndependentDefect`.
  The theorem docstring and the module-docstring bullet now state the clause.

Other places checked: the Summary ("its distance is the lower edge of a proper convex subgroup") and
§5.6 ("`dist E = H⁻`") use the cut form, which is correct as written. `HasIndependentDefect` (§5.6)
already has the clause. No other place states the set form.

## C01 (small correction) — applied

Confirmed: the text read is arXiv math/0201175v3, the sixth release (GR03 lines 5–8). There the
valuative characterization is Theorem 6.6.11(iv) (GR03 line 8952). KR23 cites the printed book as
Theorem 6.6.12(vi) (KR23 line 164).

Changes:
- The References entry [GR03] now says that the arXiv numbering is used and gives that example.
- The `GR03` manifest entry gets a `version_note` saying the same. It also says that the numbering of
  §6.3 in the print volume was not compared.

## C02 (small correction) — applied

Confirmed at CN line 291: Proposition 3.3(ii) states that `ε = (Γ : Δ)` exactly when `Δ_{≥0}` has finite
index in `Γ_{≥0}`. The §0.2 bullet stated the counting reformulation under this locator.

Changes in §0.2:
- The first bullet now carries the locator of Proposition 3.3(i) (`1 ≤ ε ≤ e`). It keeps the counting
  remark: the `γ` counted by `ε` lie in distinct classes. §10.1's route uses that remark.
- A new bullet states CN's equivalence with locator 3.3(ii): `(Γ_L)_{≥0} = ⋃ᵢ (γᵢ + (Γ_K)_{≥0})`.

## C03 (small correction) — applied, and the same pattern repaired elsewhere

Each section's Check references were compared mechanically with its *Needs:* line. Five sections have
Checks that use a later section without listing or marking it. Each *Needs:* line now ends with
"(used by the Checks only)":
- §2.2 → §2.3;
- §3.3 → §5.6 and AxKochenErshov §3.5;
- §5.2 → §5.6;
- §5.3 → §5.4;
- §5.4 → §§3.5, 8.2 and LocalFieldsRamificationPartII §2.8.

The Dependencies of Layers 3 and 5 also gained one sentence each naming the Check-only references
that leave the layer. None of these creates a cycle: §2.3, §5.4, §5.6 and §8.2 do not need the
section whose Check cites them.

Left unchanged: the comparison Checks of §7.3 (AdicCoefficientsAndComparisonsPartII, listed under
"Comparisons only") and §8.1 (ClassicalAdicEtaleCohomology §5.3, in Layer 8's Dependencies). The
reference of §9.2 to §9.1 points backwards.

## N01 (format note) — applied

§8.2: "(K10b §4, Propositions 4.5, 4.6, 4.12, 4.13, with §5.1)" → "(K10b §4, Propositions 4.5, 4.6,
4.12, 4.13), with §5.1".

## N02 (format note) — applied

In the `version_note` of the `Kbook` manifest entry, "the design gives its proof route" → "the
roadmap gives its proof route".

## Adversarial pass (changed or added statements)

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 set form with clause (`not_isDependentArtinSchreier_iff`) | perfect hull of `k(t)`, `ϑᵖ − ϑ = 1/t` | `v(ϑ − cₙ) = −1/p^{n+1}`, `v(ϑ − K) = ℤ[1/p]^{<0}`, `H = 0`, `ℤ[1/p]` has no least positive element: right side true; `K` perfect, so no `η`: independent | holds | — |
| same | F01 example, `Γ_K = ℤ ×ₗ ℤ` | `v(ϑ − K) = {m ≤ −1}` (below `H = 0×ℤ`); `Γ_K/H ≅ ℤ`, least positive `(1,0)+H`: right side false; `w(ϑ − s/π) = −1/p > −1`: dependent | holds (both false); fails without the clause | clause added, Check added |
| same, multiplicative orientation | `Γ_K/H ≅ ℤ` generated by `g < 1` (additively `(1,0)+H`) | `α = g` (`α < H`): any `β < H` has `βH ≤ gH`, so `α < β·h` for all `h` fails; conjunct false, as required | holds | — |
| same | trivial valuation | `f(K(ϑ)/K) = p ≠ 1`, so `himm` cannot hold: vacuous; `Γ_K = 1` has no proper convex subgroup | holds (vacuous) | — |
| same | height one, `Γ_K = ℤ` | an initial segment of `ℤ` that is nonempty, bounded by `0` and has no maximum does not exist, so there is no Artin–Schreier defect extension: vacuous | holds | — |
| §5.2 height-one form | `Γ_K = ℤ[1/p]`; `Γ_K = ℤ` | `v(ϑ − K) = Γ_K^{<0}` has no maximum ⇒ no least positive `γ` (else `−γ` would be the maximum); `ℤ` excluded as above | holds | sentence explains why |
| §5.2 sufficiency step | `Γ_K = ℤ[1/2]`, `H = 0`, `x = −1/3 ∈ Γ̃_K` | `n = 3`, `nx = −1 ∈ Γ_K`; halving gives `β = 1/4`, `nβ = 3/4 < 1`, `α = −1/4`, `nα = −3/4 > −1`, so `x = −1/3 < −1/4 = α` | holds | — |
| §5.2 necessity step | F01 example | `γ = (1,0)`, `−γ/2 = (−1/2, 0)`: above `{m ≤ −1}`, below `0×ℚ` | holds | — |
| §0.2 CN 3.3(ii) | `ℤ ⊆ ½ℤ`; `ℤ×ₗℤ ⊆ ½ℤ×ₗℤ`; `ℤ[1/2] ⊆ ℤ[1/2] + ⅓ℤ`; `Γ = Γ′` | `{0, ½} + ℤ_{≥0}` covers: `ε = e = 2`; the elements `(½, −n)` for all `n` need infinitely many `γᵢ`: `ε = 1 < 2`; class of `⅓` has nonnegative elements accumulating at `0` but not reaching it, so it is not finitely covered: `ε = 1 < 3`; `n = 1`, `γ₁ = 0`: `ε = e = 1` | holds | new bullet |
| §0.2 counting remark | `ℤ×ₗℤ ⊆ ½ℤ×ₗℤ` | only `(0,0)` counted; class of `(½, 0)` has no representative in `[0, (0,1))`: `ε = 1 < 2` | holds | locator moved to 3.3(i) |

## Checks run

- **Elaboration.** `lake env lean packages/DefectOfValuedFields/Suggested.lean`, run from the content
  repository: 14 warnings, all `declaration uses sorry` (lines 137, 190, 198, 225, 245, 270, 307, 332,
  341, 351, 383, 409, 424, 435). No error.
- **`#check @name`.** I ran this on a scratch copy holding `#check @…` for all 35 declarations and elaborated it
  once: all 35 elaborate with no error. Only `not_isDependentArtinSchreier_iff` changed type: it gained
  the conjunct `(∀ (α : ↥(baseValueGroup K U)), (∀ h ∈ H, α < h) → ∃ β, (∀ h ∈ H, β < h) ∧ ∀ h ∈ H,
  α < β * h)`. All its binders are in its own signature (the file has no `variable`). It matches the
  README statement.
- **Dependency direction** (`gate --depcheck … --movable`):

      depcheck: 50 roadmaps, 252 edges, 0 problem(s)

  No UPWARD or CYCLE line.
- **Full gate on a scratch copy** of the three package files:
  `set_option=0 blob=0 latex=0 tex=0 … readme-ids-missing=0 … layer-ids=0 target-ids=0 depcheck=0
  metadata=0 stray-files=0 git=1 source-material=0 FAIL`. The only failure is `git` ("not a git
  repository"), which is an artefact of the scratch copy.
- No code spans are wrapped across lines. No line of `Suggested.lean` is longer than 100 characters.

## Notes for the maintainer

- `not_isDependentArtinSchreier_iff` keeps its name, and its statement is now stronger on the right.
  `roadmaps grep` finds no citation of it on main or in any open roadmap pull request.
- Ownership: no new construction was introduced. The repair restates this roadmap's own target.
- Sources: no new source and no `needs-references.toml` request. The README now cites KR23 Lemma 2.1
  in §5.2, so the `KR23` manifest locator `Lemmas 2.2-2.5` became `Lemmas 2.1-2.5`. The lemma was
  read at its locator (KR23 line 462).
- `design/plan.json`: unchanged (no supplier gap is needed).
