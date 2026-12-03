BEGIN { FS = ":" }
{
    sub(/\r$/, "")
    address = toupper($3)
    if (address ~ /(^|[[:space:]])(ST|STREET|RD|ROAD|AVE|AVENUE|BLVD|BOULEVARD|PL|PLACE|LN|LANE|CT|COURT|DR|DRIVE|WAY|CIR|CIRCLE|LANDING)\.?([[:space:]]|$)/) {
        print
        count++
    }
}
END { printf "Количество покупателей: %d\n", count }
