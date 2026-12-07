create database if not exists BibleCharacterJournal;
use BibleCharacterJournal;

create table if not exists Individual( 
	id int primary key auto_increment,
	name varchar(75) not null,
	occupation varchar(75),
	book_characterized varchar(50) not null,
	spiritual_development text,
	logged_at timestamp not null
);

create table if not exists Title( 
	id int primary key auto_increment,
	individual_id int not null,
	title varchar(50) not null,
	foreign key (individual_id) references Individual(id)
);

create table if not exists Relationship( 
	individual_1_id int not null,
	individual_2_id int not null,
	relationship_1_to_2 varchar(25) not null,
	logged_at timestamp not null,
	primary key (individual_1_id, individual_2_id),
	foreign key (individual_1_id) references Individual(id),
	foreign key (individual_2_id) references Individual(id)
);

create table if not exists Decision( 
	id int primary key auto_increment,
	individual_id int not null,
	decision text not null,
	logged_at timestamp not null,
	foreign key (individual_id) references Individual(id)
);

create table if not exists Event( 
	id int primary key auto_increment,
	event text not null,
	chapters varchar(7),
	verses varchar(7),
	logged_at timestamp not null
);

create table if not exists Character_Trait( 
	id int primary key auto_increment,
	individual_id int not null,
	trait varchar(25) not null,
	decision_shown_id int,
	event_shown_id int,
	current_flag tinyint(1) not null,
	logged_at timestamp not null,
	constraint check_flag_value check (current_flag between 0 and 1),
	foreign key (individual_id) references Individual(id),
	foreign key (decision_shown_id) references Decision(id),
	foreign key (event_shown_id) references Event(id)
);

create table if not exists Individual_in_Event( 
	individual_id int not null,
	event_id int not null,
	role varchar(75),
	primary key (individual_id, event_id),
	foreign key (individual_id) references Individual(id),
	foreign key (event_id) references Event(id)
);

create table if not exists Individual_Affected( 
	id int primary key auto_increment,
	decision_id int,
	event_id int,
	individual_id int not null,
	constraint check_and_or_decision_event check (decision_id is not null or event_id is not null),
	foreign key (decision_id) references Decision(id),
	foreign key (event_id) references Event(id),
	foreign key (individual_id) references Individual(id)
);

create table if not exists Personal_Reflection( 
	id int primary key auto_increment,
	decision_id int,
	event_id int,
	individual_id int,
	reflection text not null,
	theme varchar(50),
	logged_at timestamp not null,
	foreign key (decision_id) references Decision(id),
	foreign key (event_id) references Event(id),
	foreign key (individual_id) references Individual(id)
);





