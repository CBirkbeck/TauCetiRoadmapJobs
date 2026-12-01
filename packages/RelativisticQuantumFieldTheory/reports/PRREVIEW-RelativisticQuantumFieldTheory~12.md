# Review of RelativisticQuantumFieldTheory (pull request #3394 at e9f279f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 5 changed lines since `244e895`. The two added paragraphs (§4.1, §4.3) and the added Check of §4.3 were recomputed statement by statement, the untouched passages that depend on them (§4.6, §4.14, §7.5 step 5) were read against them, and the pull request's text was read against the head; no finding. Accepted, with one format note, none blocking; nothing beyond the standing scope and licence remarks is left for a human to decide.

## N01 — The new Check of §4.3 could show the number that makes the factorization fail

In the last Check of §4.3 (`README.md` line 919) the failure of the Cesàro factorization is asserted without its value. With `F = G = φ(f)`, `∫f = 1`, the two sides are `t a² + (1−t) b²` and `(t a + (1−t) b)²`, which differ by `t(1−t)(a−b)²`; adding that expression would let a reader see at once why both `a ≠ b` and `0 < t < 1` are needed.

## Verified sound

| # | Statement (changed text) | Instances and computed values (each side) | Result |
|---|---|---|---|
| A1 | §4.1: vacuum field system = Wightman data with invariant cyclic unit `Ω`; Wightman model = that plus translation-invariant subspace `ℂΩ` | Free field of §3.3: invariant subspace `ℂΩ`, passes. Two-state system of A5: invariant subspace `ℂ²`, base holds, condition fails. So the condition is independent of the base laws. | agrees |
| A2 | §4.1: a family of inequivalent vacuum representations can satisfy uniqueness at every parameter | `H = ℂ`, `φ_c(f) = c∫f`, `c ∈ ℝ`: invariant subspace `ℂΩ` for each `c`; one-point functions `c∫f` differ, so no vacuum-preserving intertwiner between `c ≠ c′`. | agrees |
| A3 | §4.3: reconstruction without the Cesàro input yields a vacuum field system | Quotient by `N`, left multiplication, `U` from the action on tests use positivity, covariance, support, Hermiticity only; `[1]` is cyclic and invariant by construction. Cesàro enters only in `P₀ = ∣Ω⟩⟨Ω∣`. | agrees |
| A4 | §4.3: Cesàro input gives the unique invariant vector | Box averages → `P₀` strongly (first Check: `∏ sin(Tp_μ)/(Tp_μ)` → 1 at `p=0`, 0 otherwise). Input: `⟨FΩ,P₀GΩ⟩ = ⟨FΩ,Ω⟩⟨Ω,GΩ⟩` on a dense set, so `P₀` has rank 1. | agrees |
| A5 | §4.3: uniqueness of reconstruction up to vacuum-preserving unitary holds for the base system | `V[F] = FΩ′` is isometric since `‖FΩ′‖² = W(F*F)`, onto a dense set by cyclicity; no use of `dim P₀`. In A6, GNS of the moments returns `ℂ²` (cyclic), `P₀` of rank 2. | agrees |
| A6 | §4.3 Check: `H=ℂ²`, `U=1`, `Ω=(√t,√(1−t))`, `φ(f)=(∫f)diag(a,b)` | `‖Ω‖² = t+(1−t) = 1`. Cyclic: `det[Ω, diag(a,b)Ω] = √(t(1−t))(b−a) ≠ 0`. Covariant: `∫f∘g⁻¹ = ∫f`. Moments `(ta^n+(1−t)b^n)∏∫f_i`. `W(F*G) − conj W(F)·W(G) = t(1−t)(a−b)² > 0`. Degenerate `t∈{0,1}` or `a=b`: `Ω` not cyclic, excluded by hypotheses. | agrees |
| A7 | §4.3 first Check against A6 | `U=1`: every box average is `1`, the projection onto the invariant subspace `ℂ²`; consistent. | agrees |

- Source locators: the change adds none and alters none; the seeded sample (§0.8, §1.5, §2.1, §3.9, §4.5, §4.6, §5.9, §5.19, §6.25, §6.31, §6.33, §7.5, §9.15, §9.17, §9.22) falls outside the changed lines; of it, §4.6 (line 974) and §7.5 step 5 (lines 4661–4670) are affected and were read: both use the Cesàro/clustering input only for vacuum uniqueness, as the change now states. The README flags no locator as unverified.
- Library declarations: `Wightman` and `Borchers` occur in no file of the pinned Mathlib or Tau Ceti; nothing to cite instead.
- Record: 12 layers at the merge base, 12 at the head; no heading, item or Lean declaration removed, retitled or added; 5 insertions, 0 deletions; nothing changed outside the folder.
- Cross-roadmap citations: the changed lines add none; the `*Needs:*` line of §4.3 is unchanged.
- Earlier review (of an earlier pull request of this roadmap): its R01, repaired, line 5488 now reads "the zero-diagonal carrier (§7.1), the E0′ growth condition (§7.2)"; its R02, repaired, line 5488 now reads "No layer here constructs a measure on a space of distributions; Layer 7 works with the Schwinger distributions themselves."
- Automatic checks rerun at this head: every check 0, `OK`. Elaboration of `Suggested.lean`: 14 `declaration uses sorry` warnings, no other output. No Lean line changed, so signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 42 roadmaps, 357 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Pull request text against the head: "adds two paragraphs and a two-state check", "only §§4.1 and 4.3 change, with no existing text removed", "no new sections or Lean declarations" all agree with the diff.

Overlap check: read NoncompactQuantumSymmetry, QuantumFoundations, LocalVariationalFieldTheory (main) and ConstructiveFieldTheoryPhi4 (open); nothing shared: all four name this roadmap as owner of the Wightman axioms and reconstruction, and none states a vacuum field system or a Borchers-algebra reconstruction.

Source independence: changed passages only; 3 passages compared with 4 sources (`fr19`, `os75`, `by01`, `fewster16`), none shared (no run of the added phrases occurs in them); largest share and contents not compared again (no layer added, removed or reordered).

Research link: §4.1 and §4.3 are the Wightman axioms and reconstruction theorem with the cluster property characterising vacuum uniqueness (Streater–Wightman 1964, Chapter 3), feeding the Osterwalder–Schrader reconstruction of Layer 7 (Osterwalder–Schrader 1975); rests on the README's references and `os75`.

## Not verifiable

- Streater–Wightman Chapter 3 (`sw64`, cited by the unchanged `*Needs:*` line of §4.1) is settled as uncertified and has no text in the sources cache; the added statements were verified by direct computation instead.
- "AI assistance: drafted and checked with OpenAI Codex" in the description: nothing to check at the head.

## Source issues

- none

## For the human reviewers

- Scope: as in earlier reviews, two much-cited sources are course notes: `borcherds-qft` (arXiv math-ph/0204014) and `unsw-qft` (unpublished, waived, cited by page). The change itself cites no source.
- Not tested: the arrangement was not compared this round (no layer changed); `unsw-qft` has no text in the sources cache.
