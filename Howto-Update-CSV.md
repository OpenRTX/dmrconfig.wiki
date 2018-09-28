# Update contacts

Radios MD-2017 and MD-UV380 are able to store a full database of DMR IDs and callsigns.
A firmware of your radio should be [upgraded](https://www.buytwowayradios.com/blog/2017/07/how_to_update_the_tyt_md-2017_to_store_100000_contacts.html)
to enable this feature.

Full list of contacts can be obtained from [RadioId.net](https://www.radioid.net/) website as a text file in CSV format. For example:
```
$ wget https://www.radioid.net/static/users.csv
--2018-09-27 20:30:43--  https://www.radioid.net/static/users.csv
Resolving www.radioid.net (www.radioid.net)... 204.48.26.207
Connecting to www.radioid.net (www.radioid.net)|204.48.26.207|:443... connected.
HTTP request sent, awaiting response... 200 OK
Length: 5951759 (5.7M) [text/csv]
Saving to: ‘users.csv’

users.csv                      100%[===================================================>]   5.68M  8.03MB/s    in 0.7s    

2018-09-27 20:30:44 (8.03 MB/s) - ‘users.csv’ saved [5951759/5951759]
```

With dmrconfig, the CSV file can be uploaded to the radio with the following command:
```
$ dmrconfig -u users.csv 
Connect to TYT MD-UV380.
Read file 'users.csv'.
Total 109122 contacts.
Erase contacts: ########################## done.
Write contacts: ########################## done.
Close device.
```

Resulting view of Contacts CSV List:

![md-uv380-csv-view.jpg](https://raw.githubusercontent.com/wiki/sergev/dmrconfig/files/md-uv380-csv-view.jpg)
