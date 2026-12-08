# Build changes made in the port

The files under `Solution/` are copies of Boris Alexeev's lean-proofs repository at commit
8822f7ddef30fadbd92e1c6ab4ed897af356af5e (Lean and Mathlib v4.33.0), given the `module` header and
renamed under `Solution.` (see each file's notice). To build against Mathlib v4.35.0-rc2 the lines
below were changed. None changes a statement or a definition's meaning:

- In Mathlib v4.35.0-rc2 the unprimed `Finset` product lemmas are the ordered-monoid versions; the
  ordered-semiring versions used on `ℝ` are the `₀` lemmas.
- Under the module system a public definition may not refer to a `private` one, so the few
  `private` declarations that public definitions use were made public.
- Other lines replace a renamed Mathlib lemma, or a tactic step that the newer Mathlib already
  closes, as shown.

The complete diff against the mechanical copy:

```diff
diff -r -U0 Solution/ErdosProblems/Erdos54/CyclicGrowthTail.lean Solution/ErdosProblems/Erdos54/CyclicGrowthTail.lean
--- Solution/ErdosProblems/Erdos54/CyclicGrowthTail.lean	2026-12-08 19:30:01.729110657 +0000
+++ Solution/ErdosProblems/Erdos54/CyclicGrowthTail.lean	2026-12-08 19:21:30.156745997 +0000
@@ -94 +94 @@
-      norm_num
+      all_goals norm_num
diff -r -U0 Solution/ErdosProblems/Erdos54/FiniteSums.lean Solution/ErdosProblems/Erdos54/FiniteSums.lean
--- Solution/ErdosProblems/Erdos54/FiniteSums.lean	2026-12-08 19:30:01.727162596 +0000
+++ Solution/ErdosProblems/Erdos54/FiniteSums.lean	2026-12-08 19:21:30.155982653 +0000
@@ -45 +45 @@
-  simp [Finset.subsetSum]
+  ext n; simp [Finset.mem_subsetSum_iff, eq_comm]
diff -r -U0 Solution/ErdosProblems/Erdos54/MertensLower.lean Solution/ErdosProblems/Erdos54/MertensLower.lean
--- Solution/ErdosProblems/Erdos54/MertensLower.lean	2026-12-08 19:30:01.721590419 +0000
+++ Solution/ErdosProblems/Erdos54/MertensLower.lean	2026-12-08 19:21:30.156382767 +0000
@@ -32 +32 @@
-private noncomputable def roughMertensRealConstant : ℝ :=
+noncomputable def roughMertensRealConstant : ℝ :=
@@ -35 +35 @@
-private theorem roughMertensRealConstant_pos : 0 < roughMertensRealConstant :=
+theorem roughMertensRealConstant_pos : 0 < roughMertensRealConstant :=
@@ -38 +38 @@
-private theorem partialEulerProduct_le_roughMertensRealConstant
+theorem partialEulerProduct_le_roughMertensRealConstant
diff -r -U0 Solution/UnitFractions/ForMathlib/BasicEstimates.lean Solution/UnitFractions/ForMathlib/BasicEstimates.lean
--- Solution/UnitFractions/ForMathlib/BasicEstimates.lean	2026-12-08 19:30:01.726203250 +0000
+++ Solution/UnitFractions/ForMathlib/BasicEstimates.lean	2026-12-08 19:20:43.968619782 +0000
@@ -122 +122 @@
-  refine Finset.one_le_prod ?_
+  refine Finset.one_le_prod₀ ?_
@@ -986 +986 @@
-  exact Finset.prod_le_prod_of_subset_of_one_le h hs hf
+  exact Finset.prod_le_prod_of_subset_of_one_le₀ h hs hf
@@ -1000 +1000 @@
-  refine (Finset.prod_le_prod_of_subset_of_le_one hsubset ?_ ?_).trans ?_
+  refine (Finset.prod_le_prod_of_subset_of_le_one₀ hsubset ?_ ?_).trans ?_
@@ -1012 +1012 @@
-  refine (Finset.prod_le_prod ?_ ?_).trans ((Finset.prod_const K).trans_le ?_)
+  refine (Finset.prod_le_prod₀ ?_ ?_).trans ((Finset.prod_const K).trans_le ?_)
@@ -2911 +2911 @@
-  refine Finset.prod_le_prod (fun i hi => (inv_pos.2 (hpos i (Finset.mem_filter.mp hi).2)).le)
+  refine Finset.prod_le_prod₀ (fun i hi => (inv_pos.2 (hpos i (Finset.mem_filter.mp hi).2)).le)
diff -r -U0 Solution/UnitFractions/ForMathlib/Misc.lean Solution/UnitFractions/ForMathlib/Misc.lean
--- Solution/UnitFractions/ForMathlib/Misc.lean	2026-12-08 19:30:01.726507076 +0000
+++ Solution/UnitFractions/ForMathlib/Misc.lean	2026-12-08 19:20:03.451839981 +0000
@@ -125 +125 @@
-  simpa using (Finset.one_le_prod (s := s) (f := f) h1)
+  simpa using (Finset.one_le_prod₀ (s := s) (f := f) h1)
```
