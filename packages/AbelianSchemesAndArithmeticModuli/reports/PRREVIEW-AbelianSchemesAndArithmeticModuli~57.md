# Review of AbelianSchemesAndArithmeticModuli (pull request #9836 at 4e128d6)
**Verdict:** accepted

**Summary.** Accepted: the seven inherited kernel-module path corrections resolve at the pin, and the previously reviewed additions are unchanged. There is one small correction to the description and two carried format notes, none blocking. The uncertified SGA 7 source remains for human review.

## C01 — The description omits the now-open overlapping revision #9941

The dependency prose still says AbelianDualityAndLiftingPartII “is not yet a pull request”, and the `merge-order` block omits its shared-folder integration. Pull request #9941 now adds “Polarized abelian schemes over directed colimits of rings” at `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 1270, immediately before the same Layer A2 Examples where this revision inserts A2.12. Replace the outdated sentence with “AbelianDualityAndLiftingPartII is supplied by #9941, which must merge first,” and include #9941 in the shared-folder order, preserving both additions when rebasing.

## N01 — The notation for the classes in §A2.12 could identify the Picard group

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 1215, saying that `(1 × g)^*[B] = (f × 1)^*[C]` is an equality in `Pic(X ×_S Y′)` would identify the classes explicitly. This is the previous N01, unchanged.

## N02 — The SGA 7 reference still ends with bookkeeping wording

In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, line 5614, “cited by its locator” could be omitted: it adds no bibliographic information. This is the previous N02, unchanged.

## Previous findings

- R01 — repaired: A2.12 still supplies the biextension structures and row operations used by A4.15; neither section changed since the previous review.
- C01 — repaired: the description still identifies the eighteen editorial fingerprint classifications and their record file.
- C02 — repaired: the description retains one A2.12 after #9810 and requires the second merger to renumber the distinct A4.15 addition and its citations after #9835.
- C03 — repaired: the splitting Check still requires a connected base for the constant integer exponent.
- N01 — not repaired: the ambient Picard group remains implicit at line 1215; retained as N01.
- N02 — not repaired: the bibliography still ends “cited by its locator”; retained as N02.

## Verified sound

| statement | instances tried | values computed on the construction side | values required by the statement | result; change |
|---|---|---|---|---|
| A1.3a: kernel of the complementary projector | `R = M₂(ℤ)`, `A = B²`, `M = e₁₁R`, `e = diag(1,0)` | `(1−e)(b₁,b₂) = (0,b₂)`; kernel `B × 0` | `e₁₁R ⊗_R B² ≅ B`, via `e₁₁ ⊗ (b₁,b₂) ↦ b₁` | Agrees; the corrected kernel module supplies the scheme-theoretic construction. |
| A1.7 and supplier contract: kernels and arbitrary base change | `[2] : 𝔾_m → 𝔾_m`, `ℤ → 𝔽₂`, test ring `𝔽₂[ε]/ε²` | `(ℤ[t,t⁻¹]/(t²−1)) ⊗ 𝔽₂ = 𝔽₂[u]/u²`; points `1, 1+ε` | Kernel after base change: `(1+u)²−1 = u²`; same two test-ring points | Agrees, including nonreduced kernel; a reduced-point substitute loses `1+ε`. |

Rows for untouched statements stand as in the previous review, of `719b22f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A3.1 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors under flat, locally finitely presented groups cover the finite locally free kernel. |
| A3.1 | SchemeAndStackFoundations §4.12 | yes, main | yes | Generic flatness applies to the finite-type morphism over the integral geometric target. |
| A2.12 | SchemeAndStackFoundations §1.15 | yes, main | yes | Multiplicative group and trivial torsors over arbitrary bases. |
| A2.12 | SchemeAndStackFoundations §1.16 | yes, main | yes | Contracted products and push-forward of torsors. |
| A4.15 | SchemeAndStackFoundations §1.15 | yes, main | yes | Torsors and their local trivializations. |
| A4.15 | SchemeAndStackFoundations §1.16 | yes, main | yes | Contracted products used in the row operations. |
| A4.15 | JetSchemesAndArcSpaces §5.2 | yes, main | yes | First-jet kernel gives the Lie functor, including nonsmooth groups. |

- Sources: zero external locators changed; the seeded targets gain no mathematical changes, only the kernel-module pointer in the relative Serre tensor paragraph.
- Library: opened `TauCeti/AlgebraicGeometry/GroupScheme/Kernel/Basic.lean`, lines 148 and 248, for `TauCeti.GroupScheme.isPullback_kernel_left` and `TauCeti.GroupScheme.kernelBaseChangeSchemeIso`; both work over arbitrary schemes without flatness assumptions.
- Citations: seven affected or previously disputed supplier citations resolved in four sections on main; no new supplier or ownership claim in the incremental diff.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; no failure set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/Suggested.lean` exited 0 with 21 warnings, all `sorry`; no Lean declaration changed.
- Record: the PR's own folder diff remains 127 insertions, no deletions; the seven path substitutions and generated progress/status updates came from main. No outside-scope change; `metadata.toml` retains `core = true`.
- Fingerprints: all eighteen classifications are editorial; only the layer dependency paragraph changes, explicitly for new A4.15, with existing statements and requirements preserved.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 170 roadmaps, 1175 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 9839cf057eb4 (CYCLE, UNRESOLVED and HELD block)
```

Overlap check: read the main scopes of NeronModelsAndSemistableAbelianVarieties, JacobianChallengePartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; general abelian-scheme kernels and biextensions remain owned here, with the generic kernel already supplied by Tau Ceti. The previous comparisons of the open neighbouring roadmaps stand. The description retains the integration of #9810's A2.12 and #9835's distinct A4.15; the newly open #9941 requires C01.

Source independence: changed passages only; zero prose passages compared with external sources, seven module-path substitutions verified against one pinned library file. No external locator changed, and no layer was added, removed or reordered; the prior arrangement assessment stands. SGA7VII remains uncertified.

Research link: README A4.2 relates vector extensions to Mazur–Messing (1974), through Maculan and Illusie, and to degree-one de Rham cohomology. CrystalsAndSyntomicWindowsPartII §3.5 uses A4.15 to construct notes and pulses on its stated route toward function-field Birch–Swinnerton-Dyer comparisons. This connection is recorded from the two READMEs.

Scope: mainstream mathematics — the added §A2.12 is the repair the previous review asked for; biextensions by `𝔾_m` are those of Grothendieck, SGA 7 I, Exposé VII (Springer LNM 288, 1972; venue as the bibliography gives it, text not opened). §A4.15 and the roadmap stand as in the previous review; a maintainer ruled the pull request in scope.

## Not verifiable

- SGA7VII, Exposé VII: settled as uncertified; its text and wording comparison remain unverified.
- Mazur–Messing, Springer LNM 370 (1974): not read; carried from the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: SGA 7 I Exposé VII (`SGA7VII`, cited in §A2.12, `README.md` line 1200) remains uncertified; its wording and arrangement were not compared with that previously reviewed addition.
