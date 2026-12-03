-- Projet SQL Chinnok : requêtes

--1.  Requête affichant les clients (leurs noms complets, ID client et pays)  non originaires des USA.

select FirstName || ' ' || LastName AS NomClient,
	   CustomerId,
       Country
FROM Customer 
WHERE Country != "USA";

--2. Requête affichant uniquement les clients originaire du Brésil.

select *
FROM Customer 
WHERE Country = "Brazil";

--3. Requête affichant les factures des clients originaires du Brésil.
--3.1. Ma réponse qui marche très bien.

select FirstName, LastName, InvoiceId, InvoiceDate, BillingCountry
FROM Customer, Invoice
WHERE Customer.CustomerId == Invoice.CustomerId AND Country == "Brazil";

--3.2. Une requête mieux adaptée (INNER JOIN) après correction.

select FirstName || ' ' || LastName AS NomClient, 
       InvoiceId, 
	   InvoiceDate, 
	   BillingCountry
FROM Customer
INNER JOIN Invoice
ON Customer.CustomerId == Invoice.CustomerId
WHERE Country == "Brazil";

--4. Requête affichant uniquement les employés qui sont des Agents de Vente.

select *
FROM Employee 
WHERE Title = "Sales Support Agent";

--5. Requête affichant une liste UNIQUE des pays de facturation présents dans la table Invoice.

select DISTINCT BillingCountry
FROM Invoice;

--6. Requête affichant les factures associées à chaque agent de vente.

SELECT Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
	   Invoice.*
FROM Invoice
INNER JOIN Customer ON Invoice.CustomerId = Customer.CustomerId
INNER JOIN Employee ON Customer.SupportRepId = Employee.EmployeeId;

--7. Requête affichant le total de chaque facture, le nom du client, le pays et le nom de l'agent de vente.

SELECT Customer.FirstName || ' ' || Customer.LastName AS NomClient,
	   Customer.Country,
	   Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
	   Invoice.Total
FROM Invoice
INNER JOIN Customer ON Invoice.CustomerId = Customer.CustomerId
INNER JOIN Employee ON Customer.SupportRepId = Employee.EmployeeId;

--8. Requête affichant le nombre de factures en 2021 et 2023 et les montants totaux des ventes pour chacune de ces années.

SELECT strftime('%Y', InvoiceDate) AS Annee,
       COUNT(*) AS NbFacture,
	   SUM(Invoice.Total) AS VentesTotales
FROM Invoice 
WHERE strftime('%Y', InvoiceDate) IN ('2021' , '2023')
GROUP BY Annee;

--9. Requête affichant le nombre d'articles (line items) pour l'ID de facture 37.

SELECT COUNT(*) AS NbArticles
FROM InvoiceLine
WHERE InvoiceId = 37;

--10. Requête affichant le nombre d'articles (line items) pour chaque facture.

SELECT 	InvoiceId,
        COUNT(*) AS NbArticles
FROM InvoiceLine
GROUP BY InvoiceId;

--11. Requête incluant le nom du morceau pour chaque ligne de facture.

SELECT 	InvoiceLine.*,
		Track.Name AS NomMorceau
FROM InvoiceLine
INNER JOIN Track ON InvoiceLine.TrackId = Track.TrackId;

--12. Requête incluant le nom du morceau acheté et de l'artiste.

SELECT 	InvoiceLine.*,
		Track.Name AS NomMorceau,
		Artist.Name AS NomArtiste
FROM InvoiceLine
INNER JOIN Track ON InvoiceLine.TrackId = Track.TrackId
INNER JOIN Album ON Track.AlbumId = Album.AlbumId
INNER JOIN Artist ON Album.ArtistId = Artist.ArtistId;

--13. Requête affichant le nombre de facture par pays.

SELECT 	Invoice.BillingCountry AS Pays,
        COUNT(*) AS NbFacture
FROM Invoice
GROUP BY Pays;

--14. Requête affichant le nombre total de morceaux dans chaque playlist.

SELECT 	Playlist.Name AS NomPlaylist,
        COUNT(PlaylistTrack.TrackId) AS NbMorceau
FROM Playlist
LEFT JOIN PlaylistTrack ON PlaylistTrack.PlaylistId = Playlist.PlaylistId
GROUP BY Playlist.PlaylistId, NomPlaylist;

--15. Requête affichant tous les morceaux, mais sans afficher les IDs. En incluant le nom de l'album, le type de média et le genre.

SELECT 	Track.Name AS NomMorceau, Track.Composer AS Compositeur,
		Track.Milliseconds AS Millisecondes, Track.Bytes AS Octets,
		Track.UnitPrice AS PrixUnitaire, Album.Title AS NomAlbum,
		MediaType.Name AS TypeMedia, Genre.Name AS NomGenre
FROM Track
LEFT JOIN Album ON Track.AlbumId = Album.AlbumId
LEFT JOIN MediaType ON Track.MediaTypeId = MediaType.MediaTypeId
LEFT JOIN Genre ON Track.GenreId = Genre.GenreId;

--16. Requête affichant toutes les factures, avec le nombre d'articles par facture.

SELECT Invoice.*,
       COUNT(InvoiceLine.InvoiceId) AS NbArticles
FROM Invoice
LEFT JOIN InvoiceLine ON Invoice.InvoiceId = InvoiceLine.InvoiceId
GROUP BY Invoice.InvoiceId;

--17. Requête affichant les ventes totales réalisées par chaque agent de vente.

SELECT 	Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
		sum(Invoice.Total) AS VentesParAgent
FROM Employee
INNER JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId
INNER JOIN Invoice ON Invoice.CustomerId = Customer.CustomerId
GROUP BY Employee.EmployeeId;

--18. Requête affichant l'agent de vente ayant réalisé le plus de ventes en 2021.

SELECT Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
	   sum(Invoice.Total) AS VentesParAgent
FROM Employee
INNER JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId
INNER JOIN Invoice ON Invoice.CustomerId = Customer.CustomerId
WHERE strftime('%Y', InvoiceDate) = '2021'
GROUP BY Employee.EmployeeId
ORDER BY VentesParAgent DESC
LIMIT 1;

--19. Requête affichant l'agent de vente ayant réalisé le plus de ventes en 2022.

SELECT Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
	   sum(Invoice.Total) AS VentesParAgent
FROM Employee
INNER JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId
INNER JOIN Invoice ON Invoice.CustomerId = Customer.CustomerId
WHERE strftime('%Y', InvoiceDate) = '2022'
GROUP BY Employee.EmployeeId
ORDER BY VentesParAgent DESC
LIMIT 1;

--20. Requête affichant l'agent de vente ayant réalisé le plus de ventes en tout.

SELECT Employee.FirstName || ' ' || Employee.LastName AS NomAgent,
	   sum(Invoice.Total) AS VentesParAgent
FROM Employee
INNER JOIN Customer ON Customer.SupportRepId = Employee.EmployeeId
INNER JOIN Invoice ON Invoice.CustomerId = Customer.CustomerId
GROUP BY Employee.EmployeeId
ORDER BY VentesParAgent DESC
LIMIT 1;
