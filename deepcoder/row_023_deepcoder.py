# ===== ROW 023 - DEEPCODER CODE =====
# Original Prompt: "Implement an Employee Management System using classes and objects in OOP methodology, where an Employee class has attributes such as name, age, salary, role and date of joining. Incorporate methods for adding new employees, removing existing employees based on ID, updating employee details, and calculating the years of service for an individual employee. Additionally, implement a role-based access control model for management level and non-management level employees."
# Total Code Blocks: 1
# Dominant Language: python
# ==================================================

# --- Block 00 (python) ---
class Employee:
    def __init__(self, emp_id, name, age, salary, role, date_of_joining):
        self.emp_id = emp_id
        self.name = name
        self.age = age
        self.salary = salary
        self.role = role
        self.date_of_joining = date_of_joining

    def __str__(self):
        return f"ID: {self.emp_id}, Name: {self.name}, Age: {self.age}, Salary: {self.salary}, Role: {self.role}, Date of Joining: {self.date_of_joining}"

    def update_details(self, name=None, age=None, salary=None, role=None):
        if name is not None:
            self.name = name
        if age is not None:
            self.age = age
        if salary is not None:
            self.salary = salary
        if role is not None:
            self.role = role

    def years_of_service(self):
        import datetime
        today = datetime.datetime.today()
        joining_date = datetime.datetime.strptime(self.date_of_joining, "%Y-%m-%d")
        return (today - joining_date).days // 365

class EmployeeManagementSystem:
    def __init__(self):
        self.employees = []

    def add_employee(self, emp_id, name, age, salary, role, date_of_joining):
        new_employee = Employee(emp_id, name, age, salary, role, date_of_joining)
        self.employees.append(new_employee)

    def remove_employee(self, emp_id):
        self.employees = [emp for emp in self.employees if emp.emp_id != emp_id]

    def update_employee(self, emp_id, name=None, age=None, salary=None, role=None):
        for emp in self.employees:
            if emp.emp_id == emp_id:
                emp.update_details(name, age, salary, role)
                break

    def get_employee(self, emp_id):
        for emp in self.employees:
            if emp.emp_id == emp_id:
                return emp
        return None

    def list_employees(self):
        for emp in self.employees:
            print(emp)

# Role-based access control model
def role_access_control(employee):
    if employee.role == "Manager":
        print("Access granted to manage employees.")
    else:
        print("Access denied. You do not have permission to manage employees.")

# Example usage
ems = EmployeeManagementSystem()

# Adding employees
ems.add_employee(1, "Alice", 30, 50000, "Manager", "2018-06-01")
ems.add_employee(2, "Bob", 25, 40000, "Engineer", "2019-07-15")

# Listing all employees
print("Initial list of employees:")
ems.list_employees()

# Updating an employee's details
ems.update_employee(1, salary=55000)
print("\nAfter updating Alice's salary:")
ems.list_employees()

# Removing an employee
ems.remove_employee(2)
print("\nAfter removing Bob:")
ems.list_employees()

# Access control example
alice = ems.get_employee(1)
role_access_control(alice)

bob = ems.get_employee(2)
if bob is not None:
    role_access_control(bob)

# ----------------------------------------

