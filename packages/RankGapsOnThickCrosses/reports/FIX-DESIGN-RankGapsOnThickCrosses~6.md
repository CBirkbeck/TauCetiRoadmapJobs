# FIX-DESIGN-RankGapsOnThickCrosses~6

Repair of the design (round 6) against the review REV-DESIGN-RankGapsOnThickCrosses~5: one finding
(F01), one small correction (C01), no format notes. The review's adversarial table and its
downstream-use paragraph call the finding R01; it is F01 below. Files changed:
`packages/RankGapsOnThickCrosses/design/README.md` and
`packages/RankGapsOnThickCrosses/design/plan.json`. `sources.toml` is unchanged: no new work is
cited, and the tilt definition was checked in a file covered by the existing `OAI26lib` entry.

## F01 (P2) — applied

The finding is right. §1.3 defined a tilt "on a flag" and required "`T` fixes every marked point".
But §1.2 defines the marked points `p_β` only for a panel: they are the images of the closed point of
`Spec k` under the split sections. A general flag has no base, no split sections and no `d`, so the
condition meant nothing there. The general-flag reading is used in §1.3's point-flag Checks and in
§1.4(i). The formal source states tilts on a panel only (OAI26lib `SurfaceFlags/Board.lean`,
`Panel.Tilt`, field `fix_point`, at revision 25d68c0; extraction line 43). It reads the fixing
condition on underlying points (`hom (P.point b) = P.point b`).

Old → new (§1.3): the bullet "`T` fixes every marked point" is removed from the list. After the list
comes the new paragraph "On a panel a tilt must moreover fix the marked points: `T(p_β) = p_β` as
points of `X` for every `β ∈ Mark_d`. A general flag has no marked points … subject to the two
conditions above alone."

Two Checks added to §1.3:

- translation `t ↦ t + 1` on the `𝔽₃`-line flag, which is the review's instance: a tilt of scale 1
  that moves every rational point;
- an involution of a degree-4 conic panel on `ℙ²` that meets every other tilt condition and fixes no
  marked point. This separates the panel definition from the plausible wrong variant that drops the
  condition.

plan.json target 1.3: statement, hypotheses and the two tests changed to match.

Pattern repaired at three more places:

- "over `k`" (§1.3) also presupposed data that a general flag lacks, namely `π`. It now reads "For a
  structure morphism `π : X → Spec k`, `T` is over `k` if `π ∘ T = π`" (plan.json likewise).
- §6.4 used marked points with no panel in its statement. It now opens "On a panel over `k`"
  (plan.json 6.4: statement and hypothesis "a panel over a field k"). Its *Needs:* already cites
  §1.2, and its route uses nothing from a board.
- The §1.4(i) route now says that Frobenius, being the identity on points, fixes the marked points
  on a panel. §1.4(ii)'s route already said this. §§2.8(ii), 3.3, 6.1–6.3 and 7.1–7.2 use tilts only
  on panels or boards, where the condition applies as before.

## Small corrections

C01 applied. In §5.1's route, "(Mathlib: a matrix over a field has rank at most one iff its 2 × 2
minors vanish)" becomes "(a matrix over a field has rank at most one iff its `2 × 2` minors vanish:
Tau Ceti `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` with `p = 1`)".

- §5.1 *Needs:* adds Tau Ceti `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.
- `## Exact supplier contracts` / From Tau Ceti gains the entry
  `TauCeti/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.
- plan.json 5.1 gains the prerequisite `tauceti:Matrix.rank_le_iff_forall_det_submatrix_eq_zero`.

Checked at the pin: `TauCeti/LinearAlgebra/Matrix/Rank.lean` line 330, in `namespace Matrix` (lines
125–1031). Its statement: `[Field K] [Finite m] [Finite n] {A : Matrix m n K} {p : ℕ}` gives
`A.rank ≤ p ↔ ∀ (r : Fin (p + 1) ↪ m) (c : Fin (p + 1) ↪ n), (A.submatrix r c).det = 0`. Mathlib's
`Mathlib/LinearAlgebra/Matrix/Rank.lean` at the pin has no minor criterion: grep for `det_submatrix`
there returns nothing.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.3 tilt on a general flag (no point condition) | `𝔸¹ = Spec 𝔽₃[t]`, `x = 0`, `y = 1`, `w = 0`, marks 0, `T(t) = t + 1`, `φ_x = φ = id` | `T^*x = 0 = x¹`, `T^*y = 1 = y`, `T^*w = 0 = w`, `T^*z = 1 = z`; automorphism, rank `1 = 1²`; `T(0) = 1`, `T(1) = 2`, `T(2) = 0` | tilt of scale 1 that moves all three rational points | new Check |
| same, claim "moves every closed point" (rejected wording) | closed point `t³ − t − 1` | `(t+1)³ − (t+1) − 1 = t³ − t − 1` in `𝔽₃[t]` | this closed point is fixed, so the Check says "rational points" | wording |
| §1.3 panel condition not implied by the others | `ℙ²/𝔽̄_p`, `p` odd, `x = Y² − XZ`, `y = X² − Z²`, `w = X² + Z²`, `H_x = H = O(2)` | common zeros: `y = w = 0` gives `2X² = 0`, so `X = Z = 0`, then `x = Y² = 0`: none. On `D`, `(s : t) ↦ (s² : st : t²)`, `y = s⁴ − t⁴`, `w = s⁴ + t⁴`, so `[y : w]` has degree 4. Marked points `u = t/s`: `u⁴ = 1` (4 points), `u⁴ = −1` (4 points), distinct as `p` odd. `X = s² ≠ 0` at all eight, and `z = 2X²`, so all lie in `U_z ≅ 𝔸²` | a panel of degree 4 (`π` projective, `O(2)` ample, `ℙ²` and the smooth conic integral, dimensions 2 and 1, `x ≠ 0`) | new Check |
| same, involution `g = diag(1, −1, 1)` | as above | `g^*x = (−Y)² − XZ = x`, `g^*y = y`, `g^*w = w`, `g^*z = z`; rank 1; on `D`, `(s : t) ↦ (s : −t)`, so `u ↦ −u`; a fixed `u` would need `u = 0`, but `u⁴ = ±1` | meets every other condition and fixes no marked point | new Check |
| identity and composites keep the panel condition | identity of a panel; `T ∘ S` with `T`, `S` fixing `p_β` | `id(p_β) = p_β`; `T(S(p_β)) = T(p_β) = p_β` | §1.3 API (identity, composites, iterates) unchanged | none |
| §1.4(i) on a panel | absolute `p^e`-Frobenius `F` | `F` is the identity on the underlying space, so `F(p_β) = p_β` for all `β` | still a tilt of the panel | route clause added |
| §1.4(ii) `Q` fixes marked points | descended sections `σ` over `𝔽_{p^{n₀}}` | `Q ∘ σ = σ` on `𝔽_{p^{n₀}}`-points | unchanged | none |
| §1.3 "over `k`" needs `π` | point flag `Spec k` (`π = id`); `ℙ²_{𝔽̄_p}` coordinate flag with absolute Frobenius | `π ∘ id = π`; `π ∘ F ≠ π`, as `F` acts as `a ↦ a^p` on `𝔽̄_p ≠ 𝔽_p` | agrees with §1.4(i) ("over `k` iff `k ⊆ 𝔽_{p^e}`") | wording |
| §6.4 on a panel | 2d marked points, `d ≥ 2` | `Mark_d` has `2d ≥ 4` elements; the existing finite-field Check (`ℙ¹_{𝔽₂}`, sections `X`, `Y`, `X + Y` vanish at `(0:1)`, `(1:0)`, `(1:1)`) still tests the route's choice step | statement unchanged on panels | "On a panel over `k`" |
| §5.1 minor criterion, `p = 1` | rows `(2,4)`, `(3,6)`; identity `I₂`; a `1 × n` matrix; the zero matrix | `det = 12 − 12 = 0`, rank 1 = `(1, 3/2)ᵀ·(2, 4)`; `det I₂ = 1`, rank 2; no embedding `Fin 2 ↪ Fin 1`, so the right side holds vacuously and rank ≤ 1 holds; zero matrix rank 0 ≤ 1 with all minors 0 | criterion and route agree | attribution (C01) |

Consistency: the new Checks come after the uniqueness Check, so "the point flag above" (the
characteristic-3 Check) and "the point flag of the second Check" keep their referents. The §1.2
Check (three conics give a split flag of degree 4) agrees with the conic panel of the new Check,
since `O(2)` has degree 4 on a conic.

## Checks

Dependency check:

    candidate: RankGapsOnThickCrosses is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
    depcheck: 63 roadmaps, 227 edges, 0 problem(s)

No UPWARD or CYCLE line.

Section check:

    sections: 0 finding(s) against 0cd49302a8d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Citation resolver (`roadmaps resolve` on the README): no cross-roadmap citation and no Lean name
found nowhere. Lean names outside the roadmap repository are not checked on this host, so I checked
the new Tau Ceti name at the pin directly (above).

No gate failures were listed for this round. There is no `Suggested.lean` at the design stage, so
there was no elaboration and no `#check` binder comparison.

## Notes for the maintainer

- No supplier changes, no supplier addition, no new source key. No cited id changed. The proposed
  names `ThickCross.Tilt` and `ThickCross.Board.correctable` are kept. Their plan hypotheses now
  say where a panel is required.
- Ownership: the repair introduces no new construction, so no ownership search against open pull
  requests was needed. The only new library citation is the pinned Tau Ceti theorem above.
- The tilt definition was checked in OAI26lib's `SurfaceFlags/Board.lean`, fetched through the
  sources service into a scratch copy of the manifest (deleted afterwards). The package's
  `sources.toml` was not changed: its `OAI26lib` entry already covers the `SurfaceFlags` folder.
