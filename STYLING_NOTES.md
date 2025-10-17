# 🎨 Tailwind CSS Styling

This project now uses **Tailwind CSS v4** for all styling!

## What's Included

### 📦 Navigation Bar
- Clean white navigation with shadow
- Logo with emoji (📦 Event Store Demo)
- Quick links to Orders and New Order
- Responsive design

### 📋 Orders Index Page
- Beautiful table with hover effects
- Clean typography with gray-900 headings
- Indigo color scheme for links and buttons
- Empty state with icon and CTA
- Responsive table design

### ✍️ Forms (New Order & Edit Address)
- Modern card-based design
- Red error highlighting on invalid fields
- Inline validation messages
- Beautiful error summary boxes with icons
- Focus states with indigo rings
- Clean spacing with Tailwind's space utilities

### 📊 Order Details Page
- Two-column grid layout (responsive)
- **Order State Card** - Shows current order data
- **Event History Card** - Interactive event timeline
- Click events to time-travel! ⏰
- Amber "Time Travel Mode" banner when viewing historical state
- Numbered event badges
- Current event highlighting

### 💡 Flash Messages
- Green success messages with checkmark icon
- Red error messages with X icon
- Positioned at top of main content
- Beautiful rounded corners and shadows

## Color Scheme

- **Primary:** Indigo-600 (buttons, links, highlights)
- **Success:** Green-50/800 (success messages)
- **Error:** Red-50/800 (validation errors, alerts)
- **Warning:** Amber-50/800 (time travel mode)
- **Background:** Gray-50
- **Text:** Gray-900 for headings, Gray-700 for body

## Development

### Watch Mode (Recommended)
```bash
bin/dev
```
This starts both Rails server AND Tailwind CSS watcher.

### Manual Compile
```bash
rails tailwindcss:build
```

### Production Build
```bash
rails tailwindcss:build
```

## Components

### Buttons
```erb
<%= link_to "Text", path, class: "bg-indigo-600 hover:bg-indigo-700 text-white px-4 py-2 rounded-md text-sm font-medium transition" %>
```

### Cards
```erb
<div class="bg-white shadow-md rounded-lg p-6">
  <!-- content -->
</div>
```

### Error Messages
```erb
<% if @command.errors.any? %>
  <div class="bg-red-50 border-l-4 border-red-400 p-4 rounded">
    <!-- errors -->
  </div>
<% end %>
```

### Input Fields
```erb
<%= f.text_field :name,
    class: "block w-full px-4 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-indigo-500 focus:border-indigo-500" %>
```

## Features

✅ Fully responsive design
✅ Beautiful typography with Inter font stack
✅ Smooth transitions and hover effects
✅ Accessible color contrasts
✅ Icon support via Heroicons SVG
✅ Modern card-based layouts
✅ Professional forms with validation styling
✅ Interactive event timeline with time-travel

## Next Steps

Want to customize further?
- Edit `app/assets/tailwind/application.css` for custom CSS
- Add theme configuration if needed
- Explore Tailwind's utility classes at https://tailwindcss.com

---

**Enjoy your beautiful Event Sourcing app! 🚀**
