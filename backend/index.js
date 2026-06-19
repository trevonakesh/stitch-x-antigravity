const express = require('express');
const cors = require('cors');

const app = express();
const PORT = 3000;

app.use(cors());
app.use(express.json());

// --- Mock Data ---

const upcomingRoutes = [
  {
    routeNumber: 'A1',
    routeName: 'Campus Loop North',
    departureTime: 'In 5 mins',
    status: 'On Time',
    isUrgent: true,
  },
  {
    routeNumber: 'B2',
    routeName: 'Research Park Express',
    departureTime: 'In 12 mins',
    status: 'On Time',
    isUrgent: false,
  },
  {
    routeNumber: 'C3',
    routeName: 'Downtown Connector',
    departureTime: 'In 25 mins',
    status: 'Delayed',
    isUrgent: false,
  },
];

const recentDestinations = [
  {
    name: 'Engineering Building',
    distance: '1.2 miles away',
    iconName: 'school',
  },
  {
    name: 'Main Library',
    distance: '0.8 miles away',
    iconName: 'local_library',
  },
  {
    name: 'Student Union',
    distance: '0.4 miles away',
    iconName: 'coffee',
  },
];

const activeShuttle = {
  id: '42',
  status: 'Active',
  eta: '3 mins away'
};

// --- API Routes ---

// Get route schedules
app.get('/api/routes', (req, res) => {
  res.json(upcomingRoutes);
});

// Get recent destinations
app.get('/api/recent-destinations', (req, res) => {
  res.json(recentDestinations);
});

// Request a shuttle
app.post('/api/book', (req, res) => {
  const { pickup, destination } = req.body;
  if (!pickup || !destination) {
    return res.status(400).json({ error: 'Pickup and destination are required' });
  }
  // Simulate booking logic
  console.log(`Booking request from ${pickup} to ${destination}`);
  res.status(200).json({ message: 'Shuttle requested successfully', eta: '5 mins' });
});

// Get active shuttle live data
app.get('/api/shuttles/live', (req, res) => {
  res.json(activeShuttle);
});

app.listen(PORT, () => {
  console.log(`Shuttle App Backend server running on http://localhost:${PORT}`);
});
