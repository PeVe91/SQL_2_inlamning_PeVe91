# Del A
## Uppgift 1
Upprepningen av t ex namn gör att vi måste uppdatera alla befintliga rader
där ett namn förekommer istället för en enda rad. Konsekvensen blir också
att vi kan finna oss i en situation där vi har motstridig data i olika tabeller.

# Del C
## Uppgift 7
JDBC: String sql = "SELECT * FROM pet";

JPA: select
p1_0.pet_id,
p1_0.owner_id,
p1_0.pet_name,
p1_0.species
from
pet p1_0

Jdbc använder hårdkodad SQL, medan Jpa använder entiteter i form av javaklasser för att specificera vilka kolumner som ska hämtas. Hibernate genererar också egna alias för tabeller.

JDBC ger en tydligare överblick över vad som händer och gör det lättare att kontrollera vilka SQL-frågor som skickas, men kräver mer hands on-hantering vid omvandling till java-objekt.

JPA kräver mindre arbete när man väl kommit igång och kan också göra det tydligare vad som händer, men på ett helt annat sätt. Är man redan väldigt bekväm med java känns det mer intuitivt. Ju större ett projekt blir, desto mer återanvändbart blir dessutom JPA.
