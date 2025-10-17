# FootWear E-commerce Website

A complete, responsive footwear e-commerce website built with vanilla HTML, CSS, and JavaScript. Features a customer-facing store and a comprehensive admin panel for managing products, orders, and users.

## 🚀 Features

### Customer Features
- **Product Catalog**: Browse products by category (Men, Women, Kids, Sports, Casual)
- **Product Search**: Search products by name with real-time filtering
- **Shopping Cart**: Add/remove items with size selection and quantity management
- **User Authentication**: Registration and login with form validation
- **Responsive Design**: Mobile-first design that works on all devices
- **Order Management**: Checkout process with order confirmation

### Admin Features
- **Dashboard**: Overview of sales, orders, products, and users
- **Product Management**: Add, edit, delete, and manage product inventory
- **Order Management**: View and update order status
- **User Management**: View and manage customer accounts
- **Analytics**: Track sales performance and top products

## 📁 Project Structure

```
Footware__Web/
├── css/
│   └── styles.css          # Main stylesheet
├── js/
│   └── app.js              # Main JavaScript functionality
├── admin/
│   ├── css/
│   │   └── admin.css       # Admin panel styles
│   ├── js/
│   │   └── admin.js        # Admin panel functionality
│   ├── index.html          # Admin dashboard
│   ├── products.html       # Product management
│   ├── orders.html         # Order management
│   ├── users.html          # User management
│   └── analytics.html      # Analytics page
├── index.html              # Home page
├── products.html           # Product listing
├── product.html            # Product details
├── cart.html               # Shopping cart
├── about.html              # About page
├── contact.html            # Contact page
├── login.html              # User login
├── register.html           # User registration
└── README.md               # This file
```

## 🛠️ Getting Started

1. **Clone or Download** the project files
2. **Open** `index.html` in your web browser
3. **No build tools required** - everything runs client-side

## 👤 Admin Access

### Default Admin Credentials
- **Email**: admin@footwear.com
- **Password**: admin123

### Admin Features
- Access the admin panel by clicking the "Admin" link in the navigation
- Manage products, orders, and users
- View analytics and store performance
- All data is stored in browser localStorage

## 🎯 Key Technologies

- **HTML5**: Semantic markup with accessibility features
- **CSS3**: Modern styling with CSS Grid, Flexbox, and custom properties
- **Vanilla JavaScript**: No frameworks, pure JavaScript for all functionality
- **localStorage**: Client-side data persistence
- **Responsive Design**: Mobile-first approach with breakpoints

## 📱 Responsive Design

The website is fully responsive and optimized for:
- **Mobile devices** (320px and up)
- **Tablets** (768px and up)
- **Desktop** (1024px and up)
- **Large screens** (1200px and up)

## 🔧 Customization

### Adding Products
1. Go to Admin Panel → Products
2. Click "Add Product"
3. Fill in product details
4. Save to add to inventory

### Modifying Styles
- Edit `css/styles.css` for main website styles
- Edit `admin/css/admin.css` for admin panel styles
- CSS variables are defined at the top of styles.css for easy theming

### Adding Features
- All functionality is in `js/app.js` for main site
- Admin functionality is in `admin/js/admin.js`
- Well-commented code for easy modification

## 🌟 Features in Detail

### Shopping Cart
- Persistent cart using localStorage
- Size selection for each product
- Quantity management
- Real-time price calculations
- Cart count indicator in navigation

### User Authentication
- Client-side validation
- Password strength indicator
- Session management
- Protected checkout process

### Product Management
- Category filtering
- Price range filtering
- Search functionality
- Pagination for large catalogs
- Product image galleries

### Admin Panel
- Secure admin access
- Real-time data updates
- Order status management
- User account management
- Sales analytics

## 🎨 Design Features

- **Modern UI**: Clean, professional design
- **Color Scheme**: Consistent color palette with CSS variables
- **Typography**: Readable fonts with proper hierarchy
- **Animations**: Smooth transitions and hover effects
- **Accessibility**: ARIA labels, keyboard navigation, high contrast support

## 📊 Data Storage

All data is stored in browser localStorage:
- **Cart**: Shopping cart items
- **Users**: Registered user accounts
- **Orders**: Order history and status
- **Products**: Product catalog
- **Admin Data**: Admin panel data

## 🔒 Security Notes

- This is a client-side demo application
- No server-side validation or security
- Admin credentials are stored in plain text
- For production use, implement proper backend security

## 🚀 Future Enhancements

Potential improvements for production:
- Backend API integration
- Database storage
- Payment gateway integration
- Email notifications
- Advanced analytics
- Multi-language support
- SEO optimization

## 📞 Support

For questions or issues:
- Check the code comments for implementation details
- All functions are well-documented
- Responsive design tested on multiple devices

---

**Built with ❤️ using vanilla HTML, CSS, and JavaScript**
