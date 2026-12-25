# Review of EllipticSystemsAndElasticity (pull request #7134 at 82b40e5)
**Verdict:** accepted

**Summary.** An incremental re-review of 7 changed lines since `4279a1f`. Accepted: the change removes the two references to ClassicalCalculusOfVariations, which is not on `main` (one clause of §1.2 and one bullet of the scope section); the sentence that remains in §1.2, that the case `d = 1` is Legendre's necessary condition for curves in `ℝ^N`, is true, and the statement of §1.2 is unchanged, so its fingerprint change is rightly recorded as editorial. No finding and no small correction; two format notes, neither blocking. One point on unread sources is left to the human reviewers.

## N01 — Untouched text: `Suggested.lean`, line 5, imports another roadmap's module

The header imports `TauCetiRoadmap.PDE.Suggested` for the Lipschitz-domain predicate and the space `W^{1,p}_Γ`. A roadmap's Lean file is meant to depend on Mathlib and Tau Ceti modules only. The pinned Tau Ceti has `Set.IsLipschitzDomain` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`), which would serve for the predicate. For a separate pull request; this one changes no Lean file, as its description says.

## N02 — §§1.2 and 4.4 cite whole chapters

§1.2 cites "Giaquinta–Martinazzi, Chapter 3" for Hadamard's condition and §4.4 "McLean, Chapter 10; Love, §§130–132" for Kelvin's identity; a theorem, section or equation number would let a reader find each statement. The other chapter-level locators of the README (Ciarlet, Nečas) are untouched text, for a separate pull request.

## Previous findings

The previous review (of `4279a1f`) had no finding and no small correction, and two format notes.

- N01 (import of PDE's module) — not repaired; untouched by this change (N01 above).
- N02 (chapter locators) — not repaired; the locators stand as they were (N02 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2, new sentence: the case `d = 1` is Legendre's necessary condition for curves in `ℝ^N` | `d = 1`, `η ∈ ℝ`: `ζ⊗η = ηζ`; `N = 2`, `F(p) = p₁² − p₂²`; `F(p) = |p|²` | §1.2 gives `η² D²F(u′(x))(ζ, ζ) ≥ 0`, i.e. `F_pp(u′) ⪰ 0`, which is Legendre's condition. First `F`: `2η²(ζ₁² − ζ₂²) = −2` at `ζ = e₂`, and `φ = (0, φ₂)` lowers the energy by `∫φ₂′²`: no minimizer, consistent. Second: `2η²|ζ|² ≥ 0` | true | none |
| §1.2, fingerprint kind `editorial` | text of `main` against the head | removed: the words "of ClassicalCalculusOfVariations §2.2"; kept: the hypotheses (`F ∈ C²`, `u ∈ C¹`, minimality on compact sets), the conclusion, the route, both Checks, the *Needs:* line | what must be proved is unchanged: editorial is right | none |
| §1.2 in Lean, `hadamard_legendreHadamard` | README statement against the signature (unchanged file) | both: `F` `C²`, `u` `C¹` on open `Ω`, minimality against smooth compactly supported `φ` with support in `Ω`, conclusion `0 ≤ D²F(∇u(x))(ζ⊗η, ζ⊗η)` for `x ∈ Ω` | agree | none |

The rows of the previous review for untouched statements stand as in the previous review, of `4279a1f`.

- Change since `4279a1f`: 2 insertions and 5 deletions in the README (one clause of §1.2, one scope bullet), and one entry for §1.2 added to the record file `goals/fingerprint-changes/closed-roadmap-references.toml`. `Suggested.lean` and `metadata.toml` are unchanged. No section, target, source, *Needs:* line or declaration is added; §1.2's *Needs:* line cites §1.1 and Mathlib only, so there is no supplier citation to tabulate.
- Record: 10 layers at the merge base, 10 at the head; no heading removed, retitled or added. Against the merge base the folder differs by the README alone (3 insertions, 18 deletions: §1.2, §4.4 and two scope bullets).
- Fingerprint record: two entries for this folder, §1.2 and §4.4, both `editorial`, both read as written; 0 problems. §4.4 stands as verified in the previous review.
- Cross-roadmap search: ClassicalCalculusOfVariations and HalfSpaceElasticityAndHertzContact are named in no README under `TauCetiRoadmap/` at this head; neither is a folder on `main`.
- Library declaration opened: `tendsto_integral_exp_inner_smul_cocompact` (`Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`), named on §1.2's *Needs:* line, exists at the pin.
- Dependency check: `depcheck: 137 roadmaps, 671 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates; 36 `sorry` warnings, no error, nothing else.
- Changes outside the folder against `main`: only the ten other roadmap folders the pull request names as its own and its fingerprint record. The pull request's title and description agree with the head for this folder: both §1.2 and §4.4 are described as they stand, both scope bullets are named as removed, the two sections are named as recorded editorial, and no Lean file changes.
- Filed text: none found.
- Source locators checked against the text: 0 (see Not verifiable).

Overlap check: read GeneralEllipticBoundaryProblems, PDE, EllipticProblemsOnNonsmoothDomains; nothing shared (as in the previous review; the one other open pull request that changes this folder merges cleanly with this one).

Source independence: changed passages only; 1 passage compared with 0 sources (the new clause of §1.2 is twelve words naming a standard condition and cites no source); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2, 3 and 10 are the divergence, pressure and Stokes results that Galdi (2011) and Amrouche–Girault (1994) use for steady Navier–Stokes theory; Layers 6–9 state the regularity theory of De Giorgi (1968), Meyers (1963) and Giaquinta–Martinazzi (2012). Rests on the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. The headline targets are those of Giaquinta–Martinazzi (Edizioni della Normale, 2012), Galdi (Springer, 2011), McLean (Cambridge University Press, 2000) and Ciarlet (North-Holland, 1988); venues as the README lists them, not opened in this review.

## Filed text

Filed text: none found.

## Not verifiable

- §1.2's locator, Giaquinta–Martinazzi, Chapter 3: the book is not in the sources cache and this review did not look for a copy, since the changed clause cites no source; §1.2's changed sentence was checked by computation only.
- §4.4's locators, McLean Chapter 10 and Love §§130–132: not read by the earlier reviews for want of a legal copy, and not looked for again, the text being unchanged since `4279a1f`.

Automatic checks set aside as false positives: one name reported as found nowhere is the module name of PDE's Lean file, which the README's supplier contracts name as the import; it is not a declaration.

## Source issues

- none

## For the human reviewers

- **Not tested.** The sources of the two sections this pull request changes (Giaquinta–Martinazzi 2012, Chapter 3, for §1.2; McLean 2000, Chapter 10, and Love 1927, §§130–132, for §4.4) were not read; the changed sentences were checked by computation, not against the texts.
