# Review of EllipticFunctionsLiouvilleTheory (pull request #3469 at 4dc5fff)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and the repairs introduce no new defect. The corrected route of the algebraic relation in §4.3 is sound, the sentence claiming a Tau Ceti formalization is gone, and the addition theorems for `℘` and `℘′` and the degree two of the function field are now stated in `Suggested.lean`; both addition formulas were recomputed at four pairs of points and agree to 14 digits. There are no small corrections and two format notes, neither blocking. As before, none of the six cited books could be read, so the source locators and the comparison of wording are left to the human reviewers.

## N01 — In §4.3 the letter `m` is both the order of `f` and the slope of the chord

The first bullet of §4.3 (line 531) fixes `m` as the order of `f`, and the route uses it so ("degree `m` in `g`", line 558); the bullet for `℘′` (line 546) and the sentence "The slope `A` is `m` above" (line 571) use `m` for `(℘′(z) − ℘′(w))/(℘(z) − ℘(w))`. Another letter for the slope (or `A` throughout, as the route already has) would remove the clash.

## N02 — "Owned here" and the Summary name the addition theorem for `℘` only

The addition theorem for `℘′` is now a named target of §4.3 (`derivWeierstrassP_add`); the Layer 4 item of "Owned here" (line 687) and the Summary (line 28) could say "the addition theorems for `℘` and `℘′`".

## Previous findings

- R01 — repaired: "elliptic and constant on the fibres of `f`, with poles only where `f` has a pole or takes one of the finitely many values `f(p)`, `p` a pole of `g`" (lines 551–559); recomputed below.
- R02 — repaired: the Layer 4 item of "Owned here" now ends "with the degree `2` of its function field over `ℂ(℘)` (Layer 4)." (lines 686–689); the sentence about a Tau Ceti formalization is deleted.
- R03 — repaired: `weierstrassP_add`, `derivWeierstrassP_add` and `finrank_adjoin_eq_two` are stated in `Suggested.lean` (lines 277, 287, 326) and named in §§4.3 and 4.4; the hypothesis `℘(z) ≠ ℘(w)` replaces `z ± w ∉ Λ` and is equivalent to it.
- C01 — repaired: the route of §3.1 now derives meromorphy of `ζ` at `0` from `PeriodPair.hasSumLocallyUniformly_weierstrassZeta` and transfers it by `PeriodPair.weierstrassZeta_add_coe` (lines 414–420).
- C02 — repaired: the docstring of `ellipticSubalgebra` says it is "the API object of §1.1, not a carrier of a later statement".
- N01 — repaired: the module docstring says the product formula is the one not statable, the pinned libraries having no Weierstrass `σ`.
- Question on Armitage–Eberlein Theorem 7.9: the passage is unchanged and the book still could not be read; it stays under "Not verifiable".

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.3 `weierstrassP_add` (hypotheses `z, w ∉ Λ`, `℘(z) ≠ ℘(w)`) | `τ = 0.3+1.1i`, `z = 0.23+0.17i`; `w = −0.31+0.42i`; tangent case `w = −2z`; `w = 1/2`; `w = (1+τ)/2` | both sides `−3.0336359165−0.3889395612i`; `3.5655256271−11.1185803750i`; `4.5161120622+8.3057370072i`; `−0.7962601693−0.8862612910i` | sound, also where two of the three roots coincide |
| 4.3 hypothesis `℘(z) ≠ ℘(w)` against `z ± w ∉ Λ` | `w = −z`; `w = z+1+τ`; the sampled `w` | `|℘(z)−℘(w)| = 0`; `5.7·10⁻¹⁵`; `14.794`; `z + w ∈ Λ` forces `℘(z) = ℘(w)`, so no junk value of `℘` at a lattice point enters | equivalent for `z, w ∉ Λ` |
| 4.3 `derivWeierstrassP_add` | same four pairs | both sides `−8.8310912865−12.8139407178i`; `−30.5836433599−84.4444526102i`; `−9.8083538836+64.0109503711i`; `−7.3380642718−17.6528986389i`; with `w` in place of `z` on the right the same first value | sound; Lean parses as `−(m·(…)) − ℘′(z)`, the same value |
| 4.3 Check for `℘′` and its negative control | the README's `τ`, `z`, `w` | `−8.83109−12.81394i`; wrong-sign variant `8.83109+12.81394i` | Check true and separates the sign |
| 4.3 route, symmetric functions | `f = ℘`, `g = ℘(·−c)`, `c = 0.2+0.3i` | `e₁ = ℘(z−c)+℘(z+c)` has modulus `10¹²` at `c+10⁻⁶`; `℘(c) = −3.60536−6.53128i` finite; pole where `f = f(p)`, as the route now says | route sentence true |
| 4.3 route, "constant on fibres with poles only at poles of `f` is a polynomial in `f`" | `f = ℘`, `h = ℘″`; `h = ℘′` | `℘″ = 6℘² − g₂/2`; `℘′` is not constant on the fibres `{z, −z}`, so it is excluded | sound |
| 4.4 `finrank_adjoin_eq_two` | basis `1, P′`; wrong variant over `ℂ(P′)` | `P′² = 4P³ − g₂P − g₃` gives degree `2` over `ℂ(P)` and `3` over `ℂ(P′)`; `P` is fixed by `hP` through the uniqueness of the descent | sound; `P′` not needed in the statement |
| 3.1 route, meromorphy of `ζ` | term `l = 0` of the series; the two cited lemmas | term is `1/z + 1/0 + z/0 = 1/z` in Lean; the series converges locally uniformly on `ℂ` (statement at line 96), differentiability is on `Λᶜ` (line 145) | route complete |
| Docstring: no `σ` at the pins | search of the pinned Mathlib and Tau Ceti `Elliptic` folders for a sigma function | no declaration; ModularCurvesPartII §1.4a on main defines `latticeSigma` (README line 227) | sentence true |

The rows of the previous review for the untouched statements stand as in that review, of `9b10d94`.

- Source locators checked against the text: 0 (no book readable; one further request for Whittaker–Watson through the sources service found no legal copy).
- Library declarations opened at the pin: 3 in Tau Ceti `Analysis/SpecialFunctions/Elliptic/WeierstrassZeta.lean` (lines 96, 145, 202); the `Elliptic` folder at the pin holds two files and no addition theorem or sigma function; all `#check`s of the file elaborate.
- Cross-roadmap citations resolved on main: 1 touched by the change (ModularCurvesPartII §1.4a, README line 225).
- Elaboration: `Suggested.lean` exits 0 with 28 `sorry` warnings and no other message.
- One-tactic probe (`rfl`, `simp`, `simp` with the definition unfolded, `infer_instance`, `exact?`) on a probe copy of the three new theorems: none closes. Their elaborated signatures carry every hypothesis of the README statements (explicit binders, no section variable).
- Automatic checks: all passed. Dependency check: `depcheck: 34 roadmaps, 258 edges, 0 problem(s)`.
- The pull request changes nothing outside the roadmap folder. Its title and description were read against this head: the counts (33 declarations, 5 definitions, 28 theorems, 28 `sorry`), the pins (`1b1ccf4`, `2fd255d`) and the three new names agree with it.
- A search of the `Suggested.lean` files of all open heads and of main finds the three new names only here.

Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta, SpecialFunctionsLame (and ModularCurvesPartII §§1.1, 1.4a) as in the previous review; `σ` and its quasi-periodicity are shared and owned by ModularCurvesPartII §1.4a, cited here; the explicit addition formula for `℘` is used, not stated as a target, by ModularCurvesPartII §1.1 and owned here; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because no text could be read; largest share Whittaker–Watson, 22 of 90 locators in the layers at the previous count; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Liouville's theorems and the field `ℂ(℘, ℘′)` are prerequisites of the uniformization of the Weierstrass cubic (ModularCurvesPartII §1.1), of the addition laws of SpecialFunctionsJacobiElliptic §§5.1, 7.1 and of Hermite's product in SpecialFunctionsLame; this rests on the README's "Downstream consumers". Its sources are textbooks (Lang 1987; Freitag–Busam 2009).

## Not verifiable

- Every locator into Whittaker–Watson, Freitag–Busam, Lang, Lawden, Stein–Shakarchi and Armitage–Eberlein, including those of the changed bullets of §§4.3 and 4.4 and the thirteen sampled sections: no legal copy could be read.
- The remark of §3.1 on the wording of Armitage–Eberlein Theorem 7.9, and the wording comparison of the changed passages with the sources, for the same reason.
- The description's statement that Tau Ceti after the pin proves the two addition theorems and a general degree theorem: only the pin was read.

## Source issues

- none

## For the human reviewers

- Not tested: Whittaker–Watson has the largest share of the locators (22 of 90) and neither its text nor its contents page could be read; wording and arrangement were not checked against it or the other five books.
- Licence: the README's "Prior formalization" section links the author's repository lean-CKMA (stated Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these theorems; the repository was not opened.
- Scope: the description says Tau Ceti after the pin proves both addition theorems and the degree theorem; at the pin `2fd255d` they are absent, so these three targets become citations when the pin moves.
