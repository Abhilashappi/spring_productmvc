package mvc.repository;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.EntityTransaction;
import javax.persistence.Persistence;

import org.springframework.stereotype.Repository;

import mvc.entity.Product;


@Repository
public class ProductRepository {

	EntityManagerFactory factory = Persistence.createEntityManagerFactory("crud");
	EntityManager manager = factory.createEntityManager();
	EntityTransaction transaction = manager.getTransaction();
	
	public boolean save(Product product)
	{
		try {
			transaction.begin();
			manager.persist(product);
			transaction.commit();
			return true;
		} catch (Exception e) {
			return false; 
		}
		
	}
	
	public Product findById(int id)
	{
		return manager.find(Product.class, id);
	}
	
	public boolean update(Product product)
	{
		try {
		transaction.begin();
		manager.merge(product);
		transaction.commit();
		return true;
		}catch (Exception e) {
			return false;
		}
	}
	
	public boolean delete(int id)
	{
		try {
		transaction.begin();
		manager.remove(findById(id));
		transaction.commit();
		return true;
		} catch (Exception e) {
			return false;
		}
	}
}
