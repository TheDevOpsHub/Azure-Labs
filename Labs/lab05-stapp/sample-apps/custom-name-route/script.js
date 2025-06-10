// Counter functionality
let counter = 0;
const counterDisplay = document.getElementById('counter');

function incrementCounter() {
    counter++;
    updateCounter();
    animateCounter();
}

function decrementCounter() {
    counter--;
    updateCounter();
    animateCounter();
}

function updateCounter() {
    counterDisplay.textContent = counter;
}

function animateCounter() {
    counterDisplay.style.transform = 'scale(1.2)';
    counterDisplay.style.color = '#ff6b6b';
    setTimeout(() => {
        counterDisplay.style.transform = 'scale(1)';
        counterDisplay.style.color = '#667eea';
    }, 200);
}

// Time and date functionality
function updateTime() {
    const now = new Date();
    const timeOptions = {
        hour: '2-digit',
        minute: '2-digit',
        second: '2-digit',
        hour12: false
    };
    const dateOptions = {
        weekday: 'long',
        year: 'numeric',
        month: 'long',
        day: 'numeric'
    };

    document.getElementById('timeDisplay').textContent = now.toLocaleTimeString('en-US', timeOptions);
    document.getElementById('dateDisplay').textContent = now.toLocaleDateString('en-US', dateOptions);
}

// Initialize application when DOM is loaded
document.addEventListener('DOMContentLoaded', function() {
    // Update time immediately and then every second
    updateTime();
    setInterval(updateTime, 1000);

    // Add interactive hover effects to feature cards
    document.querySelectorAll('.feature-card').forEach(card => {
        card.addEventListener('mouseenter', function() {
            this.style.background = 'linear-gradient(45deg, #f8f9fa, #e9ecef)';
        });
        
        card.addEventListener('mouseleave', function() {
            this.style.background = '#f8f9fa';
        });
    });

    // Add click effect to buttons
    document.querySelectorAll('.btn').forEach(btn => {
        btn.addEventListener('click', function() {
            this.style.transform = 'scale(0.95)';
            setTimeout(() => {
                this.style.transform = '';
            }, 100);
        });
    });

    // Console welcome message
    console.log('%cWelcome to App1! 🚀', 'color: #667eea; font-size: 20px; font-weight: bold;');
    console.log('This is a modern, interactive web application built with HTML, CSS, and JavaScript.');
});
