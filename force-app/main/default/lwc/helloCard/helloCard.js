import { LightningElement, wire } from 'lwc';
import greet from '@salesforce/apex/HelloService.greet';
import recentAccounts from '@salesforce/apex/HelloService.recentAccounts';

export default class HelloCard extends LightningElement {
    name = '';
    greeting = '';
    accounts;

    @wire(greet, { name: '$name' })
    wiredGreeting({ data }) {
        if (data) {
            this.greeting = data;
        }
    }

    @wire(recentAccounts)
    wiredAccounts({ data }) {
        if (data) {
            this.accounts = data;
        }
    }

    handleNameChange(event) {
        this.name = event.target.value;
    }
}
