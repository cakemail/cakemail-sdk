# Contributing to Cakemail SDK

Thank you for your interest in contributing to the Cakemail SDK! This document provides guidelines for contributing to the project.

## Development Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/cakemail/cakemail-sdk.git
   cd cakemail-sdk
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Run tests**
   ```bash
   npm test
   ```

4. **Build the project**
   ```bash
   npm run build
   ```

## Development Workflow

1. **Create a branch** for your feature or fix
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following the code style guidelines

3. **Write tests** for your changes

4. **Run the test suite** to ensure everything passes
   ```bash
   npm test
   npm run lint
   ```

5. **Commit your changes** with a descriptive message
   ```bash
   git commit -m "Add feature: your feature description"
   ```

6. **Push to your fork** and create a pull request

## Code Style

- Follow the existing TypeScript style
- Use meaningful variable and function names
- Add JSDoc comments for public APIs
- Keep functions focused and concise
- Use async/await instead of promises where possible

## Testing

- Write unit tests for all new features
- Maintain test coverage above 70%
- Use descriptive test names that explain what's being tested
- Mock external dependencies (especially API calls)

Example test structure:
```typescript
describe('ResourceClient', () => {
  describe('methodName', () => {
    it('should do something specific', async () => {
      // Arrange
      const client = new ResourceClient(mockHttpClient);

      // Act
      const result = await client.methodName();

      // Assert
      expect(result).toBeDefined();
    });
  });
});
```

## Pull Request Guidelines

- **Title**: Clear and descriptive
- **Description**: Explain what changes were made and why
- **Tests**: Include tests for new features
- **Documentation**: Update README if adding new features
- **Breaking Changes**: Clearly document any breaking changes

## Commit Message Format

Use conventional commits format:

```
type(scope): subject

body (optional)

footer (optional)
```

Types:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `test`: Adding or updating tests
- `refactor`: Code refactoring
- `chore`: Maintenance tasks

Examples:
- `feat(contacts): add bulk import method`
- `fix(auth): handle token refresh edge case`
- `docs(readme): update authentication examples`

## Reporting Issues

When reporting issues, please include:

1. SDK version
2. Node.js version
3. Operating system
4. Steps to reproduce
5. Expected behavior
6. Actual behavior
7. Code sample (if applicable)

## Questions?

If you have questions about contributing, please open an issue or reach out to the maintainers.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
