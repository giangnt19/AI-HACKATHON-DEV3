# Frontend System Structure

## Solution Organization

The frontend follows a modern React-based architecture with clear separation of concerns and modular design:

### Core Architecture

* **Single Page Application (SPA):** React 19 with TypeScript
* **Build System:** Vite for fast development and optimized production builds
* **State Management:** React Query for server state, React hooks for local state
* **Routing:** React Router DOM for client-side navigation

### Project Structure

```
src/
├── components/          # Reusable UI components
│   ├── auth/           # Authentication-specific components (Login, Google Auth)
│   ├── convert/        # Components for source code conversion
│   └── ui/             # Generic UI components (Button, Input, Table, Modal)
├── pages/              # Page-level components
│   ├── DashboardPage/  # Conversion dashboard
│   ├── SettingsPage/   # Configuration management
│   └── LoginPage/      # Login via Google account
├── layouts/            # Layout components (AdminLayout)
├── hooks/              # Custom React hooks
├── services/           # API services and business logic
├── lib/                # Utility functions and helpers
└── assets/             # Static assets (icons, images, styles)
```

## Module Responsibilities

### Authentication Module

* **LoginForm:** User login with Google account
* **authService:** API integration for authentication
* **useAuth:** Custom hook for authentication state management and role handling

### Conversion Module

* **ConvertForm:** Input legacy source code
* **PreviewPanel:** Display converted code before saving
* **convertService:** Handle conversion API requests
* **ConversionHistory:** Display previous conversions and reports

### Settings / Configuration Module

* **SettingsForm:** Manage conversion rules and profiles
* **SettingsService:** API integration for saving/loading configuration
* **ProfileManagement:** Admin can manage user roles and system settings

### UI Components Module

* **Button, Input, Label:** Reusable form components
* **Table:** Display conversion results and logs
* **Modal:** Confirmation and error messages
* **Spinner / Loader:** Loading indicators for conversions

### Layout Module

* **AdminLayout:** Main layout with sidebar navigation
* **Responsive Design:** Mobile-first approach with collapsible sidebar

### Pages Module

* **LoginPage:** Entry point for authentication
* **DashboardPage:** Main conversion interface for Admin and Users
* **SettingsPage:** Configuration management for Admins only

## Data Flow Architecture

### Authentication Flow

```
User Input → LoginForm → authService → API → localStorage → useAuth → Navigation
```

### Conversion Flow

```
User Input → ConvertForm → convertService → API → Response → PreviewPanel / ConversionHistory
```

### API Integration Flow

```
Component → Service (authService / convertService / settingsService) → Backend API → Response → Component State
```

### State Management Flow

```
Server State: React Query → Cache → Component
Local State: useState/useEffect → Component
Global State: Context (for role management and global settings)
```

## Component Hierarchy

```
App
├── QueryClientProvider
├── BrowserRouter
│   ├── Routes
│   │   ├── LoginPage
│   │   │   └── LoginForm
│   │   ├── DashboardPage
│   │   │   └── AdminLayout
│   │   │       ├── Sidebar
│   │   │       ├── Header
│   │   │       └── Main Content
│   │   │           ├── ConvertForm
│   │   │           ├── PreviewPanel
│   │   │           └── ConversionHistory
│   │   └── SettingsPage
│   │       └── SettingsForm
```

## File Naming Conventions

### Components

* **PascalCase:** `LoginForm.tsx`, `ConvertForm.tsx`
* **kebab-case:** `login-form.tsx`, `convert-form.tsx` (for consistency)
* **Folders:** lowercase with hyphens

### Services

* **camelCase:** `authService.ts`, `convertService.ts`
* **Descriptive names:** Clear purpose for each service

### Hooks

* **use prefix:** `useAuth.ts`, `useConversion.ts`
* **Custom hooks:** Always start with `use`

## Dependencies Flow

### Core Dependencies

1. **React 19:** UI framework
2. **TypeScript:** Type safety
3. **Vite:** Build tool and dev server
4. **React Router DOM:** Client-side routing

### UI Dependencies

1. **TailwindCSS:** Utility-first CSS framework
2. **Radix UI:** Accessible component primitives
3. **Lucide React:** Icon library
4. **Class Variance Authority:** Component variant management

### State Management

1. **React Query:** Server state management
2. **Axios:** HTTP client
3. **React Hooks:** Local state management

## Configuration Management

### Build Configuration

* **vite.config.ts:** Vite configuration with path aliases
* **tsconfig.json:** TypeScript configuration
* **tailwind.config.js:** TailwindCSS configuration

### Environment Configuration

* **Development:** Hot reload, source maps
* **Production:** Optimized builds, minification
* **API URLs:** Configurable base URLs

## Security Considerations

### Authentication

* **Google OAuth:** Secure login
* **Role-based Access:** Admin vs User
* **Route Protection:** Navigation based on role

### Data Protection

* **Input Validation:** Prevent invalid source code inputs
* **XSS Prevention:** React built-in protections
* **CSRF Protection:** Axios configuration

## Performance Optimizations

### Build Optimizations

* **Code Splitting:** Automatic with Vite
* **Tree Shaking:** Unused code elimination
* **Asset Optimization:** Image and CSS optimization

### Runtime Optimizations

* **React Query Caching:** Intelligent data caching
* **Component Memoization:** `React.memo` for heavy components
* **Lazy Loading:** Route-based code splitting for performance
