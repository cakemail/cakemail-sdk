/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { BrowserInfo } from './BrowserInfo';
import type { DeviceInfo } from './DeviceInfo';
import type { OperatingSystemInfo } from './OperatingSystemInfo';
export type UserInfo = {
    /**
     * IP address of the user
     */
    ip?: string;
    /**
     * Operating system information
     */
    os: OperatingSystemInfo;
    /**
     * Browser information
     */
    browser: BrowserInfo;
    /**
     * Device information
     */
    device: DeviceInfo;
    /**
     * Whether the user agent is a bot
     */
    is_bot?: boolean;
    /**
     * Raw user agent string
     */
    raw?: string;
};

