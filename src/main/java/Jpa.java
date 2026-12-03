import jakarta.persistence.*;

import java.util.List;
import java.util.Map;

public class Jpa {
    static void main() {

        try (
                EntityManagerFactory emf = Persistence.createEntityManagerFactory(
                        "vetclinic",
                        Map.of("jakarta.persistence.jdbc.password",
                                System.getenv("DB_PASSWORD"))
                );
                EntityManager em = emf.createEntityManager()
        ) {
            List<Pet> pets = em.createQuery("SELECT p FROM Pet p", Pet.class)
                    .getResultList();

            for (Pet pet : pets) {
                System.out.println(pet.getPetName());
            }
        }
    }
}