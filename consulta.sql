--a. ¿Cuántas canciones ha compuesto “JUANES”?
SELECT COUNT(*)  AS TotalCanciones FROM Compositor
	WHERE CHARINDEX('JUANES', Nombre) > 0;

--b. ¿Qué interpretaciones se tienen de la canción “Lluvia” y en qué ritmos?
SELECT I.*, C.Titulo, R.Ritmo 
	FROM Interpretacion I 
	JOIN Cancion  C ON I.IdCancion=C.Id
	JOIN Ritmo R ON I.IdRitmo=R.Id
WHERE C.Titulo = 'Lluvia'

--c. ¿Qué canciones hay con el mismo Intérprete y Compositor del ritmo “Balada”?
--Tener en cuenta que solo aplica para solistas y que el nombre del compositor 
--viene completo (nombre de pila y seudónimo) mientras que el del interprete es el  seudónimo solamente
	SELECT DISTINCT C.Titulo Cancion, I.Id Id_Interpretacion, IT.Id Id_Interprete,
		IT.Nombre Interprete, 
		CP.Nombre Compositor,
		R.Ritmo
		FROM Cancion C
		JOIN Interpretacion I ON C.Id = I.IdCancion
		JOIN Ritmo R ON I.IdRitmo= R.Id
		JOIN Interprete IT ON I.IdInterprete= IT.Id
		JOIN Tipo T ON IT.IdTipo = T.Id
		JOIN CancionCompositor CC ON C.Id = CC.IdCancion
		JOIN Compositor CP ON CC.IdCompositor = CP.Id
		WHERE R.Ritmo ='Balada' 
		AND T.Tipo = 'solista'
		AND CHARINDEX(IT.Nombre, CP.Nombre)>0


--d. ¿Listar los países que tienen grupos del ritmo “Salsa”?
	SELECT DISTINCT P.Pais
		FROM Interpretacion I 
		JOIN Interprete IT ON I.IdInterprete= IT.Id
		JOIN Ritmo R ON I.IdRitmo = R.Id
		JOIN Pais P ON IT.IdPais = P.Id
		JOIN Tipo T ON IT.IdTipo= T.Id
		WHERE T.Tipo = 'Grupo'
		AND R.Ritmo = 'Salsa' 

--e. ¿Quiénes interpretan las canciones “Candilejas” y “Malaguena”?
SELECT C.Titulo Cancion, IT.Nombre Interprete
	FROM Interpretacion I
	JOIN Cancion C ON I.IdCancion= C.Id
	JOIN Interprete IT ON I.IdInterprete = IT.Id
	WHERE C.Titulo = 'Candilejas' OR C.Titulo = 'Malaguena'

--f.Listar artistas que son intérpretes y compositores a la vez y con cuantas canciones compuestas e interpretadas
	SELECT IT.Nombre Artista, COUNT (DISTINCT C.Id) Canciones
		FROM Cancion C
		JOIN Interpretacion I ON C.Id = I.IdCancion
		JOIN CancionCompositor CC ON C.Id= CC.IdCancion
		JOIN Compositor CP  ON CC.IdCompositor = CP.Id
		JOIN Interprete IT ON I.IdInterprete = IT.Id
		WHERE CHARINDEX(IT.Nombre, CP.Nombre) > 0
		GROUP BY IT.Nombre;
