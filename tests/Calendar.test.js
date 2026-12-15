import { render, screen, fireEvent } from '@testing-library/react';
import Calendar from '../src/Calendar';

test('renders calendar with current month name', () => {
  render(<Calendar />);
  const today = new Date();
  const monthName = today.toLocaleString('default', { month: 'long' });
  const title = screen.getByText(new RegExp(`${monthName} ${today.getFullYear()}`, 'i'));
  expect(title).toBeInTheDocument();
});

test('navigates to next month when next button is clicked', () => {
  render(<Calendar />);
  const nextButton = screen.getByLabelText(/next month/i);
  fireEvent.click(nextButton);

  const today = new Date();
  const nextMonthDate = new Date(today.getFullYear(), today.getMonth() + 1, 1);
  const monthName = nextMonthDate.toLocaleString('default', { month: 'long' });
  const title = screen.getByText(new RegExp(`${monthName} ${nextMonthDate.getFullYear()}`, 'i'));
  expect(title).toBeInTheDocument();
});