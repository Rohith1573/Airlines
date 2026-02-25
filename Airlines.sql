use Airlines ;

##Basic Retrieval

#List all flights that depart from Delhi in the Morning.

select distinct  airline from Airlines.airlines where source_city in ('Delhi');

#Find all flights operated by Vistara.

select distinct flight from Airlines.airlines where airline in ('Vistara'); 

#Show flights with one stop.

select distinct flight from Airlines.airlines where stops in ('one'); 

#Retrieve all flights arriving in Night time.

select distinct flight from Airlines.airlines where arrival_time in ('Night');

##Filtering with Multiple Conditions

#Find flights from Delhi to Mumbai that depart in the Afternoon and have zero stops.

select distinct flight from Airlines.airlines 
where 
source_city = 'Delhi' AND
destination_city  = 'mumbai' AND
arrival_time = 'afternoon' AND
stops = 'zero';

#List all flights by Indigo that arrive in the Morning.

select distinct flight from Airlines.airlines 
where airline = 'Indigo' and 
arrival_time = 'morning' ;

#Show all flights operated by AirAsia with one stop.

select distinct flight from Airlines.airlines 
where airline = 'AirAsia' and
stops ='one';

##Sorting

#List all flights sorted by airline name in ascending order.

select flight , airline from Airlines.airlines 
order by airline ;

#Show all flights sorted by departure_time and then arrival_time.

select airline , flight ,departure_time  from Airlines.airlines order by departure_time  ;


select airline , flight , arrival_time   from Airlines.airlines order by arrival_time  ;

##Aggregation

#Count the total number of flights for each airline.

select airline , COUNT(*) as total_flights from Airlines.airlines group by airline ;

#Count how many flights have zero stops vs one stop.

select stops , count(*) as total_stops from Airlines.airlines group by stops;

#Find the most common departure_time for flights from Delhi to Mumbai.

Select distinct flight, departure_time  ,
count(departure_time) as Dep_time_count 
from Airlines.airlines
where source_city = 'Delhi' and
destination_city = 'Mumbai'
group by flight , departure_time ;

###Advanced Queries

#Find airlines that operate flights at all departure_time slots (Morning, Evening, Afternoon, Early_Morning).

select distinct airline from Airlines.airlines where departure_time in ('Morning','Evening','Afternoon','Early_Morning');

#List the top 3 airlines with the highest number of flights.

select airline , count(flight) as Total_flights 
from Airlines.airlines 
group by airline ;

# Find the earliest and latest arrival_time for each airline.

select airline , MIN(Duration)as earliest , MAX(Duration)as Lastest from Airlines.airlines a group by a.airline ;

#Show all distinct airlines and departure_time combinations

select distinct airline , departure_time from Airlines.airlines a ;



