# Review of AutomorphicSpectralTheoryPartII (pull request #4856 at 5d9c31d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `edc08cd`: the restated §0.11 (pullback of sharp symbols), the locator and second Check of §5.8, and five sentences of wording. The one finding of the previous review is repaired: §0.11 now states the condition on involutions and shifted lattices, its route treats the finite-support condition, and the BPLZZ locator is attached to the moderate clause only; I recomputed the statement and all four of its Checks. No finding remains; there is one format note, not blocking, and nothing is left for the human reviewers.

## N01 — The second Check of §5.8 compares two data at one place, where a twist already relates them

The Check (line 1561) is true as written: the Satake polynomials `1+T²` and `1−2T+T²` differ, so the two `T`-characters differ. But occurrence (§5.1) allows a twist by `s ∈ (a_M^G)ℂ*`, which for the diagonal torus of `GL₂` multiplies the two values by `q^{−s}` and `q^{s}`: with `q^{−s} = −i` the pair `(i, −i)` becomes `(1, 1)`. At a single place every two pairs with the same product are related in this way, so one place cannot show that the data lie in different classes. The Check would test the requirement of §5.1 that one parameter work at all places if it used two places `v`, `w` outside `T` with the same residue cardinality: values `(i, −i)` at `v` and `(1, 1)` at `w` against `(1, 1)` at both would need `q^{−s} = −i` and `q^{−s} = 1` at once.

## Previous findings

- R01 — repaired: "for each `ϑ₁ ∈ θ₁`, some `ϑ₂ ∈ θ₂` satisfies `ι∘ϑ₁ = ϑ₂∘ι` and `ι(Y_{ϑ₁}) ⊂ Y_{ϑ₂}`"; the route has the support step; the BPLZZ locator stands on the moderate clause.
- C01 — repaired: the clause is now stated for "a linear retraction `ℓ : h₂* → h₁*` of `ι`" with conclusion moderate and Weyl-invariant, "which need not be sharp", and a Check.
- C02 — repaired: "(For one factor, BPLZZ Theorem 1.3, pp. 2–3; the product case by the route below.)"
- C03 — repaired: the Layer 5 Dependencies read "only for §§5.6 and 5.8" and the supplier contract "the inducing multiset in §§5.6 and 5.8".
- C04 — repaired: the Check is now on `GL₂ × GL₂` with Satake polynomials `1+T²` and `1−2T+T²` at equal central value 1; see N01 for a possible sharpening.
- N01 — repaired: "uses the weighted spaces of Beuzart-Plessis, Chaudouard and Zydor"; "Use the argument of BPCZ Lemma 2.4.3.1".
- N02 — repaired: Scope and ownership names ModularCurvesPartII §1.4a "**Sigma, quasi-periods and the oriented Legendre relation**", the heading that roadmap has.
- C03 of an earlier review (seven contracts inherited from `main`) — not repaired: deferred (D01).

## Deferred findings

- D01 — stands

## Verified sound

**Adversarial table.**

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.11, seminorm estimate `p_{ϑ₁,M,r}(μ∘ι_ℂ) ≤ C p_{ϑ₂,‖ι‖M,r}(μ)` | `r ≥ 0`, `r < 0`; pair `(ϑ₁,ϑ₂)` and `ϑ₁=ϑ₂=1` (`Y₁={0}`) | `r≥0`: `(1+‖x‖)^r ≤ max(1,1/c)^r(1+‖ιx‖)^r`; `r<0`: `≤ min(1,1/‖ι‖)^r(1+‖ιx‖)^r`; `Re ι_ℂα = ι(Re α)` | holds, `C` depends on `ι`, `r` only | none |
| §0.11, sharpness of the pullback | general argument; `z↦2z` on U(1) with damped sinc `s` | nonzero on `h₁*ϑ₁,ℂ+ϖ` forces `ι(ϖ)` in a finite subset of `Y_{ϑ₂}`; ι injective; `s(2n)=0` for `n≠0` | holds | none |
| §0.11, invariance and seed clause | `w∈W₁`, real then complex points | `μ∘ι_ℂ∘w − μ∘ι_ℂ` entire, zero on real `h₁*`, hence zero; `(μ∘ι_ℂ)(a)=μ(ι_ℂ a)≠0` | holds | none |
| §0.11 Check 1 (diagonal, `ϑ₂=(ϑ,ϑ)`) | `μ₁⊗μ₂`, `Y_{(ϑ,ϑ)}=Yϑ×Yϑ` | `ι(Yϑ)` on the diagonal of `Yϑ×Yϑ`; pullback `μ₁μ₂`, product in the subalgebra | true | none |
| §0.11 Check 2 (zero map into split torus) | `θ₂={1}`, `Y₁={0}`, U(1) source | `0∘ϑ₁=0=1∘0`, `0(Y_{ϑ₁})={0}`; pullback constant `μ(0)≠0`, nonzero at every `n∈ℤ` | true | none |
| §0.11 Check 3a (identity, U(1)×G_m to U(1)×U(1)) | `f=exp(a²+b²)sin(πb)` | `f(m,n)=0` on `ℤ²`; on strips `|f| ≤ e^{2M²}exp(−t₁²−t₂²+π|t₂|)`, bounded; on `{k}×ℂ`: `exp(k²+t²)sin(πt)≢0` | true | none |
| §0.11 Check 3b (`z↦z/2` on U(1)) | `s(z)=exp(z²)sin(πz)/(πz)` at `2n+1`; `n=−1` | `s(n+½)=exp((2n+1)²/4)(−1)ⁿ/(π(n+½))`; at `n=−1`: `exp(¼)·2/π` both ways | true | none |
| §0.11 Check 4 (retraction `(a+b)/2`) | lattice points `(n,−n)` of `ℤ²` | `s(0)=1` at each; infinitely many nonzero values | true | none |
| §5.8 Check 2 (`GL₂×GL₂`) | values `(i,−i)` and `(1,1)`; twist `q^{−s}=−i` | products `1` and `1`; `(1−iT)(1+iT)=1+T²`, `(1−T)²=1−2T+T²`; twist sends `(i,−i)` to `(1,1)` | true; one place does not separate classes | N01 |
| §5.8 locator | BPLZZ Theorem 1.3 | stated for `Res_{F′/F}GL_n` only (bplzz lines 86–98, printed pp. 2–3) | matches "for one factor" | none |

The rows for untouched statements stand as in the previous review, of `edc08cd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.8 | AutomorphicLFunctionsAndLocalFactors AL.3.7.2 | yes, heading "AL.3.7.2 Strong multiplicity one for isobaric sums" | yes | that folder's change since `edc08cd` does not touch AL.3.7.2 or AL.R.4 |
| §2.1 (route reworded) | AdelicAlgebraicGroups §§3.1, 3.4–3.6, 3.9 | yes, all five headings | yes, as in the previous review | that folder's change since `edc08cd` is in §2.9 and in list lines for §4.15 |
| Scope and ownership | ModularCurvesPartII §1.4a | yes, "1.4a Sigma, quasi-periods and the oriented Legendre relation" | title now agrees | on `main` and at this head |
| §5.1 | AutomorphicSpectralTheory §§1.5–1.10 | yes, six headings, "1.5 Finite Weyl constant-term formula" to "1.10 Elementary orthogonal cuspidal-data decomposition" | yes: §1.9 defines cuspidal data as Weyl-associate classes of `(P,σ)` and their generated subspaces, §1.10 their orthogonal decomposition | *Needs:* line untouched by the change; that folder is unchanged since `edc08cd` |
| §5.1 | AutomorphicFormsOnReductiveGroups §§2.1–2.4, 2.7 | yes, five headings ("2.1 Compact-finite vectors and admissibility", 2.2, 2.3, 2.4, "2.7 Smooth Fréchet representations and globalization") | yes: §2.2 gives infinitesimal characters `χ_λ` up to the Weyl group, §2.3 normalized real induction with `δ_P^{1/2}e^ν` | that folder's change since `edc08cd` is in §§2.17 and 4.8 only |
| §5.1 | SmoothRepresentationsOfLocalGroups SR.4.1–SR.4.2 | yes, "SR.4.1 The Satake transform and isomorphism", "SR.4.2 Spherical parameters" | yes for the spherical character of normalized induction `i_P χ` from the torus; induction from a general unramified Levi is the inherited contract of D01 | that folder is unchanged since `edc08cd` |

- Source locators checked against the text: 2 (BPLZZ Theorem 1.3, printed pp. 2–3, bplzz lines 86–98; proof of Lemma 4.12, printed p. 37, bplzz lines 1811–1831: restriction and the splitting carry invariant moderate symbols to invariant moderate symbols, sharpness from Remark 2.9(3)).
- Seeded sample: of its targets, §§0.11 and 5.8 lie in changed passages and were checked in full as above; §5.1 changed by one sentence of cross-references, which the *Needs:* lines of §§5.4, 5.6, 5.7 and 5.8 confirm (each names §5.3; §5.7 also §5.1).
- Consumers of the changed sections: GanGrossPrasadUnitaryGroups §§6.3a and 6.4 cite §§0.5, 0.11, 4.3, 5.3 and 5.8 in their *Needs:* lines; the retraction clause of §0.11 is the map BPLZZ p. 37 uses.
- Files changed outside the folder since `edc08cd`: seven, all in roadmap folders that are the pull request's own; of the sections this README cites, none is changed (AutomorphicFormsOnReductiveGroups changes §§2.17 and 4.8, which this README does not cite).
- Dependency check: `depcheck: 36 roadmaps, 162 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks at this head: all passed (one note on the bare `import Mathlib`, not a remark). Elaboration of `TauCetiRoadmap/AutomorphicSpectralTheoryPartII/Suggested.lean`: three `declaration uses sorry` warnings (lines 95, 108, 118), nothing else; the file is unchanged.
- Against `main`: 138 lines of the README (72 insertions, 66 deletions); two headings added, none removed; no layer removed or retitled; no Lean declaration changed.
- Title and description: the paragraph on this roadmap (nine contracts cited, seven declared) and the mention of its new §§0.11 and 5.8 under GanGrossPrasadUnitaryGroups hold at this head; no sentence about this folder is contradicted.

Overlap check: read AutomorphicSpectralTheory, GanGrossPrasadUnitaryGroups, AutomorphicFormsOnReductiveGroups; nothing shared. The moderate pullback is this roadmap's own §0.5 and the isolation for one factor its own §5.6; GanGrossPrasadUnitaryGroups cites §§0.11 and 5.8 and states neither. Two other open pull requests change this roadmap's suppliers with conflicting heads; the description names the order. The ids that several pull requests add to one supplier (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 2 passages compared with 1 source (bplzz), none shared; largest share bplzz, 49 of 93 locators; contents not compared, since no layer was added, removed or reordered.

Research link: The multiplier and isolation theorems are those of Beuzart-Plessis–Liu–Zhang–Zhu (2019), used for the global Gan–Gross–Prasad conjecture, with the quotient analysis of Beuzart-Plessis–Chaudouard–Zydor (2022) and Lapid (2013). Rests on the README's Summary and on bplzz §§2–3 and bpcz §2.8 as read.

## Not verifiable

- Whether the base-change embedding of Cartan duals that GanGrossPrasadUnitaryGroups §6.3a uses satisfies the new hypothesis of §0.11 at every involution of the real-form set was not computed; that section needs only the moderate clause.
- The description's counts for the whole pull request (106 units, 27 suppliers, 28 consumers) were not recounted here.

## Source issues

- none

## For the human reviewers

- none
