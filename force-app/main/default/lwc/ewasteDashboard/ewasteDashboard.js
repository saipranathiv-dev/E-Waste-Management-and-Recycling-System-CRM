import { LightningElement, wire } from 'lwc';

import getCollectedRequests from '@salesforce/apex/EWastePickupRequestService.getCollectedRequests';
import getTotalPickupRequests from '@salesforce/apex/EWastePickupRequestService.getTotalPickupRequests';
import getPendingPickupRequests from '@salesforce/apex/EWastePickupRequestService.getPendingPickupRequests';
import getTotalCollectionCenters from '@salesforce/apex/EWastePickupRequestService.getTotalCollectionCenters';
import getTotalRecyclingRecords from '@salesforce/apex/EWastePickupRequestService.getTotalRecyclingRecords';

export default class EwasteDashboard extends LightningElement {

    requests = [];
    totalRequests = 0;
    pendingRequests = 0;
    totalCenters = 0;
    totalRecycling = 0;
    error;

    @wire(getCollectedRequests)
    wiredRequests({ data, error }) {
        if (data) {
            this.requests = data;
        } else if (error) {
            this.error = error;
            this.requests = [];
        }
    }

    @wire(getTotalPickupRequests)
    wiredTotalRequests({ data, error }) {
        if (data !== undefined) {
            this.totalRequests = data;
        } else if (error) {
            this.error = error;
        }
    }

    @wire(getPendingPickupRequests)
    wiredPendingRequests({ data, error }) {
        if (data !== undefined) {
            this.pendingRequests = data;
        } else if (error) {
            this.error = error;
        }
    }

    @wire(getTotalCollectionCenters)
    wiredCenters({ data, error }) {
        if (data !== undefined) {
            this.totalCenters = data;
        } else if (error) {
            this.error = error;
        }
    }

    @wire(getTotalRecyclingRecords)
    wiredRecycling({ data, error }) {
        if (data !== undefined) {
            this.totalRecycling = data;
        } else if (error) {
            this.error = error;
        }
    }

    get totalCollected() {
        return this.requests.length;
    }
}