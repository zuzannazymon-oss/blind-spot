extends NavigationRegion2D  # tu powstaje mapa przejsc dla kota

func _ready() -> void:  # przygotowuje mape gdy pokoj jest gotowy
	var mapa := NavigationPolygon.new()  # tworze pusta mape
	var geometria := NavigationMeshSourceGeometryData2D.new()  # tu zbieram ksztalty scian i podlogi

	# sciany i rozmiar kota
	var kolizja_kota: CircleShape2D = $"../Straznik/Kolizja".shape  # pobieram kolko ktore okresla rozmiar kota
	mapa.agent_radius = ceilf(kolizja_kota.radius) + 2  # zaokraglam promien kota w gore i dodaje dwa piksele luzu
	mapa.parsed_geometry_type = NavigationPolygon.PARSED_GEOMETRY_STATIC_COLLIDERS  # biore pod uwage nieruchome przeszkody
	var sciany = $"../BlokWiezienny/Sciany"  # znajduje sciany w pokoju
	NavigationServer2D.parse_source_geometry_data(mapa, geometria, sciany)  # wczytuje ksztalty tych scian

	# obrys podlogi
	var szerokosc: int = ProjectSettings.get_setting("display/window/size/viewport_width")  # odczytuje szerokosc planszy
	var wysokosc: int = ProjectSettings.get_setting("display/window/size/viewport_height")  # odczytuje wysokosc planszy

	geometria.add_traversable_outline(PackedVector2Array([  # obrysowuje podloge po kolei po jej rogach
		Vector2(0, 0),  # lewy gorny rog
		Vector2(szerokosc, 0),  # prawy gorny rog
		Vector2(szerokosc, wysokosc),  # prawy dolny rog
		Vector2(0, wysokosc)  # lewy dolny rog
	]))

	# gotowa mapa przejsc
	NavigationServer2D.bake_from_source_geometry_data(mapa, geometria)  # obliczam gdzie kot sie zmiesci
	navigation_polygon = mapa  # przypisuje gotowa mape do pokoju
