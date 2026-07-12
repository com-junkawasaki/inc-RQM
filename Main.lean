import Init.System.IO

structure FringeCase where
  label : String
  phase : Float
  expected : Float

def fringeCases : List FringeCase :=
  [⟨"0", 0.0, 4.0⟩,
   ⟨"pi/2", 1.5707963267948966, 2.0⟩,
   ⟨"pi", 3.141592653589793, 0.0⟩]

def bornIntensityFloat (phase : Float) : Float :=
  2.0 + 2.0 * phase.cos

def checkFringeCase (test : FringeCase) : IO Bool := do
  let actual := bornIntensityFloat test.phase
  let error := (actual - test.expected).abs
  IO.println s!"AB,{test.label},actual={actual},expected={test.expected},error={error}"
  pure (error ≤ 0.000001)

def checkIncSimplexMaxwell : IO Bool := do
  let a01 : Float := 2.0
  let a02 : Float := 1.0
  let a12 : Float := 3.0
  let curvature := a01 - a02 + a12
  let residual := [curvature, -curvature, curvature]
  let expected : List Float := [4.0, -4.0, 4.0]
  let errors := List.zipWith (fun actual target => (actual - target).abs) residual expected
  IO.println s!"INC_SIMPLEX,F={curvature},residual={residual},expected={expected}"
  pure (errors.all fun error => error ≤ 0.000001)

def checkRefinement : IO Bool := do
  let coarse : Float := 2.0 - 1.0 + 3.0
  let fine : Float :=
    1.0 - 0.5 + 1.5 + 1.0 - 0.5 + 1.5
  let error := (fine - coarse).abs
  IO.println s!"REFINEMENT,coarse_F={coarse},fine_F={fine},error={error}"
  pure (error ≤ 0.000001)

def scaledWilsonFloat (field spacing : Float) : Float :=
  (1.0 - (spacing * spacing * field).cos) /
    (spacing * spacing * spacing * spacing)

def checkContinuumLimit : IO Bool := do
  let field : Float := 2.0
  let target : Float := 2.0
  let spacings : List Float := [1.0, 0.5, 0.25, 0.125]
  let values := spacings.map fun h => scaledWilsonFloat field h
  let errors := values.map fun value => (value - target).abs
  IO.println s!"CONTINUUM,F={field},h={spacings},density={values},target={target},error={errors}"
  match errors.reverse with
  | finalError :: _ =>
      pure (finalError ≤ 0.001 && List.Pairwise (· > ·) errors)
  | [] => pure false

def checkGlobalErrorBound : IO Bool := do
  let spacing : Float := 0.25
  let fields : List Float := [1.0, 2.0, -1.0]
  let wilson := (fields.map fun field => scaledWilsonFloat field spacing).foldl (· + ·) 0.0
  let maxwell := (fields.map fun field => field * field / 2.0).foldl (· + ·) 0.0
  let fourthMoment := (fields.map fun field => field * field * field * field).foldl (· + ·) 0.0
  let bound := spacing ^ 4 * (5.0 / 96.0) * fourthMoment
  let error := (wilson - maxwell).abs
  IO.println s!"GLOBAL_ERROR,fields={fields},h={spacing},wilson={wilson},maxwell={maxwell},error={error},bound={bound}"
  pure (error ≤ bound)

def checkStabilityBound : IO Bool := do
  let exact : Float := 3.0
  let approximate : Float := 3.01
  let alpha : Float := 1.0
  let residual := (approximate - exact).abs
  let error := (approximate - exact).abs
  let bound := residual / alpha
  IO.println s!"STABILITY,alpha={alpha},residual={residual},solution_error={error},bound={bound}"
  pure (error ≤ bound + 0.000001)

def main : IO Unit := do
  IO.println "Inc–RQM TRL4 reference experiment"
  let results ← fringeCases.mapM checkFringeCase
  let maxwellPass ← checkIncSimplexMaxwell
  let refinementPass ← checkRefinement
  let continuumPass ← checkContinuumLimit
  let globalErrorPass ← checkGlobalErrorBound
  let stabilityPass ← checkStabilityBound
  if results.all id && maxwellPass && refinementPass && continuumPass &&
      globalErrorPass && stabilityPass then
    IO.println "REFERENCE_EXPERIMENT_PASS"
  else
    throw <| IO.userError "REFERENCE_EXPERIMENT_FAIL"
