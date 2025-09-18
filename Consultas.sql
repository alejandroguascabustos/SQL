
USE employees;

SELECT * FROM employees.employees;

-- ¿Cuantos empleados hay? --300024
SELECT count(emp_no) AS totalempleados
FROM employees;

-- ¿Cuál es el salario más alto y el salario más bajo que se ha pagado en la historia de la empresa? -- $158220

SELECT max(salary) as salaries
from salaries;

-- ¿Cuál es el salario promedio de todos los empleados? -- average 63810

SELECT AVG(salary) as salaries
from salaries;

-- Genera un reporte que muestre cuántos empleados hay de cada género (M y F) - M: 179973 F:120051

SELECT gender, count(gender) as conteodegenero
from employees
group by gender;

-- ¿Cuántos empleados han ostentado cada cargo (title) a lo largo del tiempo? Ordena los resultados del cargo más común al menos común.

SELECT title, count(emp_no) as cargos 
from titles
group by title;

-- Muestra los cargos que han sido ocupados por más de 75,000 personas.

SELECT title, COUNT(emp_no)
FROM titles
GROUP BY title
HAVING COUNT(emp_no) > 75000;

-- ¿Cuántos empleados masculinos y femeninos hay por cada cargo?

SELECT title, count(emp_no) as myfporcargo
FROM titles
GROUP BY title;

-- Muestra una lista de todos los empleados (emp_no, first_name) junto al nombre del departamento en el que trabajan actualmente.

SELECT dept_manager.dept_no, employees.first_name
FROM employees
inner join dept_manager on employees.emp_no = dept_manager.emp_no;

-- Obtén el nombre y apellido de todos los empleados que trabajan en el departamento de "Marketing"

SELECT e.first_name, e.last_name
FROM employees AS e
INNER JOIN dept_emp AS de ON e.emp_no = de.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
WHERE d.dept_name = 'Marketing';
    
-- Genera una lista de los gerentes de departamento (managers) actuales, mostrando su número de empleado, nombre completo y el nombre del departamento que dirigen

SELECT 
	e.emp_no,
    e.first_name,
    e.last_name,
    d.dept_name
from 
	employees as e
join
	dept_manager as dm on e.emp_no = dm.emp_no
join 
	departments as d on dm.dept_no = d.dept_no
 where 
	dm.to_date = '9999-01-01';
    
-- Calcula el salario promedio actual para cada departamento. El reporte debe mostrar el nombre del departamento y su salario promedio

SELECT
    d.dept_name,
    AVG(s.salary) AS average_salary
FROM
    employees AS e
JOIN
    salaries AS s ON e.emp_no = s.emp_no
JOIN
    dept_emp AS de ON e.emp_no = de.emp_no
JOIN
    departments AS d ON de.dept_no = d.dept_no
WHERE
    s.to_date = '9999-01-01'
    AND de.to_date = '9999-01-01'
GROUP BY
    d.dept_name
ORDER BY
    d.dept_name;


-- Muestra todos los cargos que ha tenido el empleado número 10006, junto con las fechas de inicio y fin de cada cargo.    
    
SELECT title as cargo,
	from_date as inicial,
    to_date as final
from titles
where 
	emp_no = 10006
order by 
	from_date;

-- ¿Hay algún departamento que no tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT JOIN).

SELECT 	d.dept_name, de.emp_no
FROM 	departments AS d
LEFT JOIN	dept_emp AS de ON d.dept_no = de.dept_no
WHERE	de.emp_no IS NULL;

-- Salario Actual del Empleado: Obtén el nombre, apellido y el salario actual de todos los empleados

SELECT e.first_name as nombre, e.last_name as apellido , s.salary as salario
FROM employees e 
LEFT JOIN salaries s on e.emp_no = s.emp_no;

-- Encuentra a todos los empleados cuyo salario actual es mayor que el salario promedio de toda la empresa

SELECT first_name as primernombre, last_name as primerapellido, s.salary
FROM employees e
LEFT JOIN salaries s on e.emp_no = s.emp_no
WHERE s.salary > (SELECT AVG (salary) FROM salaries);

-- Usando una subconsulta con IN, muestra el nombre y apellido de todas las personas que son o han sido gerentes de un departamento.

SELECT e.first_name as primer_nombre, e.last_name as primer_apellido
FROM employees e
WHERE e.emp_no IN (SELECT dm.emp_no FROM dept_manager dm);

-- Empleados que no son Gerentes: Encuentra a todos los empleados que nunca han sido gerentes de un departamento, usando NOT IN

SELECT first_name, last_name 
FROM employees 
where emp_no not in(
	SELECT emp_no
    FROM dept_manager
);
-- ¿Quién es el último empleado que fue contratado? muestra su nombre completo y fecha de contratación.

select concat(first_name,' ', last_name) as nombre, hire_date as fecha
from employees
order by hire_date desc
limit 1;

-- Obtén los nombres de todos los gerentes que han dirigido el departamento de "Development"

SELECT e.first_name, e.last_name, d.dept_name
FROM employees e
INNER JOIN dept_emp de ON e.emp_no = de.emp_no
INNER JOIN departments AS d ON de.dept_no = d.dept_no
WHERE d.dept_name = 'Development';

--  Encuentra al empleado (o empleados) que tiene el salario más alto registrado en la tabla de salarios

SELECT e.first_name, e.last_name, s.salary
FROM employees e
INNER JOIN salaries s ON e.emp_no = s.emp_no
WHERE s.salary = (SELECT MAX(salary) FROM salaries);


-- Muestra una lista de los primeros 100 empleados con su nombre y apellido combinados en una sola columna llamada nombre_completo

SELECT CONCAT(e.first_name, ' ', e.last_name) AS nombre_completo
FROM employees e
LIMIT 100;

-- Calcula la antigüedad en años de cada empleado (desde hire_date hasta la fecha actual). Muestra el número de empleado y su antigüedad.

SELECT e.emp_no, TIMESTAMPDIFF(YEAR, e.hire_date, CURDATE()) AS antiguedad
FROM employees e;

-- Categorización

SELECT e.first_name, e.last_name, s.salary,
       CASE
           WHEN s.salary < 50000 THEN 'Bajo'
           WHEN s.salary BETWEEN 50000 AND 90000 THEN 'Medio'
           WHEN s.salary > 90000 THEN 'Alto'
           ELSE 'Desconocido' -- En caso de que haya un salario nulo o no válido
       END AS categoria_salarial
FROM employees e
INNER JOIN salaries s ON e.emp_no = s.emp_no;

-- Genera un reporte que cuente cuántos empleados fueron contratados en cada mes del año (independientemente del año).

SELECT MONTH(e.hire_date) AS mes, COUNT(e.emp_no) AS empleados_contratados
FROM employees e
GROUP BY MONTH(e.hire_date)
ORDER BY mes;

-- Crea una columna que muestre las iniciales de cada empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.'
SELECT concat(LEFT(first_name,1),'.', LEFT(last_name,1)) as iniciales
from employees;


-- Departamento con el Mejor Salario Promedio: ¿Qué departamento tiene el salario promedio actual más alto?

SELECT d.dept_name, AVG(s.salary) AS salario_promedio
FROM departments d
INNER JOIN dept_emp de ON d.dept_no = de.dept_no
INNER JOIN salaries s ON de.emp_no = s.emp_no
GROUP BY d.dept_name
ORDER BY salario_promedio DESC
LIMIT 1;


-- Encuentra al gerente que ha estado en su puesto por más tiempo. Muestra su nombre y el número de días en el cargo

SELECT e.first_name, e.last_name, DATEDIFF(CURDATE(), dm.from_date) AS dias_en_cargo
FROM dept_manager dm
INNER JOIN employees e ON dm.emp_no = e.emp_no
ORDER BY dias_en_cargo DESC
LIMIT 1;

-- Incremento Salarial por Empleado: Para el empleado 10001, calcula la diferencia entre su primer salario y su salario actual.

SELECT 
    e.first_name,
    e.last_name,
    (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date ASC LIMIT 1) AS primer_salario,
    (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date DESC LIMIT 1) AS salario_actual,
    (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date DESC LIMIT 1) - 
    (SELECT salary FROM salaries WHERE emp_no = 10001 ORDER BY from_date ASC LIMIT 1) AS diferencia_salarial
FROM employees e
WHERE e.emp_no = 10001;

-- Encuentra todos los pares de empleados que fueron contratados en la misma fecha

SELECT e1.first_name AS empleado1_nombre, 
       e1.last_name AS empleado1_apellido, 
       e2.first_name AS empleado2_nombre, 
       e2.last_name AS empleado2_apellido, 
       e1.hire_date
FROM employees e1
INNER JOIN employees e2 ON e1.hire_date = e2.hire_date AND e1.emp_no < e2.emp_no
ORDER BY e1.hire_date;


-- El Ingeniero Mejor Pagado: ¿Quién es el 'Senior Engineer' con el salario actual más alto en toda la empresa? Muestra su nombre, apellido y salario


SELECT e.first_name, e.last_name, s.salary
FROM employees e
INNER JOIN salaries s ON e.emp_no = s.emp_no
INNER JOIN titles t ON e.emp_no = t.emp_no
WHERE t.title = 'Senior Engineer'
ORDER BY s.salary DESC
LIMIT 1;
