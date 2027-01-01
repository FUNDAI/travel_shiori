$ErrorActionPreference = 'Stop'

Write-Host '==> [1/4] Running typecheck...' -ForegroundColor Cyan
npm run typecheck
if ($LASTEXITCODE -ne 0) {
  Write-Error "typecheck failed with exit code $LASTEXITCODE"
  exit $LASTEXITCODE
}

Write-Host '==> [2/4] Running lint...' -ForegroundColor Cyan
npm run lint
if ($LASTEXITCODE -ne 0) {
  Write-Error "lint failed with exit code $LASTEXITCODE"
  exit $LASTEXITCODE
}

Write-Host '==> [3/4] Running test...' -ForegroundColor Cyan
npm run test
if ($LASTEXITCODE -ne 0) {
  Write-Error "test failed with exit code $LASTEXITCODE"
  exit $LASTEXITCODE
}

Write-Host '==> [4/4] Running build...' -ForegroundColor Cyan
npm run build
if ($LASTEXITCODE -ne 0) {
  Write-Error "build failed with exit code $LASTEXITCODE"
  exit $LASTEXITCODE
}

Write-Host '==> All verification checks passed.' -ForegroundColor Green
