# Technology Stack

## Framework & Runtime

- **React 19.1.1**: Latest React with concurrent features and improved performance
- **TypeScript 5.8.3**: Static type checking with strict mode enabled
- **Vite 7.1.2**: Next-generation build tool with HMR and optimized bundling
- **Node.js**: Runtime environment for development and build processes

## Build System & Development

### Vite Configuration
- **Hot Module Replacement (HMR)**: Instant updates during development
- **Path Aliases**: `@/` maps to `src/` directory
- **Development Server**: Port 3000 with automatic port detection
- **Production Build**: Optimized bundles with code splitting

### TypeScript Configuration
- **Strict Mode**: Enhanced type safety
- **Path Mapping**: Absolute imports with `@/` prefix
- **ES2020 Target**: Modern JavaScript features
- **React JSX**: Automatic JSX transformation

## UI Framework & Styling

### Core UI Libraries
- **TailwindCSS 3.4.17**: Utility-first CSS framework
- **Radix UI**: Accessible component primitives
  - `@radix-ui/react-avatar`: User avatar components
  - `@radix-ui/react-dialog`: Modal and dialog components
  - `@radix-ui/react-dropdown-menu`: Dropdown menu components
  - `@radix-ui/react-label`: Form label components
  - `@radix-ui/react-slot`: Polymorphic component support

### Styling Utilities
- **tailwind-merge**: Intelligent class merging
- **class-variance-authority**: Component variant management
- **clsx**: Conditional class name utility
- **tailwindcss-animate**: Animation utilities

## State Management & Data Fetching

### Server State Management
- **TanStack React Query 5.87.4**: Powerful data fetching and caching
  - Automatic background refetching
  - Optimistic updates
  - Request deduplication
  - Error handling and retry logic

### HTTP Client
- **Axios 1.11.0**: Promise-based HTTP client
  - Request/response interceptors
  - Automatic token attachment
  - Error handling middleware

### Local State Management
- **React Hooks**: useState, useEffect, useContext
- **Custom Hooks**: useAuth for authentication state

## Routing & Navigation

- **React Router DOM 7.8.2**: Client-side routing
  - BrowserRouter for HTML5 history API
  - Route-based code splitting
  - Programmatic navigation
  - Protected routes with authentication

## Development Tools

### Code Quality
- **ESLint 9.33.0**: Code linting with React-specific rules
- **TypeScript ESLint**: TypeScript-specific linting rules
- **React Hooks ESLint Plugin**: Hooks-specific linting

### Build Tools
- **PostCSS 8.5.6**: CSS processing
- **Autoprefixer**: Automatic vendor prefixes
- **Vite Plugin React**: React-specific Vite plugin

## Icons & Assets

- **Lucide React 0.544.0**: Beautiful, customizable icons
- **Static Assets**: Images and SVGs in public directory
- **Asset Optimization**: Automatic optimization in production builds

## Common Commands

### Development
```bash
# Start development server
npm run dev

# Build for production
npm run build

# Preview production build
npm run start

# Run linting
npm run lint
```

### Package Management
```bash
# Install dependencies
npm install

# Add new dependency
npm install package-name

# Add dev dependency
npm install -D package-name

# Update dependencies
npm update
```

## Configuration Files

### Vite Configuration
```typescript
// vite.config.ts
export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      '@': fileURLToPath(new URL('./src', import.meta.url)),
    },
  },
  server: {
    port: 3000,
  },
})
```

### TypeScript Configuration
```json
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["ES2020", "DOM", "DOM.Iterable"],
    "module": "ESNext",
    "skipLibCheck": true,
    "moduleResolution": "bundler",
    "allowImportingTsExtensions": true,
    "resolveJsonModule": true,
    "isolatedModules": true,
    "noEmit": true,
    "jsx": "react-jsx",
    "strict": true,
    "noUnusedLocals": true,
    "noUnusedParameters": true,
    "noFallthroughCasesInSwitch": true,
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  }
}
```

## Security Implementation

### Authentication Security
- **JWT Token Storage**: Secure token management in localStorage
- **Token Interceptors**: Automatic token attachment to API requests
- **Route Protection**: Authentication-based route guarding
- **Input Validation**: Client-side form validation

### Data Protection
- **XSS Prevention**: React's built-in XSS protection
- **CSRF Protection**: Axios configuration for CSRF tokens
- **Content Security Policy**: Future enhancement for additional security

## Performance Optimizations

### Build Optimizations
- **Code Splitting**: Automatic route-based code splitting
- **Tree Shaking**: Dead code elimination
- **Asset Optimization**: Image and CSS minification
- **Bundle Analysis**: Vite bundle analyzer integration

### Runtime Optimizations
- **React Query Caching**: Intelligent data caching and background updates
- **Component Memoization**: React.memo for expensive components
- **Lazy Loading**: Dynamic imports for route components
- **Virtual Scrolling**: Future enhancement for large lists

## Browser Support

### Modern Browsers
- **Chrome**: Latest 2 versions
- **Firefox**: Latest 2 versions
- **Safari**: Latest 2 versions
- **Edge**: Latest 2 versions

### Mobile Support
- **Responsive Design**: Mobile-first approach
- **Touch Interactions**: Optimized for touch devices
- **Progressive Web App**: Future enhancement

## Integration Points

### Backend API Integration
- **RESTful APIs**: Standard HTTP methods
- **Error Handling**: Comprehensive error handling and user feedback
- **Loading States**: User-friendly loading indicators
- **Offline Support**: Future enhancement with service workers

### Third-party Integrations
- **Analytics**: Google Analytics integration (future)
- **Monitoring**: Error tracking and performance monitoring (future)
- **Authentication**: OAuth providers (future enhancement)

## Scalability Considerations

### Code Organization
- **Modular Architecture**: Clear separation of concerns
- **Component Library**: Reusable UI components
- **Custom Hooks**: Reusable business logic
- **Service Layer**: Centralized API management

### Performance Scaling
- **Lazy Loading**: Route-based code splitting
- **Caching Strategy**: Multi-level caching with React Query
- **Bundle Optimization**: Continuous bundle size monitoring
- **CDN Integration**: Static asset delivery optimization
