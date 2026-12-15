import React, { useState } from 'react';
import './Calendar.css';

const WEEK_DAYS = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

function getDaysInMonth(year, month) {
  // month is 0-indexed (0 = Jan)
  return new Date(year, month + 1, 0).getDate();
}

function getFirstWeekday(year, month) {
  // Returns 0 (Sun) - 6 (Sat) for the first day of the month
  return new Date(year, month, 1).getDay();
}

export default function Calendar() {
  const today = new Date();
  const [currentYear, setCurrentYear] = useState(today.getFullYear());
  const [currentMonth, setCurrentMonth] = useState(today.getMonth()); // 0-indexed

  const daysInMonth = getDaysInMonth(currentYear, currentMonth);
  const firstWeekday = getFirstWeekday(currentYear, currentMonth);

  const handlePrev = () => {
    if (currentMonth === 0) {
      setCurrentMonth(11);
      setCurrentYear((y) => y - 1);
    } else {
      setCurrentMonth((m) => m - 1);
    }
  };

  const handleNext = () => {
    if (currentMonth === 11) {
      setCurrentMonth(0);
      setCurrentYear((y) => y + 1);
    } else {
      setCurrentMonth((m) => m + 1);
    }
  };

  // Build an array representing the calendar grid
  const calendarCells = [];
  // Empty cells before the first day
  for (let i = 0; i < firstWeekday; i++) {
    calendarCells.push(null);
  }
  // Days of the month
  for (let day = 1; day <= daysInMonth; day++) {
    calendarCells.push(day);
  }

  return (
    <div className="calendar">
      <div className="calendar-header">
        <button onClick={handlePrev} aria-label="Previous month">
          &lt;
        </button>
        <div className="calendar-title">
          {today.toLocaleString('default', { month: 'long' })} {currentYear}
        </div>
        <button onClick={handleNext} aria-label="Next month">
          &gt;
        </button>
      </div>

      <div className="calendar-grid">
        {WEEK_DAYS.map((wd) => (
          <div key={wd} className="calendar-cell header">
            {wd}
          </div>
        ))}
        {calendarCells.map((day, idx) => (
          <div key={idx} className={`calendar-cell ${day ? '' : 'empty'}`}>
            {day || ''}
          </div>
        ))}
      </div>
    </div>
  );
}