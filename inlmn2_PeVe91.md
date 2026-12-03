# Del A
## Uppgift 1
Upprepningen av t ex namn gör att vi måste uppdatera alla befintliga rader
där ett namn förekommer istället för en enda rad. Konsekvensen blir också
att vi kan finna oss i en situation där vi har motstridig data i olika tabeller.

# Del C
## Uppgift 7
JDBC: String sql = "SELECT * FROM pet";
JPA: List<Pet> pets = em.createQuery("SELECT p FROM Pet p", Pet.class)
.getResultList();

JDBC ger en tydligare överblick över vad som händer och gör det lättare att kontrollera vilka SQL-frågor som skickas, men kräver mer hands on-hantering vid omvandling till java-objekt.

JPA kräver mindre arbete när man väl kommit igång och kan också göra det tydligare vad som händer, men på ett helt annat sätt. Är man redan väldigt bekväm med java känns det mer intuitivt. Ju större ett projekt blir, desto mer återanvändbart blir dessutom JPA.
