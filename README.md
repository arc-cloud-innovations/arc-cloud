# Arc-Cloud Calendar App

A lightweight, modular React calendar application.  
The app displays the current month in a grid format and allows navigation between months.

## Features

- Shows days of the current month with correct weekday alignment.
- Navigation buttons to move to previous/next month.
- Responsive layout using simple CSS Grid.
- Unit tests with Jest & React Testing Library.

## Getting Started

```bash
# Clone the repository
git clone <repo-url>
cd arc-cloud

# Install dependencies
npm install

# Run the development server
npm start
```

## Building for Production

```bash
npm run build
```

## Running Tests

```bash
npm test
```

## Project Structure

```
arc-cloud/
├─ public/
│   └─ index.html          # HTML entry point
├─ src/
│   ├─ index.js            # React entry point
│   ├─ App.js              # Root component
│   └─ Calendar.js         # Calendar component
├─ tests/
│   └─ Calendar.test.js   # Unit tests for Calendar
├─ package.json
└─ README.md
```

## License

MIT