/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { BrowserInfo } from './BrowserInfo';
import type { DeviceInfo } from './DeviceInfo';
import type { OperatingSystemInfo } from './OperatingSystemInfo';
export type UserInfo = {
    ip?: string;
    os: OperatingSystemInfo;
    browser: BrowserInfo;
    device: DeviceInfo;
    is_bot?: boolean;
    raw?: string;
};

