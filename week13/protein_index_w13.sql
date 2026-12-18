SELECT * FROM Proteins;

#How sql brings the data
EXPLAIN 
select * from Proteins 
where pid like "5HT%";

create index indx1 on Proteins(pid);
alter table Proteins drop index indx1;


CREATE UNIQUE INDEX idx2 on Proteins(accession);

create unique index idx3 on Proteins(accession, pid);

Alter table Proteins add constraint acc_pk primary key (accession);

show index from Proteins;