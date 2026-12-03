# Fields: product id ! name ! maximum price ! minimum price ! date
BEGIN {
    FS = "!"
    OFS = "\t"
    print "Код", "Товар", "Макс. цена", "Мин. цена", "Скидка, % от макс.", "Наценка, % от мин."
}
($3 + 0) > 20 {
    name = $2
    sub(/^[[:space:]]+/, "", name)
    sub(/[[:space:]]+$/, "", name)
    maximum = $3 + 0
    minimum = $4 + 0
    discount = 100 * (maximum - minimum) / maximum
    markup = 100 * (maximum - minimum) / minimum
    printf "%s\t%s\t%.2f\t%.2f\t%.2f\t%.2f\n", $1, name, maximum, minimum, discount, markup
    discounts += discount
    markups += markup
    count++
}
END {
    printf "Количество товаров: %d\n", count
    if (count) {
        printf "Средняя скидка (от максимальной цены): %.2f%%\n", discounts / count
        printf "Средняя наценка (от минимальной цены): %.2f%%\n", markups / count
    } else print "Средний процент не определён: нет подходящих товаров."
}
