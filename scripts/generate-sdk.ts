#!/usr/bin/env ts-node
/**
 * Generate SDK from OpenAPI specification
 *
 * This script uses openapi-typescript-codegen to generate a complete SDK
 * from the Cakemail OpenAPI specification.
 */

import { generate } from 'openapi-typescript-codegen';
import * as path from 'path';

async function main() {
  try {
    console.log('🚀 Generating Cakemail SDK from OpenAPI spec...\n');

    await generate({
      input: 'https://api.cakemail.dev/openapi.json',
      output: path.join(__dirname, '../src/generated'),
      httpClient: 'axios',
      useOptions: true,
      useUnionTypes: true,
      exportCore: true,
      exportServices: true,
      exportModels: true,
      exportSchemas: false,
      indent: '  ',
      postfixServices: 'Service',
      postfixModels: '',
      request: path.join(__dirname, '../src/generated/core/request.ts'),
    });

    console.log('✅ SDK generation complete!\n');
    console.log('Generated files in: src/generated/');
    console.log('\nNext steps:');
    console.log('1. Review generated code in src/generated/');
    console.log('2. Integrate with existing TokenManager');
    console.log('3. Run tests: npm test');
    console.log('4. Build: npm run build');

  } catch (error) {
    console.error('❌ Error generating SDK:', error);
    process.exit(1);
  }
}

main();
