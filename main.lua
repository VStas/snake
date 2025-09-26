-- Simple Love2D game that draws a square
-- This is the main entry point for the game

-- Helper function to check if two rectangles intersect
function checkCollision(rect1, rect2)
    return rect1.x < rect2.x + rect2.size and
           rect1.x + rect1.size > rect2.x and
           rect1.y < rect2.y + rect2.size and
           rect1.y + rect1.size > rect2.y
end

-- Function to generate random food position
function respawnFood()
    -- Get window dimensions
    local windowWidth = love.graphics.getWidth()
    local windowHeight = love.graphics.getHeight()
    
    -- Generate random position within window bounds
    -- Make sure food doesn't spawn too close to edges
    local margin = 50
    food.x = math.random(margin, windowWidth - food.size - margin)
    food.y = math.random(margin, windowHeight - food.size - margin)
    
    print("Food respawned at: " .. food.x .. ", " .. food.y)
end

function love.load()
    -- Called once when the game starts
    -- Set up initial game state here
    print("Game loaded successfully!")
    
    -- Set window size for consistent gameplay
    love.window.setMode(800, 600)
    
    -- Square position and properties
    square = {
        x = 100,
        y = 100,
        size = 100,
        speed = 200 -- pixels per second
    }
    
    -- Direction system for snake-like movement
    -- Directions: "up", "down", "left", "right"
    direction = "right" -- Start moving right
    nextDirection = "right" -- Queue for next direction change
    
    -- Food object
    food = {
        x = 400, -- Far from red square's initial position (100, 100)
        y = 300,
        size = 50 -- Smaller than the red square
    }
    
    -- Initialize random seed for consistent randomness
    math.randomseed(os.time())
    
    -- Score system
    score = 0
end

function love.update(dt)
    -- Called every frame
    -- dt is the time elapsed since the last frame
    -- Update game logic here
    
    -- Apply the queued direction change
    direction = nextDirection
    
    -- Move the square in the current direction
    if direction == "left" then
        square.x = square.x - square.speed * dt
    elseif direction == "right" then
        square.x = square.x + square.speed * dt
    elseif direction == "up" then
        square.y = square.y - square.speed * dt
    elseif direction == "down" then
        square.y = square.y + square.speed * dt
    end
    
    -- Check for collision with food
    if checkCollision(square, food) then
        print("Food collected!")
        score = score + 1 -- Increment score
        print("Score: " .. score)
        respawnFood() -- Generate new random position for food
    end
end

function love.draw()
    -- Called every frame to draw the game
    
    -- Draw the food (blue square)
    love.graphics.setColor(0, 0, 1) -- Blue color (RGB values from 0 to 1)
    love.graphics.rectangle("fill", food.x, food.y, food.size, food.size)
    
    -- Draw the player square (red)
    love.graphics.setColor(1, 0, 0) -- Red color (RGB values from 0 to 1)
    love.graphics.rectangle("fill", square.x, square.y, square.size, square.size)
    
    -- Draw the score
    love.graphics.setColor(1, 1, 1) -- White color for text
    love.graphics.print("Score: " .. score, 10, 10)
    
    -- Reset color to white for other drawings
    love.graphics.setColor(1, 1, 1)
end

function love.keypressed(key)
    -- Called when a key is pressed
    if key == "escape" then
        love.event.quit()
    end
    
    -- Handle direction changes (snake-like movement)
    -- Prevent reversing direction (can't go directly opposite)
    if key == "left" and direction ~= "right" then
        nextDirection = "left"
    elseif key == "right" and direction ~= "left" then
        nextDirection = "right"
    elseif key == "up" and direction ~= "down" then
        nextDirection = "up"
    elseif key == "down" and direction ~= "up" then
        nextDirection = "down"
    end
end
