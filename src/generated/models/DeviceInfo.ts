/* generated using openapi-typescript-codegen -- do not edit */
/* istanbul ignore file */
/* tslint:disable */
/* eslint-disable */
import type { DeviceFamilyEnum } from './DeviceFamilyEnum';
export type DeviceInfo = {
    /**
     * Device type (pc, mobile, tablet)
     */
    family?: DeviceFamilyEnum;
    /**
     * Device manufacturer
     */
    brand?: string;
    /**
     * Device model name
     */
    model?: string;
};

