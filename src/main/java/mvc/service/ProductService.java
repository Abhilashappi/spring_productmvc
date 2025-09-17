package mvc.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.ui.Model;

import mvc.entity.Product;
import mvc.repository.ProductRepository;

@Service
public class ProductService {
	
	@Autowired
	ProductRepository repository;

	public String save(Product product, Model model)
	{
		boolean status =repository.save(product);
		if(status)
		{
			model.addAttribute("success", "Product Added");
		}else {
			model.addAttribute("failure", "Product Not Added");
		}
		return "home.jsp";
		
	}

	public String findById(int id, Model model) {
	Product product =	repository.findById(id);
	if(product == null) {
		model.addAttribute("failure", "No Product Found ");
		return "home.jsp";
	} else {
		model.addAttribute("product", product);
		return "display.jsp";
	}
	}

	public String update(Product product, Model model) {
		boolean status = repository.update(product);
		if(status)
		{
			model.addAttribute("success", "Updated Successfuly");
		}else {
			model.addAttribute("failure", "Not able to Update");
		}
		return "home.jsp";
	}

	public String deleteById(int id, Model model) {
		boolean status = repository.delete(id);
		if(status)
		{
			model.addAttribute("success", "Product Deleted");
		}else {
			model.addAttribute("failure", "Product Not Deleted");
		}
		return "home.jsp";
	}

	
}
