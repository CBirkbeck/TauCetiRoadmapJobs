# FIX-RT-CrystalsAndSyntomicWindowsPartV~2

Repair of red-team round 2 (passes a and b) of CrystalsAndSyntomicWindowsPartV. Both passes accepted the
roadmap and raised no finding: pass a one small correction and one format note, pass b one format note.
All three are applied; each has its section below. Only `README.md` changed; `Suggested.lean`,
`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and the two units are as they were.

## RT-CrystalsAndSyntomicWindowsPartV~2a/C01 (small correction) — applied

Scope and ownership, last sentence: "It does not treat the instance routes of (FP) and (Det)." → "It does
not treat the formal library's instance routes of (FP) and (Det); the form of §2.2 (f) without the inputs
takes both from the sections named there."

## RT-CrystalsAndSyntomicWindowsPartV~2a/N01 (format note) — applied

"filed target" removed in all three places. Summary: "FunctionFieldLeadingTermsPartIII, whose filed target
applies the trace identity" → "…, which applies the trace identity" (still introduced as one of "the planned
roadmaps"). Downstream consumers: "a planned roadmap, applies by its filed target the trace identity" → "a
planned roadmap, applies the trace identity". Scope: "whose subject, by its filed target, includes" → "whose
subject includes".

## RT-CrystalsAndSyntomicWindowsPartV~2b/N01 (format note) — applied

Summary, trace headline: after "…and the image and degree theorems for isogenies" added ", and as these three
follow, for abelian varieties over finite fields, from theorems of NeronModelsAndHeightsPartII,
AbelianSchemesAndArithmeticModuli and AbelianDualityAndLifting, it also holds with none of them assumed." The
Summary carries no locator, so the clause names the roadmaps only and leaves the section ids to §2.2 (f).

## Evidence and pattern search

**2a/C01.** The paragraph "Without the inputs" of §2.2 (f) takes (FP) from NeronModelsAndHeightsPartII §1.6
and (Det) from AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10 and A6.11; the Provenance says the formal
library's closed terms of (Det) and (FP) take its Weil statements, its Gysin sequence and its resolution
statement as arguments. So the old sentence was true of those closed terms only, and the new one says so. Other
places that speak of the routes of the inputs: the Provenance bullet "The inputs" (describes the closed terms,
already explicit) and the entries of Scope and the Tau Ceti/supplier contracts that say "used by the form of
§2.2 (f) without the inputs" (consistent). No other change.

**2a/N01.** Pattern search for "filed" over `README.md` and `Suggested.lean`: the three places above were the
only ones. The round-1 repair (1a/C01) had introduced "filed target" to mark the consumers as planned; "a planned
roadmap" / "the planned roadmaps" stays at each place and carries that alone. The sentence on
FunctionFieldLeadingTermsPartIII stays true: its board target lists "CrystalsAndSyntomicWindowsPartV … 2.2(e),
the crystalline trace identity" among what it uses (`packages/FunctionFieldLeadingTermsPartIII/target.md`).

**2b/N01.** The clause restates, without locators, what §2.2 (f) "Without the inputs" already proves and what
`charpoly_eq_scaleRoots_of_degree_dvd_det` states. Each input was re-checked at its owner:
NeronModelsAndHeightsPartII §1.6 (package head, "for every finite field `k` and every good commutative group
`G` over `k`, the theorem of §1.1 (b) holds … the Frobenius-polynomial hypothesis §1.1 (c) holds");
AbelianSchemesAndArithmeticModuli §A6.10 (the constant coefficient of `P_α` is `deg α`) and §A6.11
(`P_α(X) = det(X − V_ℓ α | V_ℓ A)` for `ℓ` different from the characteristic), on main, which with §§A4.1 and
A6.1 give the three clauses of (Det); AbelianDualityAndLifting §2.3 (accepted package head), the fourteen
clauses of the isogeny theory over a field, seven cited and the others proved there. The filed statuses of
§2.2 (b), (c) and (e) are not touched: the clause concerns the headline (f), whose form without the inputs is
an addition of round 1. The third headline's "the six inputs of the first two headlines" still reads right,
since the second headline still names its three. Pattern: the guide to the layers and the Acceptance-test
bullet were read; the first already describes (f) without conditions, the second already says that
`Suggested.lean` states (f) without the three inputs; no other place reads the trace headline as conditional
only.

## Adversarial pass of the changed sentences

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary clause (2b/N01): the three inputs hold for abelian varieties over finite fields | `E : y² = x³ + x + 1` over `𝔽_5` | (FP): `#E(𝔽_5) = 9`, `P_E = X² + (3/5)X + 1/5`, `P_E(1) = 9/5 = #E(𝔽_5)/5`; (Det): `deg [2] = 4`, `P_[2](0) = (0 − 2)² = 4 = det V_ℓ([2])`; `f = 0`: `deg 0 = 0 = det 0`; (Isog), surjectivity criterion: `[2]` onto, `dim 1 ≤ 1`, an isogeny | true | none |
| Summary clause, conclusion without the inputs | the same `E`, `q = 5` | `b_E = X² + 3X + 5 = 25 · P_E(X/5)`; `q · tr E = 5 · (−3/5) = −3 = a_5(E)` (`9 = 5 + 1 − a`) | true | none |
| Summary clause, `g = 0` | `G = Spec k` | (FP): `P = 1`, count `1 = ` empty product; (Det): `V_ℓ = 0`, empty determinant `1 = deg id`; trace `0 = q · 0` | true | none |
| Scope sentence (2a/C01) | the paragraph "Without the inputs" | names NeronModelsAndHeightsPartII §1.6 for (FP) and AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10, A6.11 for (Det): both inputs taken from named sections; the closed terms of the Provenance use the formal library's Weil statements, Gysin sequence and resolution statement, none cited by this roadmap | true | none |
| Consumers (2a/N01) | the target of FunctionFieldLeadingTermsPartIII; the design of FunctionFieldLeadingTermsPartIV (board) | Part III lists §2.2 (e); Part IV lists "CrystalTrace (CrystalsAndSyntomicWindowsPartV §2.2 (e))" (as pass b checked) | true | none |

No Check, worked example or Lean statement uses the changed sentences; none needed recomputation.

## Checks

**Elaboration** (`lake env lean packages/CrystalsAndSyntomicWindowsPartV/Suggested.lean`, run from the content
checkout; the file is unchanged): exit 0, 14 s; four warnings `declaration uses 'sorry'`, at lines 95, 111, 139
and 206 (the four theorems), no error. The elaborated types are unchanged (the file was not edited), so the
`#check @` comparison of round 1 stands; `signatures.md` of this round shows the same seven types.

**Dependency check:**

```
depcheck: 158 roadmaps, 1039 edges, 0 problem(s)
```

**Section check:**

```
sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Supplier citations of changed sections.** No section with a `*Needs:*` line changed: the edits are in the
Summary, the Downstream consumers and Scope and ownership. The table is given for the roadmaps the changed
sentences name.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | NeronModelsAndHeightsPartII §1.6 (named, no locator in the Summary) | yes, package head | yes | the Frobenius-polynomial theorem for every good commutative group over every finite field |
| Summary | AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10, A6.11 (named) | yes, main | yes | rank `2g` of `V_ℓ`, degree, `P_α(0) = deg α`, `P_α = det(X − V_ℓ α)` |
| Summary | AbelianDualityAndLifting §2.3 (named) | yes, accepted package head | yes | the isogeny theory over a field |
| Scope | NeronModelsAndHeightsPartII §1.6; AbelianSchemesAndArithmeticModuli §§A4.1, A6.1, A6.10, A6.11 (through §2.2 (f)) | yes | yes | as above |

## Beyond the filed text

The Summary now says that the trace headline also holds with none of its three inputs assumed; this is the
form of §2.2 (f) added in round 1, not a filed statement.

## Doubts about the filed text

None.

## For the maintainer

- No Lean name, section id or addition id changed; nothing other roadmaps cite is affected.
- Ownership against open pull requests: not searched again this round; no new object was introduced.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Why it matters (end goal and the two consumers) | Summary, Downstream consumers | same end goal; the consumers still called planned roadmaps, "filed target" dropped (2a/N01) |
| Owned elsewhere: TransferToTheTorus §1(c), the trace sum | Scope and ownership | same as before (the sum written out in §2.2 (e)); "by its filed target" dropped (2a/N01) |
| §2 (b) and the recovery lemma | Summary, trace headline | same; the Summary adds that its form (f) also holds without the inputs (2b/N01), the filed status of (b) unchanged |
