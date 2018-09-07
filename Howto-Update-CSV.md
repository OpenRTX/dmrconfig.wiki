# Update contacts

Radios MD-2017 and MD-UV380 are able to store a full database of DMR IDs and callsigns.
A firmware of your radio should be [upgraded](https://www.buytwowayradios.com/blog/2017/07/how_to_update_the_tyt_md-2017_to_store_100000_contacts.html)
to enable this feature.

Full list of contacts can be obtained from [Digital Contacts Wizard](http://www.amateurradio.digital/)
as a text file in CSV format. A copy for August 2018 is available here:
[custom_contacts_md2017.zip](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/files/custom_contacts_md2017.zip).

With dmrconfig, the CSV file can be uploaded to the radio with the following command:
```
$ dmrconfig -u custom_contacts_md2017.csv
Connect to TYT MD-UV380.
Read file 'custom_contacts_md2017.csv'.
Total 106691 contacts.
Erase contacts: ######################### done.
Write contacts: ######################### done.
Close device.
```

Resulting view of Contacts CSV List:

![md-uv380-csv-view.jpg](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/files/md-uv380-csv-view.jpg)
