import React, { useState } from 'react';

function Chat() {
  const [messages, setMessages] = useState([]);
  const [input, setInput] = useState('');

  const handleSend = () => {
    if (input.trim()) {
      setMessages([...messages, { text: input, sender: 'user' }]);
      setInput('');
      // Here you can add logic to send the message to the server and receive a response
    }
  };

  return (
    <div style={{ fontFamily: 'Arial, sans-serif', padding: '2rem' }}>
      <h1>Chat</h1>
      <div style={{ border: '1px solid #ccc', height: '300px', overflowY: 'scroll', padding: '1rem', marginBottom: '1rem' }}>
        {messages.map((msg, index) => (
          <div key={index} style={{ marginBottom: '0.5rem' }}>
            <strong>{msg.sender}:</strong> {msg.text}
          </div>
        ))}
      </div>
      <input
        type='text'
        value={input}
        onChange={(e) => setInput(e.target.value)}
        placeholder='Type a message'
        style={{ width: 'calc(100% - 80px)', padding: '0.5rem' }}
      />
      <button onClick={handleSend} style={{ padding: '0.5rem' }}>Send</button>
    </div>
  );
}

export default Chat;