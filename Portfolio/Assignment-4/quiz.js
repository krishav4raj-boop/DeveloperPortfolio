// Web Dev I Lab Assignment 4 - Prompt Quizzer
// Run this JavaScript in the browser Developer Tools Console.

const quizQuestions = [
    {
        question: "What is the capital of France?",
        answer: "Paris"
    },
    {
        question: "Which planet is known as the Red Planet?",
        answer: "Mars"
    },
    {
        question: "What is 5 + 7?",
        answer: "12"
    },
    {
        question: "Who is the President of Russia?",
        answer: "Vladimir Putin"
    },
    {
        question: "Which language is used for web development?",
        answer: "JavaScript"
    }
];

// Function to run the quiz
function runQuiz() {
    let score = 0; // Initialize score

    // Loop through all quiz questions
    for (let i = 0; i < quizQuestions.length; i++) {
        // Take user input
        const userAnswer = prompt(quizQuestions[i].question);

        // Normalize input: lowercase and remove extra spaces
        const normalizedAnswer = (userAnswer || "").toLowerCase().trim();
        const correctAnswer = quizQuestions[i].answer.toLowerCase().trim();

        // Check answer and update score
        if (normalizedAnswer === correctAnswer) {
            score++;
            alert("Correct!");
        } else {
            alert(`Wrong! The correct answer is: ${quizQuestions[i].answer}`);
        }
    }

    // Display final score
    alert(`Quiz Over! Your final score is ${score} out of ${quizQuestions.length}.`);
}

// Start the quiz
runQuiz();
