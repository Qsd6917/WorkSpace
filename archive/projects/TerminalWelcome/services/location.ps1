
function Get-Location {
    try {
        $response = Invoke-RestMethod -Uri "http://ip-api.com/json/" -ErrorAction Stop -TimeoutSec 5
        if ($response.status -eq 'success') {
            return $response
        }
        return $null
    }
    catch {
        return $null
    }
}
