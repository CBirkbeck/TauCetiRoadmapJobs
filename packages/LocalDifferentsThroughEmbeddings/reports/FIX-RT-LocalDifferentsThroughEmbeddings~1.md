# FIX-RT-LocalDifferentsThroughEmbeddings~1

Repair of red-team round 1. Pass a (RT-LocalDifferentsThroughEmbeddings~1a) raised no finding, three small corrections and two format notes. Pass b (RT-LocalDifferentsThroughEmbeddings~1b) raised one finding (F01, P2), three small corrections and two format notes. a/C03 and b/C03 overlap, and so do a/C01 and b/N01. Each is settled once below.

## RT-LocalDifferentsThroughEmbeddings~1b/F01 (P2) — applied

The finding is right. In GlobalFields §0.5 (the unit this package adds), c is fixed by the place v of the *base*: ‖y‖_v = |ι(y)|^c on K_v. At the base ℚ the only archimedean v is real, with ℚ_v = ℝ, so c = 1. A complex place w of the number field enters through n_w = 2. The case c = 2 is a base whose completion is ℂ, and that does not occur over ℚ.

Changed: `## Exact supplier contracts`, "From TauCetiRoadmap.GlobalFields", second bullet.
- Old: "at the base ℚ with Ω = ℂ (c = 1 at a real place, c = 2 at a complex one) or Ω = ℂ_p (c = 1), where every extension is separable".
- New: "at the base ℚ with Ω = ℂ or Ω = ℂ_p, where c = 1 (the completions of ℚ being ℝ and ℚ_p, each with its own absolute value inside Ω), a complex place w of the number field enters through n_w = 2 and a real one through n_w = 1, and every extension is separable".

Pattern search: I grepped the README, `Suggested.lean`, the unit and the design for every statement of c, of `c·n_w` and of the exponent. The other occurrences are all right and stay as they are:
- the unit's definition of c ("c = 2 when K_v is ℂ", a base with a complex completion);
- the unit's first Check (ℚ_v = ℝ, c = 1, ‖x‖_w = |τ(x)|²);
- the route of 3.5(e), which uses Ω = ℂ_p only.

No Check of the README uses the wrong exponent. The values are recomputed in the adversarial pass below.

## RT-LocalDifferentsThroughEmbeddings~1a/C01, RT-LocalDifferentsThroughEmbeddings~1b/N01 (small correction; format note) — disputed

Both ask for `GlobalFields §0.5` on the Needs lines of 3.5, 3.6 and 3.8, in place of "GlobalFields Layer 0 (its section on embeddings into an algebraically closed complete field)". a/C01 itself asks for this "once the unit is applied". That has not happened: GlobalFields on main still ends Layer 0 at §0.4. The worker applies the unit only at the port.

I tested the change on a scratch copy of the README, with only those three lines changed, against the same content checkout. The section check printed:

```
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddings/README.md:248: GlobalFields §0.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddings/README.md:276: GlobalFields §0.5: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/LocalDifferentsThroughEmbeddings/README.md:374: GlobalFields §0.5: mentioned in the README, never defined
sections: 3 finding(s) against 14f43417fd09 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

UNRESOLVED blocks, so the change would block the package. The present form still names one section, by its title, and not a whole layer. The exact id `GlobalFields §0.5` stands everywhere the check allows it: the Status lines of 3.5 and 3.6, the Layer 3 Dependencies paragraph, the Scope and the contract. The supplier edge is present either way: the dependency check reports 0 problems. Once the unit is on main, the three lines can carry the exact id.

## Small corrections and format notes applied

- **a/C02 (comparison locator).** Checked: display (2.2) is in the paragraph after Definition 2.8 (OAI26TSF lines 1016–1021). The O(1 + δ(H)) constants recur in the paragraphs after it on rounding (lines 1031–1034) and on scaling by one element (lines 1035–1043), all on p. 21 (page markers at lines 1003 and 1044, running head at line 1004).
  - Difference 2 now reads "display (2.2), in the paragraph after Definition 2.8, and the paragraphs after it on rounding and on scaling by one element, p. 21". This is slightly wider than the suggested wording because the scaling paragraph is the closest counterpart of 3.8(d).
  - For consistency: the References entry says "the paragraphs after it" and the manifest locator says "the paragraphs on rounding and on scaling".
- **a/C03, b/C03 (4.12 needs 1.2).** Added 1.2 to the Needs line of 4.12 and to the Layer 4 Dependencies paragraph. 1.2(a) states that ℚ(s) is a number field for every finite s ⊆ alg, which is what route (c) takes.
  - a/C03's second point: the Needs line of 2.4 now lists Tau Ceti `IsDedekindDomain.HeightOneSpectrum.multiplicity_differentIdeal_adicCompletionIntegers` and `IsDedekindDomain.HeightOneSpectrum.differentExponent_adicCompletion_eq_multiplicity_differentIdeal`, which its Remark uses. Both were checked at the pin: `RingTheory/DedekindDomain/Different/Completion.lean` line 208 and `NumberTheory/NumberField/LocalGlobal/Different/Exponent.lean` line 199, namespace `IsDedekindDomain.HeightOneSpectrum`.
- **a/N01 ("Dedekind's criterion").** MilneANT Theorem 3.35 (MilneANT lines 2665–2671) carries no name.
  - Route of 3.8(g), statement 2: now "the theorem that p ramifies in K exactly when it divides disc K".
  - Same pattern in the MilneANT `version_note` of `sources.toml`: now "the theorem that the ramified primes are those dividing the discriminant". There are no other occurrences.
- **a/N02 (unit Check L = K).** The Check now says that the count (one K-embedding, ι restricted to K, n_w = 1) is what the case tests. The extension of the second statement is ι itself, and the third statement reduces to the definition of c.
- **b/C01 (OAI26TSF also in the Conventions).** Definition 2.17 is on p. 37 (OAI26TSF line 1800; page marker at line 1789, running head 37 at line 1790).
  - Statuses bullet: OAI26TSF "serves only the comparison after Layer 4 and the last row of the table of words with other meanings above".
  - References entry: adds "and for Definition 2.17 (p. 37), in the Conventions".
  - Manifest `version_note`: names the Conventions row too. Its `cited_for` already listed "Conventions".
- **b/C02 (GlobalAndLocalRegisters' clauses).** Confirmed at the GlobalAndLocalRegisters head: its copy of DeligneWeightsAndPurity has §0.5 at line 180, a new §0.20 with clauses (v)–(vii) at lines 424–428, and Layer DWP.1 at line 450. The Scope bullet now reads "the clauses (v)–(vii) that GlobalAndLocalRegisters adds to DeligneWeightsAndPurity as a section of their own at the end of that roadmap's Layer DWP.0". I did not write the id §0.20, which only that open pull request defines.
- **b/N02 (3.6 names an unused declaration).** Removed `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq` from the Needs line of 3.6. Route (c) of 3.6 gets an embedding inducing each 𝔭 from the count n_𝔭 ≥ 1 of 3.5(e). The declaration stays named in the contract for GlobalFields §0.5 (as a special case at the pin, which carries the filed sentence on the tree's special cases of (A1)) and in "From Tau Ceti".

## The adversarial pass on the changed text

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract for GlobalFields §0.5 at the base ℚ, Ω = ℂ (F01) | ℚ(i), complex w, x = 1 + i; ℚ(√2), real w with σ(√2) = −√2, x = 1 + √2 | c = 1, n_w = 2: \|1 + i\|² = 2 = ‖1 + i‖ of GlobalFields §0.3's Check (the old c = 2 gave 4); c = 1, n_w = 1: \|1 − √2\| ≈ 0.414214, the real absolute value | holds after the change | the parenthesis rewritten |
| Same, Ω = ℂ_p | ℚ(i) at 2, x = 1 + i; ℚ(i) at 5, x = 2 + i | c = 1, n_w = 2: (2^(−1/2))² = 1/2 = ‖N(1 + i)‖_2 = ‖2‖_2; c = 1, n_w = 1: 1/5 or 1, the normalised values at (2 + i) and (2 − i) | holds | none |
| Unit Check L = K, w = v (a/N02) | ℚ at 5 into ℂ_5; ℚ at ∞ into ℂ; ℚ(i) at its complex place into ℂ, \|·\| usual | one embedding and n_w = 1 in each; c = 1, 1, 2; ‖x‖_v = \|ι(x)\|^(c·1) in each; the extension of ι\|_K to K_v is ι | holds; the count is the clause tested | wording only |
| 3.8(g) statement 2, classical input (a/N01) | ℚ(i): disc −4; p = 2, 3, 5 | 2 ∣ 4 and 2 ramifies; 3 ∤ 4, inert; 5 ∤ 4, split | holds; Milne Theorem 3.35 for O_K free over ℤ | name removed |
| 4.12(c) with 1.2(a) (C03) | x = √2; x = 0; x = 2^(1/3) | ℚ(√2), ℚ, ℚ(2^(1/3)) are number fields (finite s ⊆ alg); for x = 0 the function is 0 and its sum is 0 | holds | Needs line and Dependencies |
| 2.4 Remark with the two Tau Ceti names (a/C03) | ℚ(i) at 2; ℚ(√2) at 2 | 𝔇 = (2) = (1 + i)², v_𝔭 = 2, e = 2, d = 1, localDiff = log 2; 𝔇 = (2√2), v_𝔭 = 3, e = 2, d = 3/2, localDiff = (3/2)·log 2 ≈ 1.039721 | holds; agrees with the Checks of 2.4 | Needs line |
| 3.6(c) without `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq` (b/N02) | ℚ(i), x = 2, 𝔭 = (1 + i); ℚ(i) at 5 | 3.5(e) gives 2 embeddings at (1 + i): 2·(−log 2) = log(1/4) = log N(𝔭)^(−2); one embedding at each prime over 5 | holds; existence follows from n_𝔭 ≥ 1 | Needs line |
| Comparison, difference 2 (a/C02) | OAI26TSF page 21 | Definition 2.8 at line 1016, (2.2) at line 1021, rounding at lines 1031–1034, scaling at lines 1035–1043; markers 21 at line 1003, 22 at line 1044 | locator holds | locator rewritten |
| Statuses, References (b/C01) | OAI26TSF p. 37 | Definition 2.17 at line 1800 after marker 37 (line 1789), head "37" (line 1790) | holds | two sentences |
| Scope, GlobalAndLocalRegisters (b/C02) | DeligneWeightsAndPurity at that head | §0.5 at line 180; §0.20 (v)–(vii) at lines 424–428; Layer DWP.1 at line 450 | holds | one clause |

## Checks

- **Elaboration.** `lake env lean` on `Suggested.lean` from the content checkout: no errors, eight `declaration uses 'sorry'` warnings, at lines 98, 106, 183, 189, 240, 244, 250 and 257. `Suggested.lean` is not changed by this repair.
- **Signatures.** In a scratch copy I put `#check @name` for all 26 declarations and elaborated it once (no error). Each elaborated type agrees with `signatures.md` and with its README statement. Nothing changed.
- **Dependency check:**

  ```
  depcheck: 166 roadmaps, 976 edges, 0 problem(s)
  ```

- **Section check:**

  ```
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); EllipticCurveEnvironments (#9292 at 597216f)
  sections: 0 finding(s) against 14f43417fd09 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

- **Citations.** `roadmaps resolve` on the README finds no cross-roadmap citation and no Lean name missing.

## For the maintainer

- No Lean name changed, no id changed, and `additions.json` and the plan are unchanged. Only the text of the unit's second Check changed, so the unit keeps id 0.5 under GlobalFields Layer 0.
- The roadmaps that cite this one are unaffected.
- When the unit reaches GlobalFields on main, the three Needs lines that cite it by title may be rewritten as `GlobalFields §0.5` (see the disputed a/C01).

## Beyond the filed text

Nothing added: no target, layer, supplier, source or Check beyond the rewording of one Check of the unit.

## Doubts about the filed text

None.

## Filed text

| Filed section | Where | Outcome |
| --- | --- | --- |
| §4 | 2.4 | same; its Needs line now lists the two Tau Ceti declarations the filed Remark names |
| §6 | 3.6 | same; `TauCeti.exists_ringHom_padicAlgCl_padicPrime_eq`, which the filed Needs names as a special case of (A1) in the tree, stays named in the contract for GlobalFields §0.5 and leaves the Needs line of 3.6 |
| §8 | 3.8 | same; the route of statement 2 no longer calls Milne's Theorem 3.35 "Dedekind's criterion" |
| §12 | 4.12 | same; its Needs line now lists 1.2 |
| §13 | Relation to the manuscript | reworded: the manuscript's approximation, filed as lines of the tex source, is located at display (2.2) and the paragraphs after it on rounding and scaling, p. 21 |
| (A1) | GlobalFields §0.5 (unit) and its contract | same; the statement is as filed, including "c = 2 when K_v ≅ ℂ"; the contract's sentence on the base ℚ now says c = 1 (finding b/F01, which corrects the README's application, not the filed statement); one Check of the unit reworded |
