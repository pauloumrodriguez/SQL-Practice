SELECT
  CONCAT(t1.topping_name, ',', t2.topping_name, ',', t3.topping_name) AS pizza,
  t1.ingredient_cost + t2.ingredient_cost + t3.ingredient_cost AS total_cost
FROM pizza_toppings AS t1
JOIN pizza_toppings AS t2
  ON t1.topping_name < t2.topping_name
JOIN pizza_toppings AS t3
  ON t2.topping_name < t3.topping_name
ORDER BY total_cost DESC, pizza;
