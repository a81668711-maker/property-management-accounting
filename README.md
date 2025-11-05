# Property Management Accounting

This project implements a Clarity smart contract system for tracking rent payments in property management. Built to handle the core accounting needs of property managers working with multiple tenants and properties.

## Core Functionality

- Property registration with owner assignment
- Rent due date recording with customizable amounts
- Payment status tracking for each tenant-property-month combination
- Read-only functions for querying payment history and property ownership

The contract uses Clarity maps to efficiently store payment records indexed by property ID, tenant principal, and month. Property owners can record when rent is due and mark payments as received with timestamps. Perfect for property management companies needing transparent, immutable rent collection records on the blockchain.
