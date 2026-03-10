
function Get-LunarDate {
    param (
        [DateTime]$Date = (Get-Date)
    )

    try {
        $calendar = New-Object System.Globalization.ChineseLunisolarCalendar
        
        $year = $calendar.GetYear($Date)
        $month = $calendar.GetMonth($Date)
        $day = $calendar.GetDayOfMonth($Date)
        $leapMonth = $calendar.GetLeapMonth($year)
        
        $isLeap = $false
        $displayMonth = $month
        
        if ($leapMonth -gt 0) {
            if ($month -eq $leapMonth) {
                $isLeap = $true
                $displayMonth = $month - 1
            }
            elseif ($month -gt $leapMonth) {
                $displayMonth = $month - 1
            }
        }

        # Zodiac Calculation (Rat, Ox, etc.)
        $zodiacs = @("鼠", "牛", "虎", "兔", "龙", "蛇", "马", "羊", "猴", "鸡", "狗", "猪")
        # 1900 was Rat (Year 1900 % 12 = 4). So (Year - 4) % 12 should be index.
        # But wait, 1900 is Rat.
        # 1900 % 12 = 4. 
        # Index 0 is Rat.
        # So ($year - 4) % 12 might work?
        # Let's check: 2024 is Dragon. 2024 % 12 = 8.
        # (2024 - 4) % 12 = 2020 % 12 = 4.
        # Rat(0), Ox(1), Tiger(2), Rabbit(3), Dragon(4).
        # Yes, ($year - 4) % 12 is correct index.
        # Handle negative result if year < 4 (unlikely but good practice)
        $zodiacIndex = ($year - 4) % 12
        if ($zodiacIndex -lt 0) { $zodiacIndex += 12 }
        $zodiac = $zodiacs[$zodiacIndex]

        return [PSCustomObject]@{
            Year = $year
            Month = $displayMonth
            Day = $day
            IsLeapMonth = $isLeap
            Zodiac = $zodiac
            Formatted = "{0}年 ({1}年) {2}{3}月{4}日" -f $year, $zodiac, $(if($isLeap){"闰"}else{""}), $displayMonth, $day
        }
    }
    catch {
        return $null
    }
}
