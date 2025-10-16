

CREATE TABLE users(
    user_id SERIAL PRIMARY KEY,
    user_name VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    date_of_birth DATE NOT NULL,
    gender VARCHAR(10),
    height_cm DECIMAL(5,2),
    weight_kg DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    
);

INSERT INTO users(user_id,user_name,full_name,email,date_of_birth,gender,height_cm,weight_kg,created_at)
VALUES
(1, 'fit_john', 'John Doe', 'john@example.com', '1990-04-15', 'Male', 180, 75, '2025-08-01 10:23:45'),
(2, 'healthy_amy', 'Amy Smith', 'amy.smith@example.com', '1995-07-21', 'Female', 165, 60, '2025-08-01 10:25:12'),
(3, 'run_sam', 'Samuel Green', 'sam.green@example.com', '1988-11-02', 'Male', 172, 68, '2025-08-01 10:27:30'),
(4, 'yoga_lisa', 'Lisa Wong', 'lisa.wong@example.com', '1992-03-10', 'Female', 158, 54, '2025-08-01 10:30:05'),
(5, 'gym_mike', 'Michael Brown', 'mike.brown@example.com', '1985-09-25', 'Male', 185, 90, '2025-08-01 10:32:47');


SELECT 
    printf('%-3s | %-12s | %-15s | %-25s | %-10s | %-6s | %-8s | %-8s | %-20s',
        user_id, user_name, full_name, email, date_of_birth, gender, height_cm, weight_kg, created_at
    ) AS "Users Table"
FROM users;