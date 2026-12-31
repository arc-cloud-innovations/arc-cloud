import React from 'react';
import Chat from './Chat';

function App() {
  return (
    <div style={{ fontFamily: 'Arial, sans-serif', padding: '2rem' }}>
      <h1>Welcome to Arc Cloud</h1>
      <p>This is a minimal React application.</p>
      <Chat />
    </div>
  );
}

export default App;