# Review of FiniteGroupInvariants (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 70 lines changed since `9ea672c`: all of them come from the merge of `main` (the generated `STATUS.md` and `PROGRESS.md`, and a sentence of 7.4 moved in front of its *Needs:* line), and the folder's change against `main` is still exactly §10.2a, its consumer line, the six Mathlib names and the Serre locator, which stand as verified. The folder is accepted: no finding, one small correction (two deprecation warnings that the new Mathlib pin raises in `Suggested.lean`) and two format notes, none blocking. Nothing is left for a human to decide.

## C01 — `Suggested.lean` no longer elaborates with `sorry` as its only warning: `Quotient.inductionOn'` is deprecated at the pin

The merge of `main` moved the Mathlib pin, and the instance of 3.7 (the action of `(ZMod (Monoid.exponent G))ˣ` on `ConjClasses G`, lines 255 and 259) now raises `Quotient.inductionOn' has been deprecated: Use Quotient.inductionOn instead` twice; the next pin that removes the name breaks the file. The file is the one on `main`, which has the same two warnings, so this is not caused by the pull request, but the pull request can fix it. Replacing `Quotient.inductionOn'` by `Quotient.inductionOn` on both lines is enough: a copy with that replacement elaborates at the pin with the 53 `sorry` warnings and nothing else, the two `change` lines unchanged.

## N01 — The *Needs:* line of 10.2a (line 1468) leaves out two Mathlib facts its route uses

Carried over. The route passes from "the minimal polynomial divides `(X − 1)Φ_ℓ` and does not divide `X − 1`" to "an irreducible factor divides `Φ_ℓ`", and then says that a complex root of that factor is a primitive `ℓ`-th root of unity. The first step rests on `Φ_ℓ(1) = ℓ ≠ 0` (`Polynomial.eval_one_cyclotomic_prime`), the second on `Polynomial.isRoot_cyclotomic_iff`; neither is on the line. Both could be added there and to the matrices row of the contracts.

## N02 — Fourteen locators give line numbers of a text extraction that a reader does not have

In text the pull request does not change (for example "serre-bounds, §1.3.1, p. 4, lines 189–192" at line 1424, "desmit-perlis lines 29–32" at line 1115, "kubota lines 19–21" at line 1391, "sutherland-18785, lines 128–194" at line 1347), a source is located by line numbers that exist only in a working extraction. A reader holding the paper cannot use them; the source's own theorem, section or printed page would serve, and where one already stands beside the line numbers the line numbers could simply go.

## Previous findings

- N01 (the *Needs:* line of 10.2a omits two Mathlib facts) — not repaired: the line still reads "*Needs:* Mathlib `Matrix.GeneralLinearGroup`, `Polynomial.cyclotomic_prime_mul_X_sub_one`, `Matrix.minpoly_dvd_charpoly`, …, `IntermediateField.adjoin.finrank`". Kept as N01 above; a format note, not blocking.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 10.2a (cited by the changed consumer text; unchanged since `9ea672c`): `t = [F(ζ_ℓ) : F] > n` ⇒ no element of order `ℓ` in `GL_n(F)` | `F = ℚ, ℓ = 3, n = 1, 2`; `F = ℚ, ℓ = 5, n = 3, 4`; `n = 0` | `ℓ = 3`: `t = 2`; `GL₁(ℚ)` torsion `±1`, none of order 3; `n = 2`: `[[0,−1],[1,−1]]³ = 1`. `ℓ = 5`: `t = 4`, companion of `Φ₅` for `n = 4`. `GL₀` trivial | true; exists exactly when `t ≤ n` | none |
| 7.4, sentence on Bauer's theorem moved before *Needs:* (from `main`, wording unchanged) | `H = K`; `G = S₃`, `H = ⟨(12)⟩`, `K = ⟨(13)⟩` | `H = K`: same field, both sides true. Conjugate `H`, `K`: class counts `(1,1,0)` each, isomorphic fields, equal zeta functions; one Galois group, no Bauer input | sentence true; statement of 7.4 untouched | none |
| Instance of 3.7 with `Quotient.inductionOn` (C01) | `u = 1`; `u·v` | `g^{(1).val} = g^{1 mod e} = g`; `g^{(uv).val}` conjugate to `(g^{v.val})^{u.val}` as exponents agree mod `e` | probe copy elaborates, 53 `sorry` warnings only | C01 |
| HermitianFormsAndLattices §5.2 (e) as corollary of 10.2a | `E/ℚ` with `ℓ` unramified, `n + 1 < ℓ` | `[E(ζ_ℓ) : E] = ℓ − 1 > n`, hypothesis of 10.2a met; e.g. `E = ℚ(i)`, `ℓ = 5`, `n = 3`: `t = 4 > 3` | consumer line true | none |

The rows for the untouched statements stand as in the previous review, of `9ea672c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (line 1603) | HermitianFormsAndLattices §5.2 (c), (e) | yes, at this head (its README lines 2321–2325, 2343–2345, 4556–4560) | yes: (c) uses `card_dvd_minkowskiBound` of 10.2; (e) is marked a corollary of §10.2a | a consumer, not a supplier; 10.2a's own *Needs:* cites Mathlib only |

- Change since `9ea672c`: 70 lines, of which 64 are `STATUS.md` and `PROGRESS.md` (generated, identical to `main`) and 6 the moved sentence of 7.4 (identical to `main`). The folder against `main`: `README.md` only, 24 insertions and 3 deletions, the same as at `9ea672c`.
- Outside the folder: every path the pull request changes against `main` lies under `TauCetiRoadmap/`, in the folders the pull request owns; the workflow and script files listed as changed since `9ea672c` are `main`'s.
- Library declarations: the six Mathlib names of 10.2a were elaborated at the previous pin; the pin moved with `main`, and the build of the module at the new pin passes. No new library claim in the changed lines.
- Cross-roadmap citations resolved: 1 (HermitianFormsAndLattices §5.2 and its contract block, at this head).
- Automatic checks: all text checks pass; the build passes with the two deprecation warnings of C01. Dependency check output: `depcheck: 37 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FiniteGroupInvariants/Suggested.lean` exits 0 with 53 `sorry` warnings and the two deprecation warnings. The pull request does not change the file; no signature was compared again.
- Record: 11 layers at the merge base and at this head, none removed, retitled or renumbered; one section added (10.2a); no Lean declaration removed or added.
- Seeded sample: none of the fifteen sampled sections (0.4, 0.5, 0.7, 1.2, 3.1, 3.5, 3.6, 5.3, 6.4, 6.8, 7.2, 7.3, 8.1, 9.2, 10.3) lies in a changed passage; 7.3 is cited by the *Needs:* line of 7.4, which is unchanged in content. The README flags no locator as unverified.
- Pull request text: the description's sentence on §10.2a (the vanishing case of Schur's bound, Serre, Theorem 2′, proved from the minimal polynomial) agrees with lines 1457–1470; the title and the rest describe other folders.

Overlap check: read OddOrderTheorem, PolynomialGaloisGroupsPartIII, ModularCharactersAndBlocksPartII (open lists) and OddOrderTheorem, PolynomialGaloisGroupsPartIII, InductionRestriction (main), searched for the object the change adds; nothing shared (the list by results and headings is empty). The open pull request that marks the core roadmaps also touches this folder and merges cleanly with this one. The ids that several pull requests add to other roadmaps belong to those folders' reviews.

Source independence: changed passages only; the lines changed since `9ea672c` cite no source and add no prose of the pull request's own (generated files and a moved sentence), so the 4 passages compared with 1 source in the previous review (10.2a against serre-bounds lines 436–470, none shared beyond the formula for `M_F(n, ℓ)`) stand. Largest share serre-bounds and isaacs, 6 each of 41 parenthesised locators; contents not compared, as the change adds, removes and reorders no layer.

Research link: Layer 10 states the Minkowski and Schur bounds for finite subgroups of `GL_n` over `ℚ` and number fields as Serre (2010 lectures) presents them, and Collins' (2007) Jordan constant; 10.2a is used by HermitianFormsAndLattices 5.2 (e) for torsion-freeness of unitary stabilisers. Rests on the README's Layer 10 and serre-bounds §2.2.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that the roadmap's Lean files build with `sorry` as the only warning reports the module as not building, but the build succeeds (the targeted build and `lake env lean` both exit 0, no error); what it flagged is two deprecation warnings for `Quotient.inductionOn'` in the instance of 3.7, in a `Suggested.lean` that is byte for byte the file on `main` and that the pull request does not change. A deprecation warning is not a build failure and is not caused by this change; it is kept as the small correction C01, with its one-word fix.

## Source issues

- **Misprint** in serre-bounds at §2.1, end of the proof of Theorem 2, p. 9: the source says that `v_ℓ(N)` is strictly smaller than `d + v_ℓ(d!)`; it should be at most `d + v_ℓ(d!)`, since `N` divides `ℓ^d·d!` and Theorem 1 (ii) attains equality; affects nothing.

## For the human reviewers

- none
