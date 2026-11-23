package main

import "fmt"

func main() {
	// fmt.Println("Hello World")

	// var idade int64 = 20
	
	// if(idade > 18) {
	// 	fmt.Println("Maior de Idade")
	// }else{
	// 	fmt.Println("Menor de Idade")
	// }

	// var number int64 = 20

	// for i := range number {
	// 	fmt.Println("Número: ", i)
	// } 

	// ints := map[string]int64{
    //     "first":  34,
    //     "second": 12,
    // }
	// floats := map[string]float64{
    //     "first":  35.98,
    //     "second": 26.99,
    // }
	// fmt.Printf("Generic Sums: %v and %v\n",
    // basic_sum[string, int64](ints),
    // basic_sum[string, float64](floats))
	fmt.Printf("sum: %v\n", basic_sum[int64](12))
}

func basic_sum[n comparable, number int64](num number) number {
	var s number

	for n := range num {
		fmt.Printf("%v\n", n)
		s += n
	}
	return s
}