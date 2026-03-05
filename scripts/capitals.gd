extends Node

var cities = [
	{ "name": "Bern", 		"country": "Zwitserland",		"x": -504, 	"y": 1958 },
	{ "name": "Luxemburg", 	"country": "Luxemburg",			"x": -728, "y": 1354 },
	{ "name": "Madrid", 	"country": "Spanje",			"x": -2608, "y": 3435 },
	{ "name": "Lissabon", 	"country": "Portugal",			"x": -3656, "y": 3830 },
	{ "name": "Parijs", 	"country": "Frankrijk",			"x": -1406, "y": 1518 },
	{ "name": "Brussel", 	"country": "België",			"x": -1039, "y": 1077 },
	{ "name": "Amsterdam", 	"country": "Nederland",			"x": -927, "y": 748 },
	{ "name": "Berlijn", 	"country": "Duitsland",			"x": 543, "y": 703 },
	{ "name": "Londen", 	"country": "Groot Brittanië",	"x": -1805, "y": 936 },
	{ "name": "Dublin", 	"country": "Ierland",			"x": -2854, "y": 521 },
	{ "name": "Kopenhagen", "country": "Denemarken",		"x": 390, "y": 11 },
	{ "name": "Oslo", 		"country": "Noorwegen",			"x": 81, "y": -893 },
	{ "name": "Stokholm", 	"country": "Zweden",			"x": 1282, "y": -772 },
	{ "name": "Helsinki", 	"country": "Finland",			"x": 2396, "y": -951 },
	{ "name": "Moskou", 	"country": "Rusland",			"x": 4634, "y": 2 },
	{ "name": "Warschau", 	"country": "Polen",				"x": 1878, "y": 772 },
	{ "name": "Minsk", 		"country": "Wit-Rusland",		"x": 2986, "y": 405 },
	{ "name": "Riga", 		"country": "Letland",			"x": 2319, "y": -266 },
	{ "name": "Vilnius", 	"country": "Litouwen",			"x": 2574, "y": 229 },
	{ "name": "Tallin", 	"country": "Estland",			"x": 2374, "y": -795 },
	{ "name": "Rome", 		"country": "Italië",			"x": 418, "y": 3097 },
	{ "name": "Praag",		"country": "Tsjechië",			"x": 745, "y": 1245 },
	{ "name": "Bratislava", "country": "Slowakije",			"x": 1234, "y": 1680 },
	{ "name": "Wenen", 		"country": "Oostenrijk",		"x": 1102, "y": 1670 },
	{ "name": "Tirana", 	"country": "Albanië",			"x": 1793, "y": 3225 },
	{ "name": "Budapest", 	"country": "Hongarije",			"x": 1596, "y": 1822 },
	{ "name": "Kiev", 		"country": "Oekraïne",			"x": 3582, "y": 1171 },
	{ "name": "Chisinau", 	"country": "Moldavië",			"x": 3366, "y": 1937 },
	{ "name": "Lubljana", 	"country": "Slovenië",			"x": 783, "y": 2148 },
	{ "name": "Belgrado", 	"country": "Servië",			"x": 1873, "y": 2438 },
	{ "name": "Vaduz", 		"country": "Liechtenstein",		"x": -147, "y": 1932 },
	{ "name": "Zagreb", 	"country": "Kroatië",			"x": 1051, "y": 2214 },
	{ "name": "Sarajevo", 	"country": "Bosnië en Herzegovina",	"x": 1500, "y": 2651 },
	{ "name": "Podgorica", 	"country": "Montenegro",		"x": 1680, "y": 2972 },
	{ "name": "Pristina", 	"country": "Kosovo",			"x": 2028, "y": 2922 },
	{ "name": "Skopje", 	"country": "Noord-Macedonië",	"x": 2084, "y": 3074 },
	{ "name": "Sofia",	 	"country": "Bulgarije",			"x": 2428, "y": 2918 },
	{ "name": "Athene", 	"country": "Griekenland",		"x": 2565, "y": 3997 },
	{ "name": "Boekarest", 	"country": "Roemenië",			"x": 2913, "y": 2523 },
	{ "name": "Reykjavik", 	"country": "IJsland",			"x": -2720, "y": -1339 },
	{ "name": "Ankara", 	"country": "Turkije",			"x": 4258, "y": 3545 },
	{ "name": "Valetta", 	"country": "Malta",				"x": 803,  "y": 4475 },
	{ "name": "Andora La Vela", "country": "Andora",		"x": -1603, "y": 2963 },
	{ "name": "Glasgouw", 	"country": "Schotland",			"x": -2451, "y": -25 },
	{ "name": "Belfast", 	"country": "Noord-Ierland",		"x": -2765, "y": 242 },
]

func getItem(index):
	return cities[index]

func size():
	return cities.size()

func shuffle():
	cities.shuffle()

func save():
	var file = FileAccess.open("user://capitals.json", FileAccess.WRITE)
	var json = JSON.new()
	var json_string = json.stringify(cities)
	file.store_line(json_string)
	file.close()
	pass

func all():
	return cities
