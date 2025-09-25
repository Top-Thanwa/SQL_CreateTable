create database ZooDB

create table AnimalType (animal_type_id int primary key not null,
						 a_type_name nvarchar(100) not null,
						 a_description nvarchar(max) null)

create table Speciesinfo (species_info_id int primary key not null,
						  common_name nvarchar(100) not null,
						  scientific_name nvarchar(100) null,
						  habitat nvarchar(max) null,
						  diet nvarchar(max) null,
						  conservation_status nvarchar(100) null,
						  s_description nvarchar(max) null)

create table Enclosure (enclosure_id int primary key not null,
						e_name nvarchar(100) not null,
						e_location nvarchar(200) null,)

create table Keeper (keeper_id int primary key not null,
					 k_name nvarchar(100) not null,
					 phone nvarchar(50) null,
					 email nvarchar(100) null)

create table EnclosureKeeper (enclosure_id int not null,
							  keeper_id int not null,
							  primary key(enclosure_id, keeper_id),
							  foreign key(enclosure_id) references Enclosure(enclosure_id),
							  foreign key(keeper_id) references Keeper(keeper_id));

create table Food (food_id int primary key not null,
				   f_name nvarchar(100) not null,
				   f_type nvarchar(100) null,
				   unit nvarchar(50) null)

create table Animal (animal_id int primary key not null,
					 a_name nvarchar(100) not null,
					 gender nvarchar(10) null,
					 birth_date date null,
					 enclosure_id int not null,
					 animal_type_id int not null,
					 species_info_id int not null,
					 foreign key(enclosure_id) references Enclosure(enclosure_id),
					 foreign key(animal_type_id) references AnimalType(animal_type_id),
					 foreign key(species_info_id) references Speciesinfo(species_info_id));

create table FeedingSchedule (feeding_id int primary key not null,
							  animal_id int not null,
							  food_id int not null,
							  amount decimal(10,2) null,
							  feeding_date date null,
							  feeding_time time null,
							  keeper_id int not null,
							  foreign key(animal_id) references Animal(animal_id),
							  foreign key(food_id) references Food(food_id),
							  foreign key(keeper_id) references Keeper(keeper_id));

